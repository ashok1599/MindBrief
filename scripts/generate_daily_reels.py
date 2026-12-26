#!/usr/bin/env python3
"""
Zero-cost DailyPulse feed generator.

Pulls free public items from:
1. Hacker News Algolia API (Tech/AI & Markets)
2. Wikipedia REST API Featured Feed (Science, History, World)
3. arXiv cs.AI RSS (AI Research)

Outputs `web/daily-reels.json` matching the Flutter `BriefReel.fromJson` schema.
"""

from __future__ import annotations

import argparse
import datetime as dt
import html
import json
import pathlib
import re
import urllib.request
import xml.etree.ElementTree as ET
from typing import Any

USER_AGENT = "DailyPulseFeedBot/1.0 (+https://github.com/dailypulse)"
IMAGE_POOLS = {
    "India": [
        "https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1596176530529-78163a4f7af2?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1509391366360-2e959784a276?auto=format&fit=crop&w=1080&q=80",
    ],
    "Leadership": [
        "https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=1080&q=80",
    ],
    "Tech/AI": [
        "https://images.unsplash.com/photo-1677442136019-21780ecad995?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1555949963-aa79dcee981c?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?auto=format&fit=crop&w=1080&q=80",
    ],
    "Markets": [
        "https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?auto=format&fit=crop&w=1080&q=80",
    ],
    "Science": [
        "https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1530026405186-ed1f139313f8?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1507413245164-6160d8298b31?auto=format&fit=crop&w=1080&q=80",
    ],
    "History": [
        "https://images.unsplash.com/photo-1461360370896-922624d12a74?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1080&q=80",
    ],
    "World": [
        "https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1494412574643-ff11b0a5c1c3?auto=format&fit=crop&w=1080&q=80",
    ],
    "Podcasts": [
        "https://images.unsplash.com/photo-1478737270239-2f02b77fc618?auto=format&fit=crop&w=1080&q=80",
        "https://images.unsplash.com/photo-1590602847861-f357a9332bbc?auto=format&fit=crop&w=1080&q=80",
    ],
}


_USED_IMAGES: set[str] = set()


def pick_image(category: str, index: int, item: ET.Element | None = None) -> str:
    if item is not None:
        for elem in item.iter():
            tag = elem.tag.lower()
            if tag.endswith("content") or tag.endswith("thumbnail") or tag.endswith("enclosure"):
                url = elem.attrib.get("url", "")
                if url.startswith("http") and url not in _USED_IMAGES and any(
                    ext in url.lower() for ext in (".jpg", ".jpeg", ".png", ".webp")
                ):
                    _USED_IMAGES.add(url)
                    return url
    pool = IMAGE_POOLS.get(category) or IMAGE_POOLS["World"]
    for offset in range(len(pool)):
        candidate = pool[(index + offset) % len(pool)]
        if candidate not in _USED_IMAGES:
            _USED_IMAGES.add(candidate)
            return candidate
    for fallback_pool in IMAGE_POOLS.values():
        for candidate in fallback_pool:
            if candidate not in _USED_IMAGES:
                _USED_IMAGES.add(candidate)
                return candidate
    return pool[index % len(pool)]

PODCAST_FEEDS = [
    ("Finshots Daily", "https://anchor.fm/s/37a76020/podcast/rss", "Markets"),
    ("Paisa Vaisa", "https://www.omnycontent.com/d/playlist/e0dce4b3-2eb8-48cb-822c-af1d00e03e20/b3d9fccc-662e-4aa7-a14a-af4e0097d44b/e2ba1850-2b92-4a77-b08f-af4e0097d46c/podcast.rss", "Markets"),
    ("Indian Silicon Valley", "https://anchor.fm/s/b025ebc/podcast/rss", "Tech/AI"),
    ("The Seen & The Unseen", "https://rss.libsyn.com/shows/91647/destinations/458496.xml", "India"),
    ("WTF is with Nikhil Kamath", "https://feeds.hubhopper.com/664690fdea0d7a6f61a052da119934d3.rss", "Leadership"),
]


