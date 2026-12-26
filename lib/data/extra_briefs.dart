import 'package:bitewise/models/brief_reel.dart';

/// Additional curated briefs so every topic has 5+ high-signal cards.
const List<BriefReel> extraTopicBriefs = [
  // INDIA (+3 -> total 5)
  BriefReel(
    id: 'in-gcc-boom-2026',
    edition: BriefEdition.morning,
    category: BriefCategory.india,
    source: 'Mint',
    pubDate: 'Dec 26, 2026',
    relatedModelId: 'mm-circle-competence',
    title: 'Global Capability Centers in India Are Shifting From Support to Core R&D',
    hook: 'Over 1,700 multinational GCCs now build core AI, chip design, and cloud platforms out of Bengaluru, Hyderabad, and Pune.',
    takeaways: [
      'GCCs are hiring senior product architects rather than pure maintenance staff.',
      'Tier-2 hubs like Ahmedabad, Kochi, and Jaipur are absorbing specialized talent.',
      'Local startup founders increasingly spin out of deep-tech GCC teams.',
    ],
    whyItMatters:
        'India’s tech talent moat is compounding into global IP ownership—not just cost arbitrage.',
    sourceUrl: 'https://www.livemint.com/technology',
    imageUrl:
        'https://images.unsplash.com/photo-1596176530529-78163a4f7af2?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How are multinational GCCs in India evolving?',
      options: [
        'Shifting from back-office support to core product and AI R&D',
        'Closing down engineering hubs',
        'Focusing solely on call-center operations',
      ],
      correctIndex: 0,
      explanation:
          'GCCs now own global product roadmaps, AI platforms, and semiconductor design.',
    ),
  ),
  BriefReel(
    id: 'in-retail-sip-wave',
    edition: BriefEdition.morning,
    category: BriefCategory.india,
    source: 'Mint',
    pubDate: 'Dec 26, 2026',
    relatedModelId: 'mm-compounding-flywheel',
    title: 'Domestic SIP Flows Are Cushioning Indian Equities Against Foreign Outflows',
    hook: 'Monthly systematic mutual-fund inflows from Indian households have created a steady structural bid.',
    takeaways: [
      'Consistent monthly SIPs reduce market volatility during global risk-off weeks.',
      'Financialization of household savings is shifting wealth from gold/cash to equities.',
      'Long-term compounding still rewards earnings growth over short-term flows.',
    ],
    whyItMatters:
        'Deep domestic capital markets lower India’s reliance on volatile foreign hot money.',
    sourceUrl: 'https://www.livemint.com/mutual-fund',
    imageUrl:
        'https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What structural role do monthly Indian SIP inflows play?',
      options: [
        'Provide a steady domestic capital buffer during foreign outflows',
        'Increase overnight currency volatility',
        'Eliminate all equity valuation risk',
      ],
      correctIndex: 0,
      explanation:
          'Recurring domestic inflows stabilize market liquidity when foreign funds rotate.',
    ),
  ),
  BriefReel(
    id: 'in-solar-grid-storage',
    edition: BriefEdition.evening,
    category: BriefCategory.india,
    source: 'Mint',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-second-order',
    title: 'Grid-Scale Battery Auctions Are Solving India’s Evening Peak Crunch',
    hook: 'Pairing solar parks with utility-scale storage is making round-the-clock clean power cheaper than new coal.',
    takeaways: [
      'Solar-plus-storage tariffs have fallen sharply as battery cell costs dropped.',
      'Industrial buyers are signing 24/7 renewable PPAs to cut power costs and emissions.',
      'Grid stability upgrades unlock EV fast-charging corridors across highways.',
    ],
    whyItMatters:
        'Cheaper, cleaner industrial power directly boosts India’s manufacturing competitiveness.',
    sourceUrl: 'https://www.livemint.com/industry/energy',
    imageUrl:
        'https://images.unsplash.com/photo-1509391366360-2e959784a276?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why are grid-scale batteries critical for India’s solar push?',
      options: [
        'They store daytime solar for evening peak demand',
        'They replace transmission lines completely',
        'They only work during monsoon months',
      ],
      correctIndex: 0,
      explanation:
          'Storage bridges the gap between sunny afternoon generation and evening demand.',
    ),
  ),

  // LEADERSHIP (+3 -> total 5)
  BriefReel(
    id: 'lead-written-culture',
    edition: BriefEdition.morning,
    category: BriefCategory.leadership,
    source: 'First Round',
    pubDate: 'Dec 26, 2026',
    relatedModelId: 'mm-feynman-technique',
    title: 'Why 2-Page Memos Beat 30-Slide Decks in High-Velocity Orgs',
    hook: 'Writing forces clear thinking; slide decks often hide fuzzy logic behind bullet points.',
    takeaways: [
      'Narrative memos expose missing assumptions before a meeting even starts.',
      'Spending the first 10 minutes reading silently ensures everyone has equal context.',
      'Remote and hybrid teams align faster when decisions live in searchable docs.',
    ],
    whyItMatters:
        'Clear prose scales leadership thinking across time zones without extra meetings.',
    sourceUrl: 'https://review.firstround.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why do narrative memos improve decision meetings?',
      options: [
        'They force crisp logic and give everyone shared context upfront',
        'They allow presenters to skip data',
        'They make meetings twice as long',
      ],
      correctIndex: 0,
      explanation:
          'Full sentences expose weak arguments that bulleted slides can disguise.',
    ),
  ),
  BriefReel(
    id: 'lead-blameless-postmortem',
    edition: BriefEdition.morning,
    category: BriefCategory.leadership,
    source: 'First Round',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-antifragility',
    title: 'Blameless Post-Mortems Turn Outages Into Institutional Speed',
    hook: 'When people fear blame, they hide near-misses; when systems are examined, reliability compounds.',
    takeaways: [
      'Focus on "what allowed this failure" rather than "who clicked the button".',
      'Require 1–2 concrete guardrail fixes (automated tests, alerts) per incident.',
      'Share post-mortems openly so neighboring teams never hit the same bug.',
    ],
    whyItMatters:
        'Psychological safety paired with strict engineering guardrails makes teams both faster and safer.',
    sourceUrl: 'https://review.firstround.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the main goal of a blameless post-mortem?',
      options: [
        'Fix systemic gaps so the team learns and prevents repeats',
        'Find one person to reprimand',
        'Hide incidents from other teams',
      ],
      correctIndex: 0,
      explanation:
          'Addressing root-cause safeguards turns mistakes into lasting system upgrades.',
    ),
  ),
  BriefReel(
    id: 'lead-two-way-doors',
    edition: BriefEdition.evening,
    category: BriefCategory.leadership,
    source: 'First Round',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-ooda-loop',
    title: 'Separate Reversible Two-Way Doors From Irreversible Bets',
    hook: 'Using heavy committee approvals on small reversible choices kills startup speed.',
    takeaways: [
      'Type 1 decisions (irreversible, high stakes) deserve deep debate and slow rigor.',
      'Type 2 decisions (reversible experiments) should be made at 70% information by the owner.',
      'Labeling a choice "two-way door" immediately lowers team anxiety.',
    ],
    whyItMatters:
        'Decision speed is a competitive moat when most choices can be rolled back in a day.',
    sourceUrl: 'https://review.firstround.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1552581234-26160f608093?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How should leaders handle reversible "two-way door" decisions?',
      options: [
        'Decide fast at ~70% info and iterate from real feedback',
        'Require multi-week executive committee sign-off',
        'Avoid making them until 100% certainty',
      ],
      correctIndex: 0,
      explanation:
          'Fast iteration on reversible choices preserves speed while saving rigor for irreversible bets.',
    ),
  ),

  // TECH/AI (+2 -> total 5)
  BriefReel(
    id: 'tech-evals-moat',
    edition: BriefEdition.evening,
    category: BriefCategory.techAi,
    source: 'Hacker News',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-goodharts-law',
    title: 'Why Custom Evals Are Becoming the Real Moat for AI Products',
    hook: 'Anyone can swap foundation models—teams with proprietary domain eval suites ship 3x more reliably.',
    takeaways: [
      'Golden test sets catch silent regressions whenever prompts or models update.',
      'Real user failure logs are more valuable than generic public benchmarks.',
      'Good evals let teams drop inference costs by testing smaller models safely.',
    ],
    whyItMatters:
        'Automated domain evals turn AI from fragile demos into dependable production software.',
    sourceUrl: 'https://news.ycombinator.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1555949963-aa79dcee981c?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What do custom domain evals unlock for AI product teams?',
      options: [
        'Safe model upgrades and cost-cutting without silent regressions',
        'Higher cloud token bills',
        'Removing all user feedback',
      ],
      correctIndex: 0,
      explanation:
          'Reliable evals let you swap in faster/cheaper models while proving quality holds.',
    ),
  ),
  BriefReel(
    id: 'tech-local-first-sync',
    edition: BriefEdition.morning,
    category: BriefCategory.techAi,
    source: 'Hacker News',
    pubDate: 'Dec 24, 2026',
    relatedModelId: 'mm-margin-of-safety',
    title: 'Local-First Apps Are Bringing Zero-Latency Speed Back to Software',
    hook: 'Reading and writing to an on-device database first—then syncing in the background—makes apps feel instant.',
    takeaways: [
      'Eliminates loading spinners on poor mobile or subway connections.',
      'Offline resilience turns flaky travel into uninterrupted productivity.',
      'Background sync engines handle conflict resolution transparently.',
    ],
    whyItMatters:
        'Perceived speed is one of the strongest drivers of daily consumer app retention.',
    sourceUrl: 'https://news.ycombinator.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why do local-first apps feel dramatically faster?',
      options: [
        'Reads and writes happen locally first, syncing in the background',
        'They require constant 5G connectivity',
        'They disable all local storage',
      ],
      correctIndex: 0,
      explanation:
          'Local reads/writes remove network round-trips from every user tap.',
    ),
  ),

  // MARKETS (+2 -> total 5)
  BriefReel(
    id: 'mkt-unit-economics',
    edition: BriefEdition.evening,
    category: BriefCategory.markets,
    source: 'Reuters',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-margin-of-safety',
    title: 'Investors Are Rewarding Free Cash Flow Conversion Over Top-Line Burn',
    hook: 'Capital markets have shifted permanently toward durable gross margins and disciplined CAC payback.',
    takeaways: [
      'Payback periods under 12 months give startups self-funding optionality.',
      'Gross margin quality matters more than subsidized top-line GMV.',
      'Profitable firms use downturns to acquire talent and market share cheaply.',
    ],
    whyItMatters:
        'Strong unit economics are the ultimate strategic freedom when capital tightens.',
    sourceUrl: 'https://www.reuters.com/markets/',
    imageUrl:
        'https://images.unsplash.com/photo-1642543492481-44e81e3914a7?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What strategic advantage do sub-12-month CAC payback businesses hold?',
      options: [
        'Self-funding growth without relying on external capital cycles',
        'Higher cash burn per customer',
        'Lower gross margins',
      ],
      correctIndex: 0,
      explanation:
          'Fast payback recycles cash quickly into new growth without dilution.',
    ),
  ),
  BriefReel(
    id: 'mkt-capex-supercycle',
    edition: BriefEdition.morning,
    category: BriefCategory.markets,
    source: 'Reuters',
    pubDate: 'Dec 24, 2026',
    relatedModelId: 'mm-second-order',
    title: 'Grid, Cooling & Power Gear Are the Quiet Winners of the AI Capex Cycle',
    hook: 'While chipmakers grab headlines, transformers, liquid cooling, and industrial power face multi-year backlogs.',
    takeaways: [
      'Data centers require massive upgrades to substations and thermal management.',
      'Picks-and-shovels suppliers often face less binary product-cycle risk.',
      'Long lead times give incumbent electrical equipment makers pricing power.',
    ],
    whyItMatters:
        'Second-order thinking looks past the headline winner to the bottlenecks enabling it.',
    sourceUrl: 'https://www.reuters.com/markets/',
    imageUrl:
        'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why are power and cooling suppliers benefiting from AI data centers?',
      options: [
        'They solve physical bottlenecks with multi-year order backlogs',
        'Data centers require zero electricity',
        'They compete directly in consumer social media',
      ],
      correctIndex: 0,
      explanation:
          'Physical power and thermal constraints create durable demand for picks-and-shovels suppliers.',
    ),
  ),

  // SCIENCE (+3 -> total 5)
  BriefReel(
    id: 'sci-crispr-therapies',
    edition: BriefEdition.morning,
    category: BriefCategory.science,
    source: 'Nature',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-first-principles',
    title: 'Base Editing Is Turning Genetic Medicine From Symptom Care to One-Time Cures',
    hook: 'Precision single-letter DNA edits are entering clinical pipelines for inherited blood and metabolic disorders.',
    takeaways: [
      'Base editors change a single DNA base without cutting both strands.',
      'Reduces off-target chromosomal rearrangements compared to older tools.',
      'Manufacturing and delivery to specific organs remain the key scaling hurdle.',
    ],
    whyItMatters:
        'Programmable biology is moving from lab discovery to repeatable therapeutic engineering.',
    sourceUrl: 'https://www.nature.com/subjects/gene-therapy',
    imageUrl:
        'https://images.unsplash.com/photo-1530026405186-ed1f139313f8?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How does DNA base editing reduce risk compared to double-strand cuts?',
      options: [
        'It alters a single base without breaking both DNA strands',
        'It edits RNA only outside the body',
        'It requires daily lifelong pills',
      ],
      correctIndex: 0,
      explanation:
          'Avoiding double-strand breaks lowers unintended chromosomal rearrangements.',
    ),
  ),
  BriefReel(
    id: 'sci-sodium-batteries',
    edition: BriefEdition.evening,
    category: BriefCategory.science,
    source: 'Nature',
    pubDate: 'Dec 24, 2026',
    relatedModelId: 'mm-asymmetric-barbell',
    title: 'Sodium-Ion Batteries Are Unlocking Lithium-Free Stationary Storage',
    hook: 'Abundant salt-derived chemistry trades a bit of energy density for lower cost and cold-weather resilience.',
    takeaways: [
      'Sodium is thousands of times more abundant than lithium in Earth’s crust.',
      'Performs reliably in sub-zero temperatures and resists thermal runaway.',
      'Ideal for two-wheelers, grid storage, and entry-level urban EVs.',
    ],
    whyItMatters:
        'Diverse battery chemistries prevent single-mineral supply bottlenecks from stalling electrification.',
    sourceUrl: 'https://www.nature.com/subjects/batteries',
    imageUrl:
        'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Where do sodium-ion batteries shine most today?',
      options: [
        'Low-cost stationary grid storage and short-range urban mobility',
        'Long-haul commercial aviation',
        'Smartphone processors',
      ],
      correctIndex: 0,
      explanation:
          'Abundant materials and safety make sodium-ion ideal where weight is less critical than cost.',
    ),
  ),
  BriefReel(
    id: 'sci-circadian-light',
    edition: BriefEdition.morning,
    category: BriefCategory.science,
    source: 'Nature',
    pubDate: 'Dec 23, 2026',
    relatedModelId: 'mm-pareto-80-20',
    title: 'Morning Sunlight Within 30 Minutes Anchors Focus and Sleep Quality',
    hook: 'Specialized retinal cells signal your brain’s master clock when exposed to bright natural outdoor light.',
    takeaways: [
      'Outdoor daylight is 10–50x brighter than indoor office bulbs even on cloudy days.',
      'Sets a ~16-hour countdown timer for natural evening melatonin release.',
      'Costs zero dollars and outperforms most productivity supplements.',
    ],
    whyItMatters:
        'High-leverage biological habits protect sustained cognitive energy across demanding weeks.',
    sourceUrl: 'https://www.nature.com/subjects/circadian-rhythms',
    imageUrl:
        'https://images.unsplash.com/photo-1470252649378-9c29740c9fa8?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why is 10 minutes of morning outdoor light more effective than indoor bulbs?',
      options: [
        'Natural daylight is dramatically brighter and triggers the circadian clock',
        'Indoor lights block oxygen',
        'Melatonin only works outdoors',
      ],
      correctIndex: 0,
      explanation:
          'Bright outdoor lux intensity resets the master clock far more reliably than indoor lighting.',
    ),
  ),

  // HISTORY (+3 -> total 5)
  BriefReel(
    id: 'hist-container-box',
    edition: BriefEdition.morning,
    category: BriefCategory.history,
    source: 'Wikipedia',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-first-principles',
    title: 'How One Standardized Steel Box Cut Global Shipping Costs by 90%',
    hook: 'Before Malcolm McLean’s 1956 shipping container, loading a single cargo ship took days of manual labor.',
    takeaways: [
      'Intermodal standardization let the same box move from ship to rail to truck untouched.',
      'Port turnaround times shrank from weeks to hours.',
      'Lower freight friction reshaped global manufacturing and retail.',
    ],
    whyItMatters:
        'Standardized interfaces—whether steel boxes or open APIs—unlock exponential ecosystem scale.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Containerization',
    imageUrl:
        'https://images.unsplash.com/photo-1494412574643-ff11b0a5c1c3?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What made containerization transformative for global trade?',
      options: [
        'A standardized box that moved seamlessly across ships, trains, and trucks',
        'Building larger wooden crates',
        'Banning rail freight',
      ],
      correctIndex: 0,
      explanation:
          'Standardized interfaces eliminated slow manual repacking at every transfer point.',
    ),
  ),
  BriefReel(
    id: 'hist-bell-labs',
    edition: BriefEdition.evening,
    category: BriefCategory.history,
    source: 'Wikipedia',
    pubDate: 'Dec 24, 2026',
    relatedModelId: 'mm-asymmetric-barbell',
    title: 'Why Bell Labs Produced the Transistor, Unix, and Information Theory',
    hook: 'Pairing urgent real-world telecom bottlenecks with patient, curious researchers sparked the modern digital age.',
    takeaways: [
      'Teams sat in physical proximity across physics, math, and engineering.',
      'Clear practical problems (amplifying long-distance calls) anchored deep research.',
      'Long-horizon funding allowed fundamental breakthroughs to mature.',
    ],
    whyItMatters:
        'Great R&D cultures pair real-world constraints with freedom to explore first principles.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Bell_Labs',
    imageUrl:
        'https://images.unsplash.com/photo-1581092160562-40aa08e78837?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What fueled Bell Labs’ extraordinary run of inventions?',
      options: [
        'Real-world technical bottlenecks paired with cross-disciplinary curiosity',
        'Isolating mathematicians from engineers',
        'Requiring weekly short-term ad revenue',
      ],
      correctIndex: 0,
      explanation:
          'Practical problems grounded deep research while cross-pollination sparked breakthroughs.',
    ),
  ),
  BriefReel(
    id: 'hist-medici-banking',
    edition: BriefEdition.morning,
    category: BriefCategory.history,
    source: 'Wikipedia',
    pubDate: 'Dec 23, 2026',
    relatedModelId: 'mm-margin-of-safety',
    title: 'Double-Entry Bookkeeping Quietly Powered the Renaissance',
    hook: 'Tracking debits and credits systematically let merchants price risk, pool capital, and scale across Europe.',
    takeaways: [
      'Codified by Luca Pacioli in 1494 to prevent fraud and track true profit.',
      'Clear ledgers built trust among distant partners who never met.',
      'Better measurement tools often precede major economic expansions.',
    ],
    whyItMatters:
        'Clean unit-level visibility is still what separates durable companies from chaotic ones.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Double-entry_bookkeeping',
    imageUrl:
        'https://images.unsplash.com/photo-1565514020179-026b92b84bb6?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why did double-entry bookkeeping accelerate Renaissance commerce?',
      options: [
        'It created reliable financial visibility and trust across distant partners',
        'It eliminated all taxes',
        'It replaced silver coins with paper',
      ],
      correctIndex: 0,
      explanation:
          'Accurate ledgers allowed merchants to verify profit, catch errors, and pool capital safely.',
    ),
  ),

  // WORLD (+2 -> total 5)
  BriefReel(
    id: 'wld-semiconductor-chokepoints',
    edition: BriefEdition.evening,
    category: BriefCategory.world,
    source: 'Reuters',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-switching-costs',
    title: 'Why No Single Country Controls the Full Semiconductor Supply Chain',
    hook: 'Leading-edge chips rely on US design tools, Dutch lithography, Japanese chemicals, and Taiwanese fabs.',
    takeaways: [
      'EUV lithography machines contain over 100,000 precision parts from global suppliers.',
      'Building redundant domestic supply chains takes decades and tens of billions.',
      'Geopolitics now treats fab capacity as critical national infrastructure.',
    ],
    whyItMatters:
        'Global interdependence creates both massive efficiency and strategic supply-chain risk.',
    sourceUrl: 'https://www.reuters.com/technology/',
    imageUrl:
        'https://images.unsplash.com/photo-1591799264318-7e6ef8ddb7ea?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why is replicating the semiconductor supply chain in one country so hard?',
      options: [
        'Critical IP, tools, and materials are deeply specialized across multiple nations',
        'Chips only require raw sand',
        'Software engineers can replace fabs',
      ],
      correctIndex: 0,
      explanation:
          'Each layer—EDA, lithography, wafers, packaging—depends on decades of specialized ecosystems.',
    ),
  ),
  BriefReel(
    id: 'wld-malacca-strait',
    edition: BriefEdition.morning,
    category: BriefCategory.world,
    source: 'Wikipedia',
    pubDate: 'Dec 24, 2026',
    relatedModelId: 'mm-base-rates',
    title: 'A Narrow 65-km Strait Carries Roughly a Third of Global Sea Trade',
    hook: 'The Strait of Malacca links the Indian and Pacific Oceans—making it one of the world’s busiest maritime arteries.',
    takeaways: [
      'Over 90,000 vessels transit the strait annually carrying energy and manufactured goods.',
      'Alternative shipping routes add days of fuel and freight cost.',
      'Port efficiency in Singapore and Indian Ocean hubs shapes Asian trade speed.',
    ],
    whyItMatters:
        'Physical geography quietly dictates freight rates, energy security, and supply-chain buffers.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Strait_of_Malacca',
    imageUrl:
        'https://images.unsplash.com/photo-1578575437130-527eed3abbec?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why is the Strait of Malacca strategically critical to global trade?',
      options: [
        'Roughly a third of global maritime trade passes through this narrow channel',
        'It is the only freshwater canal in Asia',
        'It carries zero energy shipments',
      ],
      correctIndex: 0,
      explanation:
          'Its narrow geography makes it a vital link between Indian Ocean and Pacific trade.',
    ),
  ),
  // INTERESTING FACTS & CURRENT AFFAIRS
  BriefReel(
    id: 'fact-venus-day-year',
    edition: BriefEdition.evening,
    category: BriefCategory.science,
    source: 'Nature',
    pubDate: 'Interesting Fact',
    relatedModelId: 'mm-first-principles',
    intuitionHook: IntuitionHook(
      prompt: 'Fun fact guess: on Venus, which is longer?',
      options: ['A day on Venus', 'A year on Venus', 'They are equal'],
      correctIndex: 0,
    ),
    title: 'A Single Day on Venus Lasts Longer Than an Entire Venusian Year',
    hook: 'Venus spins backward so slowly that it completes an orbit around the Sun in 225 Earth days—before finishing one 243-day rotation.',
    takeaways: [
      'One sidereal rotation on Venus takes 243 Earth days, while its orbit takes 224.7 days.',
      'It also rotates clockwise (retrograde), so the Sun rises in the west.',
      'Thick sulfuric-acid clouds trap heat, making Venus hotter than Mercury at ~465°C.',
    ],
    whyItMatters:
        'Counter-intuitive facts remind us not to assume Earth’s familiar rhythms apply elsewhere in nature or markets.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Venus',
    imageUrl:
        'https://images.unsplash.com/photo-1614730321146-b6fa6a46bcb4?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why is a day on Venus longer than its year?',
      options: [
        'Its axial rotation (243 Earth days) is slower than its orbit (225 days)',
        'Venus is closer to the Sun than Mercury',
        'Venus has two moons slowing it down',
      ],
      correctIndex: 0,
      explanation:
          'Venus takes 243 Earth days to spin once on its axis versus 225 days to orbit the Sun.',
    ),
  ),
  BriefReel(
    id: 'fact-octopus-hearts',
    edition: BriefEdition.morning,
    category: BriefCategory.science,
    source: 'Nature',
    pubDate: 'Interesting Fact',
    relatedModelId: 'mm-antifragility',
    title: 'Octopuses Have Three Hearts, Nine Brains, and Copper-Based Blue Blood',
    hook: 'Two hearts pump blood to the gills while a third circulates it to the body—and two-thirds of its neurons live in its arms.',
    takeaways: [
      'Copper-rich hemocyanin makes octopus blood blue and efficient in cold, low-oxygen water.',
      'Each arm has its own neural cluster capable of tasting and gripping independently.',
      'Its systemic heart actually pauses while swimming, which is why octopuses prefer crawling.',
    ],
    whyItMatters:
        'Distributed intelligence—where local nodes act fast without waiting on HQ—is nature’s original edge architecture.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Octopus',
    imageUrl:
        'https://images.unsplash.com/photo-1545671913-b89ac1b4ac10?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why is octopus blood blue instead of red?',
      options: [
        'It uses copper-based hemocyanin instead of iron-based hemoglobin',
        'It reflects ocean water',
        'It lacks oxygen completely',
      ],
      correctIndex: 0,
      explanation:
          'Hemocyanin uses copper to bind oxygen efficiently in cold, deep ocean environments.',
    ),
  ),
];
