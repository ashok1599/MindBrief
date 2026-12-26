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


def pick_image(category: str, index: int, item: ET.Element | None = None) -> str:
    if item is not None:
        for elem in item.iter():
            tag = elem.tag.lower()
            if tag.endswith("content") or tag.endswith("thumbnail") or tag.endswith("enclosure"):
                url = elem.attrib.get("url", "")
                if url.startswith("http") and any(
                    ext in url.lower() for ext in (".jpg", ".jpeg", ".png", ".webp")
                ):
                    return url
    pool = IMAGE_POOLS.get(category) or IMAGE_POOLS["World"]
    return pool[index % len(pool)]

PODCAST_FEEDS = [
    ("NPR Planet Money", "https://feeds.npr.org/510289/podcast.xml", "Markets"),
    ("a16z Podcast", "https://feeds.simplecast.com/JGE3yC0V", "Tech/AI"),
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
    return re.sub(r"\s+", " ", text).strip()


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


def build_india_reels(today_label: str) -> list[dict[str, Any]]:
    feeds = [
        ("Mint", "https://www.livemint.com/rss/news"),
        ("Mint", "https://economictimes.indiatimes.com/rssfeedstopstories.cms"),
    ]
    reels: list[dict[str, Any]] = []
    for source_name, url in feeds:
        raw_xml = fetch_text(url)
        if not raw_xml:
            continue
        try:
            root = ET.fromstring(raw_xml)
            for idx, item in enumerate(root.findall(".//item")[:2]):
                title = clean_html(item.findtext("title") or "")
                link = (item.findtext("link") or "").strip()
                desc = clean_html(item.findtext("description") or "")
                if not title or not link:
                    continue
                reels.append({
                    "id": f"in-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}-{len(reels)}",
                    "edition": "morning",
                    "category": "India",
                    "source": source_name,
                    "pubDate": today_label,
                    "title": title[:110],
                    "hook": desc[:190] + ("..." if len(desc) > 190 else ""),
                    "takeaways": [
                        desc[:140] if desc else "Key Indian market & policy development.",
                        "Relevant to Indian builders, operators, and investors.",
                        "Tap Read Original below for full coverage.",
                    ],
                    "whyItMatters": "Tracking India-specific policy, infra, and capital shifts early compounds decision quality.",
                    "sourceUrl": link,
                    "imageUrl": pick_image("India", len(reels), item),
                    "relatedModelId": match_mental_model(title, desc, "India"),
                    "quiz": {
                        "question": "Why track local policy & infrastructure shifts alongside global tech news?",
                        "options": [
                            "Local rails and policy create asymmetric domestic opportunities",
                            "Global trends apply identically everywhere",
                            "Local execution constraints rarely matter",
                        ],
                        "correctIndex": 0,
                        "explanation": "Domestic policy and digital rails directly shape unit economics and distribution.",
                    },
                })
        except Exception:
            continue
        if len(reels) >= 3:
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
            link = (item.findtext("link") or "").strip()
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
                "hook": desc[:190] + ("..." if len(desc) > 190 else ""),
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
    data = fetch_json("https://hn.algolia.com/api/v1/search?tags=front_page&hitsPerPage=6")
    if not data:
        return []
    reels: list[dict[str, Any]] = []
    for idx, hit in enumerate(data.get("hits", [])[:4]):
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
    for idx, art in enumerate(mostread[:2]):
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
    return reels


def build_arxiv_reels(today_label: str) -> list[dict[str, Any]]:
    raw_xml = fetch_text("https://export.arxiv.org/rss/cs.AI")
    if not raw_xml:
        return []
    reels: list[dict[str, Any]] = []
    try:
        root = ET.fromstring(raw_xml)
        for idx, item in enumerate(root.findall(".//item")[:2]):
            title = (item.findtext("title") or "").strip().replace("\n", " ")
            link = (item.findtext("link") or "").strip()
            desc = (item.findtext("description") or "").strip().replace("\n", " ")
            if not title or not link:
                continue
            reels.append({
                "id": f"arxiv-ai-{idx}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}",
                "edition": "evening",
                "category": "Science",
                "source": "Nature",
                "pubDate": today_label,
                "title": title[:110],
                "hook": desc[:190] + ("..." if len(desc) > 190 else ""),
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
            item = root.find(".//item")
            if item is None:
                continue
            title = clean_html(item.findtext("title") or "")
            link = (item.findtext("link") or feed_url).strip()
            summary = clean_html(item.findtext("description") or "")
            if not title or not summary:
                continue
            sentences = [s.strip() for s in re.split(r"(?<=[.!?])\s+", summary) if len(s.strip()) > 25]
            takeaways = sentences[:3] if len(sentences) >= 3 else [
                summary[:140],
                f"Episode summary from {show_name}.",
                "Tap Read Original below to listen to the full episode.",
            ]
            reels.append({
                "id": f"pod-{re.sub(r'[^a-z0-9]+', '-', show_name.lower())}-{dt.datetime.now(dt.timezone.utc):%Y%m%d}",
                "edition": "evening",
                "category": category,
                "source": "Podcasts",
                "pubDate": f"{show_name} • {today_label}",
                "title": title[:110],
                "hook": summary[:190] + ("..." if len(summary) > 190 else ""),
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
    now = dt.datetime.now(dt.timezone.utc)
    today_label = now.strftime("%b %d, %Y")
    reels = (
        build_india_reels(today_label)
        + build_leadership_reels(today_label)
        + build_hn_reels(today_label)
        + build_podcast_reels(today_label)
        + build_wikipedia_reels(now, today_label)
        + build_arxiv_reels(today_label)
    )

    out_path = pathlib.Path(__file__).resolve().parent.parent / "web" / "daily-reels.json"
    out_path.parent.mkdir(parents=True, exist_ok=True)
    payload = {
        "generatedAt": now.isoformat(),
        "reels": reels,
    }
    out_path.write_text(json.dumps(payload, indent=2), encoding="utf-8")
    print(f"Wrote {len(reels)} reels to {out_path}")


if __name__ == "__main__":
    main()