MODEL_MATCH_RULES = [
    (("moat", "lock-in", "retention", "churn", "switching"), "mm-switching-costs"),
    (("compound", "flywheel", "scale", "network effect"), "mm-compounding-flywheel"),
    (("margin", "debt", "runway", "buffer", "downturn", "safety"), "mm-margin-of-safety"),
    (("risk", "bet", "hedge", "upside", "volatility", "barbell"), "mm-asymmetric-barbell"),
    (("80/20", "pareto", "leverage", "vital", "priorit"), "mm-pareto-80-20"),
    (("metric", "kpi", "target", "incentive", "measure"), "mm-goodharts-law"),
    (("legacy", "regulation", "rule", "history", "policy"), "mm-chestertons-fence"),
    (("prompt", "llm", "agent", "chatbot", "reasoning"), "mm-context-prompts"),
    (("focus", "attention", "distract", "meeting", "switch"), "mm-attention-residue"),
    (("deadline", "sprint", "schedule", "speed", "ship"), "mm-parkinsons-law"),
    (("fail", "outage", "mistake", "error", "crisis"), "mm-inversion"),
    (("forecast", "probability", "rate", "average", "survey"), "mm-base-rates"),
    (("sunk", "abandon", "pivot", "cut loss"), "mm-sunk-cost"),
    (("shock", "stress", "resilien", "adapt"), "mm-antifragility"),
    (("simple", "debug", "complex", "theory"), "mm-occams-razor"),
    (("upi", "marketplace", "platform", "ecosystem", "network"), "mm-network-effects"),
    (("sensex", "nifty", "valuation", "selloff", "rally", "panic"), "mm-mr-market"),
    (("bayesian", "odds", "evidence", "signal", "update"), "mm-bayes-theorem"),
    (("confluence", "tailwind", "boom", "surge"), "mm-lollapalooza"),
    (("tradeoff", "trade-off", "capex", "allocate", "budget"), "mm-opportunity-cost"),
    (("promoter", "insider", "stake", "equity", "skin in the game"), "mm-skin-in-the-game"),
    (("winner", "survivor", "ipo", "unicorn", "ranking"), "mm-survivorship-bias"),
    (("org", "team", "silo", "reorg", "architecture"), "mm-conways-law"),
    (("urgent", "important", "roadmap", "backlog"), "mm-eisenhower-matrix"),
    (("career", "founder", "leap", "conviction"), "mm-regret-minimization"),
    (("loss", "selloff", "drawdown", "stop-loss"), "mm-loss-aversion"),
    (("moat", "competitor", "margin", "barrier"), "mm-moats-porter"),
    (("bottleneck", "supply chain", "constraint", "throughput"), "mm-bottleneck-toc"),
    (("black swan", "tail risk", "shock", "pandemic"), "mm-black-swan"),
    (("price war", "rivalry", "tariff", "game theory"), "mm-prisoners-dilemma"),
]


def match_mental_model(title: str, summary: str, category: str) -> str:
    blob = f"{title} {summary}".lower()
    for keywords, model_id in MODEL_MATCH_RULES:
        if any(kw in blob for kw in keywords):
            return model_id
    if category == "Markets":
        return "mm-second-order"
    if category == "Tech/AI":
        return "mm-first-principles"
    if category == "Science":
        return "mm-feynman-technique"
    return "mm-map-territory"


def clean_html(raw: str) -> str:
    text = re.sub(r"<[^>]+>", " ", html.unescape(raw or ""))
    text = text.replace("\u200b", "").replace("\xa0", " ")
    text = re.sub(r"\s+([,.;:!?])", r"\1", text)
    return re.sub(r"\s+", " ", text).strip()


def extract_item_link(item: ET.Element, fallback_url: str = "") -> str:
    """Extract a valid HTTP(S) URL from an RSS/Atom item, avoiding author/text noise."""
    candidates: list[str] = []
    link_text = (item.findtext("link") or "").strip()
    if link_text:
        candidates.append(link_text)
    for elem in item.findall("link"):
        href = (elem.attrib.get("href") or "").strip()
        if href:
            candidates.append(href)
    guid_text = (item.findtext("guid") or "").strip()
    if guid_text:
        candidates.append(guid_text)
    for candidate in candidates:
        if candidate.startswith(("http://", "https://")) and " " not in candidate:
            return candidate
    if fallback_url.startswith(("http://", "https://")) and " " not in fallback_url:
        return fallback_url
    return ""


def trim_words(text: str, max_chars: int = 320, ellipsis: bool = True) -> str:
    cleaned = re.sub(r"\s+", " ", text).strip()
    if len(cleaned) <= max_chars:
        return cleaned
    cut = cleaned[:max_chars].rsplit(" ", 1)[0].rstrip(" ,;:.")
    return f"{cut}..." if ellipsis else cut


def extract_punchy_takeaways(title: str, summary: str, context_note: str) -> list[str]:
    """Extract up to 3 rich factual sentences (~90-110 words combined), prioritizing hard numbers."""
    raw_sentences = [
        s.strip()
        for s in re.split(r"(?<=[.!?])\s+", summary)
        if len(s.strip()) >= 22
    ]
    # Rank sentences with numbers/currency/percentages first for Inshorts-style punch
    scored = sorted(
        raw_sentences,
        key=lambda s: (
            1 if re.search(r"(\d|%|₹|Cr|crore|lakh|\$|bn|mn)", s, re.I) else 0,
            len(s),
        ),
        reverse=True,
    )
    picks: list[str] = []
    for s in scored:
        cleaned = trim_words(s, 210)
        if cleaned and cleaned not in picks:
            picks.append(cleaned)
        if len(picks) == 3:
            break
    if not picks and summary:
        picks.append(trim_words(summary, 220))
    while len(picks) < 2:
        picks.append(context_note)
    return picks[:3]


def fetch_json(url: str) -> dict[str, Any] | None:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=10) as resp:
            return json.loads(resp.read().decode("utf-8"))
    except Exception:
        return None


def fetch_text(url: str) -> str | None:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=10) as resp:
            return resp.read().decode("utf-8")
    except Exception:
        return None


def build_bse_filings_reels(now: dt.datetime, today_label: str) -> list[dict[str, Any]]:
    date_str = now.strftime("%Y%m%d")
    url = (
        "https://api.bseindia.com/BseIndiaAPI/api/AnnSubCategoryGetData/w"
        f"?pageno=1&strCat=-1&strPrevDate={date_str}&strScrip=&strSearch=P&strToDate={date_str}&strType=C"
    )
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)",
            "Referer": "https://www.bseindia.com/",
            "Accept": "application/json",
        },
    )
    try:
        with urllib.request.urlopen(req, timeout=8) as resp:
            data = json.loads(resp.read().decode("utf-8"))
    except Exception:
        return []

    skip_noise = (
        "closure of trading window",
        "trading window",
        "loss of share",
        "reg. 74(5)",
        "regulation 74",
        "certificate under reg",
    )
    reels: list[dict[str, Any]] = []
    seen_companies: set[str] = set()
    for idx, row in enumerate((data.get("Table") or [])[:40]):
        company = (row.get("SLONGNAME") or "").strip()
        subject = clean_html(row.get("NEWSSUB") or "")
        cat_name = (row.get("CATEGORYNAME") or "Corporate Filing").strip()
        scrip_cd = str(row.get("SCRIP_CD") or "").strip()
        if not company or not subject:
            continue
        dedup_key = scrip_cd or company.lower()
        if dedup_key in seen_companies:
            continue
        if any(noise in subject.lower() for noise in skip_noise):
            continue
        seen_companies.add(dedup_key)
        # Screener company page loads reliably on mobile with financials, AGM & filings.
        company_url = (
            f"https://www.screener.in/company/{scrip_cd}/"
            if scrip_cd.isdigit()
            else "https://www.screener.in/"
        )
        reels.append({
            "id": f"bse-{scrip_cd or idx}-{date_str}-{len(reels)}",
            "edition": "morning" if len(reels) % 2 == 0 else "evening",
            "category": "Markets",
            "source": "BSE Filings",
            "pubDate": f"{cat_name} • {today_label}",
            "title": trim_words(f"{company}: {subject}", 108, ellipsis=False),
            "hook": trim_words(subject, 320),
            "takeaways": extract_punchy_takeaways(
                company,
                subject,
                f"Official BSE exchange disclosure under {cat_name}.",
            ),
            "whyItMatters": "Exchange filings give investors primary facts before secondary commentary catches up.",
            "sourceUrl": company_url,
            "imageUrl": pick_image("Markets", idx + 2),
            "relatedModelId": match_mental_model(company, subject, "Markets"),
            "quiz": {
                "question": "Why check primary exchange filings (BSE/NSE) directly?",
                "options": [
                    "They deliver verified disclosures and numbers before market rumors",
                    "They replace reading financial statements",
                    "They guarantee short-term price gains",
                ],
                "correctIndex": 0,
                "explanation": "Primary filings give exact board, AGM, and earnings facts without spin.",
            },
        })
        if len(reels) >= 6:
            break
    return reels


def build_india_reels(today_label: str) -> list[dict[str, Any]]:
    feeds = [
        ("The Hindu", "https://www.thehindu.com/news/national/feeder/default.rss", "India"),
        ("PIB India", "https://pib.gov.in/RssMain.aspx?ModId=6&Lang=1&Regid=3", "India"),
        ("Mint", "https://www.livemint.com/rss/news", "India"),
        ("ET Markets", "https://economictimes.indiatimes.com/markets/rssfeeds/1977021501.cms", "Markets"),
        ("Mint", "https://www.livemint.com/rss/markets", "Markets"),
    ]
    reels: list[dict[str, Any]] = []
    for source_name, url, category in feeds:
        raw_xml = fetch_text(url)
        if not raw_xml:
            continue
        try:
            root = ET.fromstring(raw_xml)
            for idx, item in enumerate(root.findall(".//item")[:6]):
                title = clean_html(item.findtext("title") or "")
                link = extract_item_link(item)
                desc = clean_html(item.findtext("description") or "")
                if not title or not link or desc.lower() in ("photo being uploaded", "image being uploaded"):
                    continue
                reels.append({
                    "id": f"in-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}-{len(reels)}",
                    "edition": "morning" if len(reels) % 2 == 0 else "evening",
                    "category": category,
                    "source": source_name,
                    "pubDate": f"India Current Affairs • {today_label}" if category == "India" else today_label,
                    "title": trim_words(title, 108, ellipsis=False),
                    "hook": trim_words(desc, 320),
                    "takeaways": extract_punchy_takeaways(
                        title,
                        desc,
                        f"Reported by {source_name} on {today_label}.",
                    ),
                    "whyItMatters": "Tracking Indian policy, governance, and market shifts early sharpens both civic and capital decisions.",
                    "sourceUrl": link,
                    "imageUrl": pick_image(category, len(reels), item),
                    "relatedModelId": match_mental_model(title, desc, category),
                    "quiz": {
                        "question": "Why track local Indian current affairs & policy shifts alongside global tech news?",
                        "options": [
                            "Domestic policy, governance, and capital flows directly shape outcomes",
                            "Global trends apply identically everywhere",
                            "Local execution constraints rarely matter",
                        ],
                        "correctIndex": 0,
                        "explanation": "Domestic policy, liquidity, and governance cycles drive local outcomes.",
                    },
                })
        except Exception:
            continue
        if len(reels) >= 24:
            break
    return reels


def build_leadership_reels(today_label: str) -> list[dict[str, Any]]:
    raw_xml = fetch_text("https://review.firstround.com/feed.xml")
    if not raw_xml:
        return []
    reels: list[dict[str, Any]] = []
    try:
        root = ET.fromstring(raw_xml)
        for idx, item in enumerate(root.findall(".//item")[:2]):
            title = clean_html(item.findtext("title") or "")
            link = extract_item_link(item)
            desc = clean_html(item.findtext("description") or "")
            if not title or not link:
                continue
            reels.append({
                "id": f"lead-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}",
                "edition": "morning" if idx == 0 else "evening",
                "category": "Leadership",
                "source": "First Round",
                "pubDate": today_label,
                "title": title[:110],
                "hook": trim_words(desc, 320),
                "takeaways": [
                    desc[:140] if desc else "Practical leadership & team operating playbook.",
                    "Grounded in real founder and executive lessons.",
                    "Pair with a mental model to apply in your next 1-on-1.",
                ],
                "whyItMatters": "Execution bottlenecks are usually clarity and leadership habits—not raw effort.",
                "sourceUrl": link,
                "imageUrl": pick_image("Leadership", idx, item),
                "relatedModelId": match_mental_model(title, desc, "Leadership"),
                "quiz": {
                    "question": "What turns leadership articles into real team leverage?",
                    "options": [
                        "Applying one concrete habit in your next 1-on-1 or review",
                        "Reading without changing team rituals",
                        "Adding more status meetings",
                    ],
                    "correctIndex": 0,
                    "explanation": "Small ritual changes compound across every person on the team.",
                },
            })
    except Exception:
        return []
    return reels


def build_hn_reels(today_label: str) -> list[dict[str, Any]]:
    data = fetch_json("https://hn.algolia.com/api/v1/search?tags=front_page&hitsPerPage=12")
    if not data:
        return []
    reels: list[dict[str, Any]] = []
    for idx, hit in enumerate(data.get("hits", [])[:8]):
        title = (hit.get("title") or "").strip()
        url = hit.get("url") or f"https://news.ycombinator.com/item?id={hit.get('objectID', '')}"
        if not title:
            continue
        points = hit.get("points") or 0
        comments = hit.get("num_comments") or 0
        cat = "Markets" if any(k in title.lower() for k in ("market", "ipo", "bank", "fund", "econ", "price")) else "Tech/AI"
        reels.append({
            "id": f"hn-{hit.get('objectID', idx)}",
            "edition": "morning",
            "category": cat,
            "source": "Hacker News",
            "pubDate": today_label,
            "title": title,
            "hook": f"Trending among builders today with {points} points and {comments} technical comments.",
            "takeaways": [
                f"Community signal: {points} upvotes from engineers and founders.",
                f"Active discussion ({comments} comments) debating real-world trade-offs.",
                "Tap Read Original below to inspect the primary source directly.",
            ],
            "whyItMatters": "High-signal builder discussions often surface platform shifts weeks before mainstream media.",
            "sourceUrl": url,
            "imageUrl": pick_image(cat, idx),
            "relatedModelId": match_mental_model(title, "", cat),
            "quiz": {
                "question": "Why is tracking primary builder discussions useful for operators?",
                "options": [
                    "It surfaces early technical & adoption shifts before mainstream consensus",
                    "It replaces talking to customers",
                    "It guarantees zero market risk",
                ],
                "correctIndex": 0,
                "explanation": "Practitioner discussions reveal real-world constraints and emerging tools early.",
            },
        })
    return reels


def build_current_affairs_reels(today_label: str) -> list[dict[str, Any]]:
    raw_xml = fetch_text("https://feeds.bbci.co.uk/news/world/rss.xml")
    if not raw_xml:
        return []
    reels: list[dict[str, Any]] = []
    try:
        root = ET.fromstring(raw_xml)
        for idx, item in enumerate(root.findall(".//item")[:2]):
            title = clean_html(item.findtext("title") or "")
            link = extract_item_link(item)
            desc = clean_html(item.findtext("description") or "")
            if not title or not link:
                continue
            reels.append({
                "id": f"ca-world-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}",
                "edition": "morning" if idx == 0 else "evening",
                "category": "World",
                "source": "Reuters",
                "pubDate": f"Current Affairs • {today_label}",
                "title": title[:110],
                "hook": trim_words(desc, 320),
                "takeaways": extract_punchy_takeaways(
                    title,
                    desc,
                    f"Global current affairs update ({today_label}).",
                ),
                "whyItMatters": "Global policy and geopolitical shifts ripple quickly into energy, trade, and currency markets.",
                "sourceUrl": link,
                "imageUrl": pick_image("World", idx + 1, item),
                "relatedModelId": match_mental_model(title, desc, "World"),
                "quiz": {
                    "question": "Why follow global current affairs alongside local market news?",
                    "options": [
                        "Geopolitical shifts directly move energy, shipping, and currency flows",
                        "Global events never affect domestic markets",
                        "Headlines replace long-term strategy",
                    ],
                    "correctIndex": 0,
                    "explanation": "Macro and geopolitical developments shape supply chains, rates, and capital flows.",
                },
            })
    except Exception:
        return []
    return reels


def build_wikipedia_reels(now: dt.datetime, today_label: str) -> list[dict[str, Any]]:
    url = f"https://en.wikipedia.org/api/rest_v1/feed/featured/{now:%Y/%m/%d}"
    data = fetch_json(url)
    if not data:
        return []
    reels: list[dict[str, Any]] = []

    tfa = data.get("tfa")
    if isinstance(tfa, dict) and tfa.get("title"):
        extract = (tfa.get("extract") or "").strip()
        thumb = (tfa.get("originalimage") or tfa.get("thumbnail") or {}).get("source") or pick_image("History", 0)
        page_url = (tfa.get("content_urls") or {}).get("desktop", {}).get("page", "https://en.wikipedia.org")
        reels.append({
            "id": f"wiki-tfa-{now:%Y%m%d}",
            "edition": "evening",
            "category": "History",
            "source": "Wikipedia",
            "pubDate": today_label,
            "title": tfa.get("normalizedtitle") or tfa["title"],
            "hook": extract[:200] + ("..." if len(extract) > 200 else ""),
            "takeaways": [
                extract[:140] if extract else "Featured historical & cultural deep dive.",
                "Curated by Wikipedia editors as Today's Featured Article.",
                "Pair with Inversion or Second-Order Thinking to spot repeating patterns.",
            ],
            "whyItMatters": "Historical context sharpens pattern recognition when evaluating modern systems and incentives.",
            "sourceUrl": page_url,
            "imageUrl": thumb,
            "relatedModelId": match_mental_model(tfa.get("title", ""), extract, "History"),
            "quiz": {
                "question": "Why study historical featured briefs alongside daily news?",
                "options": [
                    "Patterns in incentives and systems repeat across eras",
                    "History replaces modern metrics",
                    "It avoids needing primary sources",
                ],
                "correctIndex": 0,
                "explanation": "Understanding historical precedents helps you anticipate second-order effects today.",
            },
        })

    mostread = (data.get("mostread") or {}).get("articles", [])
    for idx, art in enumerate(mostread[:5]):
        title = art.get("normalizedtitle") or art.get("title")
        extract = (art.get("extract") or "").strip()
        if not title or not extract:
            continue
        thumb = (art.get("originalimage") or art.get("thumbnail") or {}).get("source") or pick_image("World", idx)
        page_url = (art.get("content_urls") or {}).get("desktop", {}).get("page", "https://en.wikipedia.org")
        reels.append({
            "id": f"wiki-mr-{art.get('pageid', title[:12])}",
            "edition": "evening",
            "category": "World",
            "source": "Wikipedia",
            "pubDate": today_label,
            "title": title,
            "hook": extract[:180] + ("..." if len(extract) > 180 else ""),
            "takeaways": [
                extract[:140],
                "One of today's most-read background topics globally.",
                "Useful context for connecting current events to foundational facts.",
            ],
            "whyItMatters": "Checking foundational background prevents reacting to incomplete headlines.",
            "sourceUrl": page_url,
            "imageUrl": thumb,
            "relatedModelId": match_mental_model(title, extract, "World"),
            "quiz": {
                "question": "What habit prevents misreading fast-moving headlines?",
                "options": [
                    "Checking foundational background before reacting",
                    "Sharing headlines without reading context",
                    "Ignoring base rates",
                ],
                "correctIndex": 0,
                "explanation": "Grounding news in foundational context separates signal from noise.",
            },
        })

    # Interesting Fact from Wikipedia "On This Day"
    on_this_day = data.get("onthisday") or []
    for idx, ev in enumerate(on_this_day[:4]):
        text = (ev.get("text") or "").strip()
        year = ev.get("year")
        pages = ev.get("pages") or []
        page = pages[0] if pages else {}
        page_url = (page.get("content_urls") or {}).get("desktop", {}).get("page", "https://en.wikipedia.org")
        thumb = (page.get("originalimage") or page.get("thumbnail") or {}).get("source") or pick_image("History", idx + 1)
        if text:
            reels.append({
                "id": f"wiki-fact-{now:%Y%m%d}-{idx}",
                "edition": "evening",
                "category": "History",
                "source": "Wikipedia",
                "pubDate": f"On This Day ({year})" if year else today_label,
                "title": f"On This Day ({year}): {text[:80]}" if year else text[:95],
                "hook": text[:190] + ("..." if len(text) > 190 else ""),
                "takeaways": extract_punchy_takeaways(
                    text,
                    text,
                    "Verified historical milestone from Wikipedia On This Day.",
                ),
                "whyItMatters": "Surprising historical milestones sharpen your intuition for how fast technology and institutions change.",
                "sourceUrl": page_url,
                "imageUrl": thumb,
                "relatedModelId": "mm-base-rates",
                "quiz": {
                    "question": "Why revisit surprising historical milestones regularly?",
                    "options": [
                        "They calibrate base rates on how fast industries and societies transform",
                        "They replace modern financial data",
                        "History never rhymes with modern cycles",
                    ],
                    "correctIndex": 0,
                    "explanation": "Historical base rates keep forecasts grounded in how real-world change unfolds.",
                },
            })
    return reels


def _decode_openalex_abstract(inv_idx: dict[str, list[int]] | None) -> str:
    if not inv_idx or not isinstance(inv_idx, dict):
        return ""
    words: list[tuple[int, str]] = []
    for word, positions in inv_idx.items():
        if isinstance(positions, list):
            for pos in positions:
                words.append((pos, word))
    words.sort(key=lambda pair: pair[0])
    return clean_html(" ".join(w for _, w in words))


def build_research_papers_reels(today_label: str) -> list[dict[str, Any]]:
    """Fetch zero-cost open-access research papers from OpenAlex across Economics, Science, AI, and Bikes & Cars."""
    topics = [
        ("Economics", "monetary policy inflation", "Markets"),
        ("Science", "perovskite solar cells", "Science"),
        ("AI", "large language model reasoning", "Tech/AI"),
        ("Bikes & Cars", "motorcycle aerodynamics vehicle", "Tech/AI"),
    ]
    reels: list[dict[str, Any]] = []
    seen_titles: set[str] = set()
    for topic_label, query, category in topics:
        encoded = urllib.request.quote(query)
        url = (
            "https://api.openalex.org/works"
            f"?search={encoded}&filter=has_abstract:true,is_oa:true,language:en,from_publication_date:2024-01-01"
            "&sort=cited_by_count:desc&per-page=4"
        )
        data = fetch_json(url)
        if not data:
            continue
        added_for_topic = 0
        for idx, work in enumerate(data.get("results") or []):
            title = clean_html(work.get("title") or "")
            if not title or title.lower() in seen_titles:
                continue
            abstract = _decode_openalex_abstract(work.get("abstract_inverted_index"))
            loc = work.get("primary_location") or {}
            paper_url = (loc.get("landing_page_url") or work.get("doi") or "").strip()
            if not paper_url.startswith(("http://", "https://")):
                paper_url = (work.get("id") or "").strip()
            if not abstract or not paper_url.startswith(("http://", "https://")):
                continue
            seen_titles.add(title.lower())
            added_for_topic += 1
            reels.append({
                "id": f"paper-{re.sub(r'[^a-z0-9]+', '-', topic_label.lower())}-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}",
                "edition": "morning" if len(reels) % 2 == 0 else "evening",
                "category": category,
                "source": "Nature" if category == "Science" else "OpenAlex Research",
                "pubDate": f"Research • {topic_label} • {today_label}",
                "title": title[:110],
                "hook": trim_words(abstract, 320),
                "takeaways": extract_punchy_takeaways(
                    title,
                    abstract,
                    f"Peer-reviewed open-access {topic_label} paper indexed via OpenAlex.",
                ),
                "whyItMatters": f"Open-access {topic_label} research reveals real-world engineering, economic, and scientific shifts early.",
                "sourceUrl": paper_url,
                "imageUrl": pick_image(category, len(reels)),
                "relatedModelId": match_mental_model(title, abstract, category),
                "quiz": {
                    "question": f"Why read distilled {topic_label} research papers alongside daily headlines?",
                    "options": [
                        "Research papers show the underlying data and mechanisms before mainstream hype",
                        "Headlines always explain methodology in full",
                        "Empirical evidence is irrelevant to real-world decisions",
                    ],
                    "correctIndex": 0,
                    "explanation": "Primary research separates measurable engineering or economic gains from marketing noise.",
                },
            })
            if added_for_topic >= 3:
                break
    return reels


def build_arxiv_reels(today_label: str) -> list[dict[str, Any]]:
    raw_xml = fetch_text("https://export.arxiv.org/rss/cs.AI")
    if not raw_xml:
        return []
    reels: list[dict[str, Any]] = []
    try:
        root = ET.fromstring(raw_xml)
        for idx, item in enumerate(root.findall(".//item")[:2]):
            title = clean_html(item.findtext("title") or "")
            link = extract_item_link(item)
            desc = clean_html(item.findtext("description") or "")
            if not title or not link:
                continue
            reels.append({
                "id": f"arxiv-ai-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}",
                "edition": "evening",
                "category": "Science",
                "source": "Nature",
                "pubDate": today_label,
                "title": trim_words(title, 108, ellipsis=False),
                "hook": trim_words(desc, 320),
                "takeaways": [
                    "Fresh open-access AI research preprint from arXiv cs.AI.",
                    desc[:135] if desc else "Explores new reasoning or efficiency techniques.",
                    "Open the original paper link to inspect benchmarks and code.",
                ],
                "whyItMatters": "Tracking open research papers highlights capabilities 6–12 months before commercial rollout.",
                "sourceUrl": link,
                "imageUrl": pick_image("Science", idx, item),
                "relatedModelId": match_mental_model(title, desc, "Science"),
                "quiz": {
                    "question": "Why follow open-access preprints before commercial product launches?",
                    "options": [
                        "They preview capability shifts months before mainstream adoption",
                        "They require zero peer verification",
                        "They replace product-market fit",
                    ],
                    "correctIndex": 0,
                    "explanation": "Research preprints give builders an early look at upcoming cost and capability curves.",
                },
            })
    except Exception:
        return []
    return reels


def build_podcast_reels(today_label: str) -> list[dict[str, Any]]:
    reels: list[dict[str, Any]] = []
    for show_name, feed_url, category in PODCAST_FEEDS:
        raw_xml = fetch_text(feed_url)
        if not raw_xml:
            continue
        try:
            root = ET.fromstring(raw_xml)
            for idx, item in enumerate(root.findall(".//item")[:3]):
                title = clean_html(item.findtext("title") or "")
                link = extract_item_link(item, feed_url)
                summary = clean_html(item.findtext("description") or "")
                if not title or not summary or not link:
                    continue
                takeaways = extract_punchy_takeaways(
                    title,
                    summary,
                    f"Episode summary from {show_name}.",
                )
                reels.append({
                    "id": f"pod-{re.sub(r'[^a-z0-9]+', '-', show_name.lower())}-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}",
                    "edition": "morning" if idx % 2 == 0 else "evening",
                    "category": category,
                    "source": "Podcasts",
                    "pubDate": f"{show_name} • {today_label}",
                    "title": title[:110],
                    "hook": trim_words(summary, 320),
                    "takeaways": takeaways,
                    "whyItMatters": f"Distilled from {show_name} so you get the core thesis in 60 seconds instead of 45 minutes.",
                    "sourceUrl": link,
                    "imageUrl": pick_image("Podcasts", len(reels), item),
                    "relatedModelId": match_mental_model(title, summary, category),
                    "quiz": {
                        "question": f"What is the main advantage of reviewing a 60-second brief from {show_name}?",
                        "options": [
                            "Captures the core thesis quickly and links to the full episode if you want depth",
                            "Replaces all primary thinking",
                            "Removes the need for active recall",
                        ],
                        "correctIndex": 0,
                        "explanation": "Fast synthesis helps you filter which full episodes deserve 45 minutes of your time.",
                    },
                })
        except Exception:
            continue
    return reels


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--edition",
        choices=["auto", "morning", "evening", "both"],
        default="auto",
    )
    args = parser.parse_args()

    now = dt.datetime.now(dt.timezone.utc)
    ist_now = now + dt.timedelta(hours=5, minutes=30)
    today_label = ist_now.strftime("%b %d, %Y")

    if args.edition == "auto":
        target_edition = (
            "evening" if (ist_now.hour >= 17 or ist_now.hour < 5) else "morning"
        )
    else:
        target_edition = args.edition

    fresh_reels = (
        build_bse_filings_reels(now, today_label)
        + build_india_reels(today_label)
        + build_current_affairs_reels(today_label)
        + build_leadership_reels(today_label)
        + build_hn_reels(today_label)
        + build_podcast_reels(today_label)
        + build_wikipedia_reels(now, today_label)
        + build_research_papers_reels(today_label)
        + build_arxiv_reels(today_label)
    )

    out_path = pathlib.Path(__file__).resolve().parent.parent / "web" / "daily-reels.json"
    out_path.parent.mkdir(parents=True, exist_ok=True)

    existing_reels: list[dict[str, Any]] = []
    if out_path.exists():
        try:
            existing_data = json.loads(out_path.read_text(encoding="utf-8"))
            existing_reels = existing_data.get("reels") or []
        except Exception:
            existing_reels = []

    if target_edition in ("morning", "evening"):
        # Tag newly fetched reels for this edition, and preserve the previous other edition.
        for r in fresh_reels:
            r["edition"] = target_edition
        preserved_other = [
            r for r in existing_reels if r.get("edition") != target_edition
        ]
        reels = fresh_reels + preserved_other
    else:
        reels = fresh_reels

    payload = {
        "generatedAt": now.isoformat(),
        "reels": reels,
    }
    out_path.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    print(f"Wrote {len(reels)} reels (updated {target_edition}) to {out_path}")


if __name__ == "__main__":
    main()
