import 'package:bitewise/data/extra_briefs.dart';
import 'package:bitewise/data/mental_models_extra.dart';
import 'package:bitewise/models/brief_reel.dart';

/// Default publisher toggles; Declassified Archives is opt-in by default.
const Map<String, bool> defaultBriefSources = {
  'Reuters': true,
  'Mint': true,
  'ET Markets': true,
  'The Hindu': true,
  'PIB India': true,
  'BSE Filings': true,
  'First Round': true,
  'Hacker News': true,
  'Podcasts': true,
  'Wikipedia': true,
  'Nature': true,
  'BiteWise': true,
  'Declassified Archives': false,
};

/// Curated Morning (7 AM) and Evening (6 PM) DailyPulse smart brief reels.
const List<BriefReel> starterBriefReels = [
  ..._coreBriefReels,
  ...extraTopicBriefs,
  ...extraMentalModels,
];

const List<BriefReel> _coreBriefReels = [
  // INDIA & LEADERSHIP PROMINENT STARTERS (MORNING)
  BriefReel(
    id: 'in-dpi-global-2026',
    edition: BriefEdition.morning,
    category: BriefCategory.india,
    source: 'Mint',
    pubDate: 'Dec 26, 2026',
    relatedModelId: 'mm-compounding-flywheel',
    intuitionHook: IntuitionHook(
      prompt: 'Quick guess: how many countries are adopting UPI-style rails?',
      options: ['3 countries', '10+ countries', '25+ countries'],
      correctIndex: 1,
    ),
    title: 'India’s Digital Public Infrastructure Is Scaling Across 10+ Nations',
    hook: 'UPI, ONDC, and account-aggregator rails are turning into India’s highest-leverage tech export.',
    takeaways: [
      'Instant cross-border QR payments lower remittance fees for diaspora & travelers.',
      'Open protocols let startups innovate without rebuilding banking settlement rails.',
      'Formalized digital cashflow data unlocks credit for millions of small merchants.',
    ],
    whyItMatters:
        'For Indian builders and investors, open public rails expand the addressable market for every fintech and SaaS product.',
    sourceUrl: 'https://www.livemint.com/industry/banking',
    imageUrl:
        'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why do open digital public rails accelerate startup innovation in India?',
      options: [
        'Startups build on shared standards instead of rebuilding core rails',
        'They require single-bank exclusivity',
        'They increase merchant settlement fees',
      ],
      correctIndex: 0,
      explanation:
          'Shared open protocols lower entry barriers and let teams focus on customer value.',
    ),
  ),
  BriefReel(
    id: 'lead-context-not-control',
    edition: BriefEdition.morning,
    category: BriefCategory.leadership,
    source: 'First Round',
    pubDate: 'Dec 26, 2026',
    relatedModelId: 'mm-second-order',
    title: 'Great Leaders Delegate Context, Not Just Tasks',
    hook: 'Why micromanagement slows teams down—and how crisp guardrails unlock high-speed ownership.',
    takeaways: [
      'State the outcome, constraints, and "why"—let the owner design the "how".',
      'Shared context eliminates 80% of back-and-forth Slack escalations.',
      'Review decisions via post-mortems, not pre-approval bottlenecks.',
    ],
    whyItMatters:
        'As teams scale past 10 people, leadership leverage shifts from personal output to decision quality across the org.',
    sourceUrl: 'https://review.firstround.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What replaces micromanagement in high-trust, fast-moving teams?',
      options: [
        'Delegating full context, constraints, and clear outcomes',
        'Adding daily status approval meetings',
        'Keeping strategy secret from execution owners',
      ],
      correctIndex: 0,
      explanation:
          'When owners understand the goal and constraints, they make fast, aligned calls independently.',
    ),
  ),
  BriefReel(
    id: 'in-mfg-corridor-2026',
    edition: BriefEdition.evening,
    category: BriefCategory.india,
    source: 'Mint',
    pubDate: 'Dec 26, 2026',
    relatedModelId: 'mm-switching-costs',
    title: 'India’s Electronics & Precision Export Share Hits New Highs',
    hook: 'Component localization and PLI-backed corridors are shifting global OEM supply chains toward India.',
    takeaways: [
      'Smartphone and precision sub-assembly exports are outpacing legacy sectors.',
      'Localizing tier-2 suppliers cuts import lead times and working-capital drag.',
      'Skilled engineering talent gives India an edge in R&D-heavy manufacturing.',
    ],
    whyItMatters:
        'Long-term compounding in Indian equities increasingly favors firms owning proprietary tooling and export-grade quality.',
    sourceUrl: 'https://www.livemint.com/companies',
    imageUrl:
        'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What gives Indian precision manufacturers stronger margin durability?',
      options: [
        'Owning localized components, tooling, and R&D',
        'Purely importing final kits without local value-add',
        'Short-term seasonal discounting',
      ],
      correctIndex: 0,
      explanation:
          'Higher domestic value-add and proprietary tooling create stronger customer stickiness.',
    ),
  ),
  BriefReel(
    id: 'lead-1on1-coaching',
    edition: BriefEdition.evening,
    category: BriefCategory.leadership,
    source: 'First Round',
    pubDate: 'Dec 26, 2026',
    relatedModelId: 'mm-echo-clarify',
    title: 'Turn 1-on-1s From Status Updates Into Coaching Moments',
    hook: 'If your 1-on-1s are just project checklists, you are missing the highest-leverage 30 minutes of the week.',
    takeaways: [
      'Move routine status updates to async written docs before the meeting.',
      'Ask: "Where are you stuck?" and "What decision feels ambiguous right now?"',
      'End with one clear next experiment rather than vague advice.',
    ],
    whyItMatters:
        'Great managers multiply retention and growth by unblocking people—not reading status trackers aloud.',
    sourceUrl: 'https://review.firstround.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What should replace status updates during a 1-on-1?',
      options: [
        'Unblocking tough decisions, feedback, and career coaching',
        'Reading Jira tickets line by line',
        'Canceling all async written updates',
      ],
      correctIndex: 0,
      explanation:
          'Async updates free live 1-on-1 time for high-trust coaching and alignment.',
    ),
  ),

  // MORNING EDITION (6 reels)
  BriefReel(
    id: 'm-ai-edge-2026',
    edition: BriefEdition.morning,
    category: BriefCategory.techAi,
    source: 'Reuters',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-rule-of-72',
    intuitionHook: IntuitionHook(
      prompt: 'Guess: how much RAM does a 4-bit quantized reasoning model need?',
      options: ['Under 3 GB', '16 GB', '64 GB'],
      correctIndex: 0,
    ),
    title: 'Small Reasoning Models Are Replacing Cloud APIs on Phones',
    hook:
        'Why flagship smartphones are running multi-step reasoning locally with zero latency and lower cloud bills.',
    takeaways: [
      '4-bit quantization shrinks capable models under 3 GB of RAM.',
      'On-device inference cuts recurring per-query API costs for consumer apps.',
      'Privacy-first local processing removes the need to transmit user data.',
    ],
    whyItMatters:
        'Builders can ship snappy, always-available AI features with predictable margins instead of scaling token bills linearly with users.',
    sourceUrl: 'https://www.reuters.com/technology/artificial-intelligence/',
    imageUrl:
        'https://images.unsplash.com/photo-1677442136019-21780ecad995?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'What is the biggest commercial advantage of running quantized models directly on-device?',
      options: [
        'Eliminates per-query cloud API cost scaling',
        'Requires faster 5G connections',
        'Removes the need for battery optimization',
        'Prevents app updates',
      ],
      correctIndex: 0,
      explanation:
          "Local inference shifts compute to the user's chip, avoiding rising cloud token fees as usage grows.",
    ),
  ),
  BriefReel(
    id: 'm-india-mfg-shift',
    edition: BriefEdition.morning,
    category: BriefCategory.markets,
    source: 'Reuters',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-feynman-technique',
    title: 'Import Substitution Is Quietly Reshaping Industrial Margins',
    hook:
        'Domestic suppliers in electronics and precision engineering are capturing higher-value global contracts.',
    takeaways: [
      'Global OEMs are diversifying supply chains beyond single-country concentration.',
      'Component localization lowers logistics risk and working-capital drag.',
      'Capex cycles favor firms building proprietary tooling and IP.',
    ],
    whyItMatters:
        'For operators and investors, margin durability now follows firms that own critical domestic inputs rather than simple assembly.',
    sourceUrl: 'https://www.reuters.com/markets/asia/',
    imageUrl:
        'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'What drives stronger margin durability in import-substitution supply chains?',
      options: [
        'Low-margin final assembly',
        'Owning critical localized components & IP',
        'Relying purely on imported kits',
        'Short-term promotional discounting',
      ],
      correctIndex: 1,
      explanation:
          'Firms controlling specialized local components capture higher value and face lower switching threats.',
    ),
  ),
  BriefReel(
    id: 'm-agent-workflows',
    edition: BriefEdition.morning,
    category: BriefCategory.techAi,
    source: 'Reuters',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-attention-residue',
    title: 'Why Teams Are Shifting From Chatbots to Automated Workflows',
    hook:
        'Single-turn chat prompts are giving way to bounded, auditable multi-step pipelines.',
    takeaways: [
      'Deterministic guardrails cut hallucination risk in finance and ops.',
      'Human-in-the-loop approvals speed up adoption among enterprise buyers.',
      'Measuring task-completion cost beats counting raw prompt volume.',
    ],
    whyItMatters:
        'Startups that own a complete end-to-end outcome outperform generic chat wrappers with thin retention.',
    sourceUrl: 'https://www.reuters.com/technology/',
    imageUrl:
        'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'What makes bounded AI workflows easier for enterprises to adopt than open-ended chatbots?',
      options: [
        'Deterministic guardrails & human approvals',
        'Higher token usage per task',
        'Removing all audit logs',
        'Requiring zero domain data',
      ],
      correctIndex: 0,
      explanation:
          'Predictable guardrails and clear approval checkpoints lower operational risk.',
    ),
  ),
  BriefReel(
    id: 'm-pricing-power',
    edition: BriefEdition.morning,
    category: BriefCategory.markets,
    source: 'Wikipedia',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-switching-costs',
    title: 'How Switching Costs Create Quiet Compounding Moats',
    hook:
        'Businesses with embedded workflows rarely win on the lowest price—they win on reliability.',
    takeaways: [
      'High switching costs protect net dollar retention during slowdowns.',
      'Data integrations and team habits matter more than headline feature lists.',
      'Incremental pricing power flows straight to operating cash flow.',
    ],
    whyItMatters:
        'When evaluating any strategy, ask how painful it would be for a customer to rip your product out next quarter.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Switching_barriers',
    imageUrl:
        'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          "Which factor most directly protects a product's net retention during budget cuts?",
      options: [
        'Frequent flash discounts',
        'High workflow switching costs',
        'Longer landing pages',
        'Unbundled free trials',
      ],
      correctIndex: 1,
      explanation:
          'Embedded workflows and data integrations make churning far costlier than renewing.',
    ),
  ),
  BriefReel(
    id: 'm-upi-instant-rails',
    edition: BriefEdition.morning,
    category: BriefCategory.world,
    source: 'Wikipedia',
    pubDate: 'Dec 25, 2026',
    title: 'Digital Public Infrastructure Is Becoming an Export Model',
    hook:
        'Real-time interoperable payment rails are slashing transaction friction across emerging economies.',
    takeaways: [
      'Open API standards let startups innovate without rebuilding core rails.',
      'Near-zero merchant settlement costs unlock micro-transactions at scale.',
      'Cross-border linkages simplify remittances and travel payments.',
    ],
    whyItMatters:
        'Public-private digital rails expand the total addressable market for every fintech, SaaS, and e-commerce builder.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Unified_Payments_Interface',
    imageUrl:
        'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'What is a core benefit of open, interoperable payment rails?',
      options: [
        'Higher settlement fees',
        'Startups can build atop shared standards without rebuilding core rails',
        'Slower cross-bank clearing',
        'Single-vendor lock-in',
      ],
      correctIndex: 1,
      explanation:
          'Shared open standards lower barriers to entry and accelerate ecosystem innovation.',
    ),
  ),
  BriefReel(
    id: 'm-submarine-cables',
    edition: BriefEdition.morning,
    category: BriefCategory.world,
    source: 'Wikipedia',
    pubDate: 'Dec 24, 2026',
    intuitionHook: IntuitionHook(
      prompt: 'Quick guess: how much global internet data travels underwater?',
      options: ['~25%', '~60%', 'Over 98%'],
      correctIndex: 2,
    ),
    title: 'Over 98% of Global Internet Data Travels Underwater',
    hook:
        'Not satellites—hair-thin glass fibers resting miles beneath the ocean carry nearly every message you send.',
    takeaways: [
      'Roughly 550+ active submarine cables connect continents across ocean floors.',
      'Satellites handle less than 2% of international traffic due to bandwidth limits.',
      'Specialized repair ships fix deep-sea cuts triggered by anchors or earthquakes.',
    ],
    whyItMatters:
        'Understanding physical bottlenecks explains why cloud regions, latency routing, and maritime security remain strategic priorities.',
    sourceUrl:
        'https://en.wikipedia.org/wiki/Submarine_communications_cable',
    imageUrl:
        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'Approximately what share of intercontinental internet traffic travels via undersea cables?',
      options: ['~25%', '~50%', '~75%', 'Over 98%'],
      correctIndex: 3,
      explanation:
          'Fiber-optic submarine cables carry nearly all global international data due to superior bandwidth and low latency.',
    ),
  ),

  // EVENING EDITION (5 reels)
  BriefReel(
    id: 'e-spaced-rep-neuro',
    edition: BriefEdition.evening,
    category: BriefCategory.science,
    source: 'Nature',
    pubDate: 'Dec 25, 2026',
    relatedModelId: 'mm-feynman-technique',
    title: 'Why Reviewing an Idea After 72 Hours Locks It In',
    hook:
        'Most headline readers forget 70% of what they skim within a day—unless they trigger active recall.',
    takeaways: [
      'Memory decays exponentially without retrieval practice (forgetting curve).',
      'A single low-stakes quiz strengthens neural pathways far more than re-reading.',
      'Spacing reviews across days signals the brain that a fact is long-term useful.',
    ],
    whyItMatters:
        'Turning passive scrolling into 1-question micro-quizzes converts 5 minutes of downtime into durable compounding knowledge.',
    sourceUrl: 'https://www.nature.com/subjects/cognitive-neuroscience',
    imageUrl:
        'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'Which study habit outperforms passive re-reading for long-term retention?',
      options: [
        'Highlighting entire paragraphs',
        'Spaced active recall quizzes',
        'Reading faster without pauses',
        'Saving links without revisiting them',
      ],
      correctIndex: 1,
      explanation:
          'Retrieving an answer from memory reinforces the pathway far more effectively than re-exposure.',
    ),
  ),
  BriefReel(
    id: 'e-declassified-apollo',
    edition: BriefEdition.evening,
    category: BriefCategory.history,
    source: 'Declassified Archives',
    pubDate: 'Dec 24, 2026',
    relatedModelId: 'mm-echo-clarify',
    title: 'The 1202 Alarm That Nearly Aborted Apollo 11',
    hook:
        'Public mission transcripts reveal how calm triage saved the Moon landing with seconds of fuel to spare.',
    takeaways: [
      'The 1202 alarm signaled an executive overflow in the lunar guidance computer.',
      'Software priority scheduling kept essential descent tasks running automatically.',
      'Flight controllers cleared the landing in seconds by trusting pre-tested limits.',
    ],
    whyItMatters:
        'Resilient systems survive unexpected overloads when priority rules are explicit before a crisis hits.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Apollo_Guidance_Computer',
    imageUrl:
        'https://images.unsplash.com/photo-1461360370896-922624d12a74?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          "Why didn't the 1202 computer alarm crash the Apollo 11 landing?",
      options: [
        'Manual backup rockets took over',
        'Priority scheduling preserved critical descent tasks',
        'Mission Control rebooted the spacecraft',
        'The alarm was purely decorative',
      ],
      correctIndex: 1,
      explanation:
          'The guidance computer automatically dropped low-priority jobs while keeping navigation and landing active.',
    ),
  ),
  BriefReel(
    id: 'e-sleep-memory',
    edition: BriefEdition.evening,
    category: BriefCategory.science,
    source: 'Nature',
    pubDate: 'Dec 24, 2026',
    title: 'How Deep Sleep Consolidates What You Learned Today',
    hook:
        'Your brain replays key daylight patterns at night, pruning noise and locking in useful models.',
    takeaways: [
      'Slow-wave sleep transfers fragile memories from hippocampus to cortex.',
      'Consistent wind-down timing improves next-day recall and focus.',
      'Even one short evening review cues the brain on what to prioritize.',
    ],
    whyItMatters:
        'Pairing a calm 3-minute evening brief with solid sleep beats late-night doomscrolling for next-day clarity.',
    sourceUrl: 'https://www.nature.com/subjects/sleep',
    imageUrl:
        'https://images.unsplash.com/photo-1507413245164-6160d8298b31?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'Which brain process occurs heavily during slow-wave deep sleep?',
      options: [
        'Transferring short-term memories to long-term storage',
        'Deleting all newly learned facts',
        'Increasing cortisol spikes',
        'Disabling neural plasticity',
      ],
      correctIndex: 0,
      explanation:
          'Slow-wave sleep helps stabilize and consolidate important information learned during the day.',
    ),
  ),
  BriefReel(
    id: 'e-printing-press',
    edition: BriefEdition.evening,
    category: BriefCategory.history,
    source: 'Wikipedia',
    pubDate: 'Dec 23, 2026',
    title: 'How Movable Type Cut Book Costs by Over 90%',
    hook:
        "Before Gutenberg, a single manuscript could cost as much as a farm; mass printing ignited Europe's knowledge boom.",
    takeaways: [
      'Falling reproduction costs turned information from a luxury into a public good.',
      'Standardized editions enabled scientific replication across borders.',
      'Every major media shift—print, web, AI—first lowers distribution cost.',
    ],
    whyItMatters:
        'History shows the biggest winners during media revolutions build trust, curation, and verification layers.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Printing_press',
    imageUrl:
        'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'What typically becomes more valuable when information distribution gets nearly free?',
      options: [
        'Unfiltered volume',
        'Trust, curation, and verification',
        'Longer copy without summaries',
        'Slower publishing cycles',
      ],
      correctIndex: 1,
      explanation:
          'When anyone can publish cheaply, scarce human attention shifts toward reliable, curated sources.',
    ),
  ),
  BriefReel(
    id: 'e-gps-relativity',
    edition: BriefEdition.evening,
    category: BriefCategory.world,
    source: 'Wikipedia',
    pubDate: 'Dec 23, 2026',
    intuitionHook: IntuitionHook(
      prompt: 'Guess: daily GPS drift without Einstein’s relativity math?',
      options: ['~10 meters', '~500 meters', '10+ km'],
      correctIndex: 2,
    ),
    title: "Why Your Phone's GPS Needs Einstein's Relativity Daily",
    hook:
        'Satellite clocks run slightly faster in orbit—without relativistic corrections, maps would drift by 10+ km each day.',
    takeaways: [
      'Weaker gravity at 20,200 km speeds satellite atomic clocks by +45 µs/day.',
      'Orbital velocity slows them slightly by -7 µs/day (net +38 µs/day).',
      "Engineers bake Einstein's math directly into satellite clock frequencies.",
    ],
    whyItMatters:
        'Abstract physics discoveries often become invisible daily infrastructure decades after publication.',
    sourceUrl:
        'https://en.wikipedia.org/wiki/Error_analysis_for_the_Global_Positioning_System',
    imageUrl:
        'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          "What would happen to GPS accuracy without Einstein's relativity corrections?",
      options: [
        'No noticeable effect',
        'Errors would drift by ~10+ kilometers per day',
        'Maps would only work at night',
        'Phones would lose cellular signal',
      ],
      correctIndex: 1,
      explanation:
          'Even a 38-microsecond daily clock offset translates into over 10 km of positioning error.',
    ),
  ),

  // PODCAST EPISODE SUMMARIES
  BriefReel(
    id: 'pod-acquired-costco',
    edition: BriefEdition.morning,
    category: BriefCategory.markets,
    source: 'Podcasts',
    pubDate: 'Acquired Podcast • Costco Episode',
    relatedModelId: 'mm-compounding-flywheel',
    title: 'How Scale Shared Back With Customers Built an Unbeatable Moat',
    hook: 'Key lessons from the Acquired Costco episode on why capping margins creates fierce customer loyalty.',
    takeaways: [
      'Capping gross markup (~14–15%) forces ruthless SKU curation and supplier leverage.',
      'Every dollar of scale efficiency goes straight into lower prices, driving renewal rates above 90%.',
      'Membership fees fund the profit pool while merchandise runs near breakeven.',
    ],
    whyItMatters:
        'Giving away scale savings to users looks crazy short-term—and becomes impossible for competitors to copy.',
    sourceUrl: 'https://www.acquired.fm/episodes/costco',
    imageUrl:
        'https://images.unsplash.com/photo-1478737270239-2f02b77fc618?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'How does a "scale economies shared" model build a compounding moat?',
      options: [
        'Raising markups as volume grows',
        'Passing scale savings back to customers as lower prices',
        'Expanding into thousands of uncurated SKUs',
      ],
      correctIndex: 1,
      explanation:
          'Lower prices drive higher volume and renewal rates, which further lowers unit costs.',
    ),
  ),
  BriefReel(
    id: 'pod-product-retention',
    edition: BriefEdition.evening,
    category: BriefCategory.techAi,
    source: 'Podcasts',
    pubDate: "Lenny's Podcast • Product Activation",
    relatedModelId: 'mm-pareto-80-20',
    title: 'Why Great Products Win on Time-to-Value, Not Feature Count',
    hook: "Distilled from Lenny's Podcast: users decide in the first 90 seconds if a tool fits their day.",
    takeaways: [
      'Onboarding should deliver one real win before asking for complex setup.',
      'Retention curves flatten only when a product solves a recurring weekly pain.',
      'Talking to 5 churned users beats 50 internal roadmap debates.',
    ],
    whyItMatters:
        'Cutting friction to the first "aha" moment beats shipping ten new settings.',
    sourceUrl: 'https://www.lennyspodcast.com/',
    imageUrl:
        'https://images.unsplash.com/photo-1590602847861-f357a9332bbc?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What matters most in a new user’s first 90 seconds?',
      options: [
        'Reaching one real, tangible win with minimal setup',
        'Configuring every advanced preference',
        'Reading a 10-page product tour',
      ],
      correctIndex: 0,
      explanation:
          'Fast time-to-value drives activation and long-term habit formation.',
    ),
  ),

  // EVERGREEN MENTAL MODELS (folded from BiteWise)
  BriefReel(
    id: 'mm-feynman-technique',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'The Feynman Technique',
    hook: 'Expose hidden gaps in your understanding by explaining a concept simply.',
    takeaways: [
      'Explain the idea in plain language as if teaching a 12-year-old.',
      'Notice where you hesitate or rely on jargon—those are your real gaps.',
      'Return to the source only for those gaps, then simplify again.',
    ],
    whyItMatters:
        'Re-reading notes feels productive, but plain-language teaching proves whether you truly grasp the mechanism.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Learning_by_teaching',
    imageUrl:
        'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'What is the primary purpose of avoiding jargon in the Feynman Technique?',
      options: [
        'To make your notes shorter',
        'To reveal hidden gaps in your understanding',
        'To memorize definitions faster',
      ],
      correctIndex: 1,
      explanation:
          'Plain language forces you to understand the underlying mechanism rather than hiding behind technical terms.',
    ),
  ),
  BriefReel(
    id: 'mm-rule-of-72',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'The Rule of 72',
    hook: 'Estimate compound growth in your head in two seconds.',
    takeaways: [
      'Divide 72 by your annual return rate (%) to find years to double.',
      'At 8% annual return, 72 / 8 = 9 years; at 12%, just 6 years.',
      'In reverse, 6% inflation halves purchasing power every 12 years.',
    ],
    whyItMatters:
        'A fast mental shortcut helps you sanity-check returns, debt costs, and inflation without a spreadsheet.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Rule_of_72',
    imageUrl:
        'https://images.unsplash.com/photo-1554224155-6726b3ff858f?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'Using the Rule of 72, about how long does it take an investment at 9% to double?',
      options: ['6 years', '8 years', '10 years'],
      correctIndex: 1,
      explanation: '72 divided by 9 equals 8 years.',
    ),
  ),
  BriefReel(
    id: 'mm-attention-residue',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Attention Residue',
    hook: 'Why quick context switches silently drain your focus for minutes afterward.',
    takeaways: [
      'Even a 30-second email check leaves cognitive drag when you return.',
      'Batch shallow tasks into fixed windows instead of checking mid-work.',
      'Write a 1-line "next step" note before pausing an unfinished task.',
    ],
    whyItMatters:
        'Capturing your next action gives your brain closure so it stops ruminating on the paused task.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Attention_management',
    imageUrl:
        'https://images.unsplash.com/photo-1499750310107-5fef28a66643?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'How can you reduce attention residue when pausing an unfinished task?',
      options: [
        'Check notifications to clear your mind',
        'Write down the exact next step before switching',
        'Switch to an easier task immediately',
      ],
      correctIndex: 1,
      explanation:
          'Capturing the next action gives your brain closure so it stops ruminating on the paused task.',
    ),
  ),
  BriefReel(
    id: 'mm-echo-clarify',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'The Echo & Clarify Loop',
    hook: 'Turn tense conversations into collaborative problem solving.',
    takeaways: [
      'Summarize the other person’s core point before sharing your view.',
      'Ask: "Did I capture that right, or did I miss something?"',
      'Once someone feels genuinely heard, defensiveness drops fast.',
    ],
    whyItMatters:
        'Validating understanding prevents talking past each other and cuts resolution time in half.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Active_listening',
    imageUrl:
        'https://images.unsplash.com/photo-1515187029135-18ee286d815b?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question:
          'What should you do right before presenting your counter-argument?',
      options: [
        'Summarize the other person’s point and check accuracy',
        'Ask them to speak more concisely',
        'List three supporting facts immediately',
      ],
      correctIndex: 0,
      explanation:
          'Validating that you understood their point lowers defensiveness and prevents talking past each other.',
    ),
  ),
  BriefReel(
    id: 'mm-second-order',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Second-Order Thinking',
    hook: 'Ask "and then what?" to avoid obvious traps and spot hidden upside.',
    takeaways: [
      'First-order thinking looks only at immediate results; second-order traces downstream ripples.',
      'Policies or features that feel good today often create opposite incentives next quarter.',
      'Map 2–3 steps ahead before committing capital, time, or product direction.',
    ],
    whyItMatters:
        'Average operators react to first-order effects; great builders and investors win on the second and third.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Unintended_consequences',
    imageUrl:
        'https://images.unsplash.com/photo-1509228468518-180dd4864904?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What defines second-order thinking in decision-making?',
      options: [
        'Choosing the fastest short-term win',
        'Tracing downstream consequences beyond the immediate result',
        'Copying what competitors shipped yesterday',
      ],
      correctIndex: 1,
      explanation:
          'Second-order thinkers ask "and then what?" to anticipate ripple effects over time.',
    ),
  ),
  BriefReel(
    id: 'mm-inversion',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Inversion (Avoid Stupidity)',
    hook: 'Instead of asking how to succeed, ask how this project could definitely fail.',
    takeaways: [
      'Flip the goal: list every reliable way to lose customers, cash, or trust.',
      'Removing fatal failure modes is often easier than chasing genius.',
      'Use pre-mortems before big launches to catch blind spots early.',
    ],
    whyItMatters:
        'Avoiding catastrophic mistakes compounds faster than swinging for rare home runs.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Inversion_(logic)',
    imageUrl:
        'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How do you apply Inversion before launching a new product?',
      options: [
        'List all the ways it could fail and eliminate them first',
        'Double the marketing budget on day one',
        'Ignore edge cases until after launch',
      ],
      correctIndex: 0,
      explanation:
          'Inversion surfaces failure modes upfront so you can design them out before launch.',
    ),
  ),
  BriefReel(
    id: 'mm-circle-competence',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Circle of Competence',
    hook: 'Know where your edge is real—and where you are guessing.',
    takeaways: [
      'The size of your circle matters less than knowing its exact boundary.',
      'Inside your circle, you spot subtle quality; outside it, you rely on hype.',
      'Expand your circle deliberately through study, not overconfidence.',
    ],
    whyItMatters:
        'Staying inside your edge—or sizing bets tiny outside it—protects both capital and credibility.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Circle_of_competence',
    imageUrl:
        'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the most important part of a Circle of Competence?',
      options: [
        'Making it as wide as possible immediately',
        'Knowing its exact boundaries so you know when you lack an edge',
        'Never learning new fields',
      ],
      correctIndex: 1,
      explanation:
          'Knowing where your true expertise ends prevents costly mistakes in unfamiliar territory.',
    ),
  ),
  BriefReel(
    id: 'mm-pareto-80-20',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'The 80/20 Pareto Principle',
    hook: 'Roughly 80% of outcomes come from 20% of inputs—find the vital few.',
    takeaways: [
      'Most features, tasks, and channels contribute marginal noise.',
      'Identify the top 20% of drivers producing 80% of revenue, learning, or retention.',
      'Cut or automate the bottom 80% to free deep focus for what moves the needle.',
    ],
    whyItMatters:
        'Leverage comes from concentrating effort on the few inputs with asymmetric payoff.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Pareto_principle',
    imageUrl:
        'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How should an operator use the 80/20 principle?',
      options: [
        'Give every task equal daily hours',
        'Double down on the vital 20% of inputs driving 80% of results',
        'Work 80 hours and rest 20 hours',
      ],
      correctIndex: 1,
      explanation:
          'Focusing on the highest-leverage 20% multiplies output without burning out.',
    ),
  ),
  BriefReel(
    id: 'mm-ooda-loop',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'The OODA Loop',
    hook: 'Observe, Orient, Decide, Act—why iteration speed beats static plans.',
    takeaways: [
      'Coined by strategist John Boyd: faster feedback loops outmaneuver larger rivals.',
      'Orient is the decisive step—updating your mental model with fresh reality.',
      'Ship small experiments to tighten your loop from months to days.',
    ],
    whyItMatters:
        'In fast-moving markets, the team that learns and adapts fastest wins.',
    sourceUrl: 'https://en.wikipedia.org/wiki/OODA_loop',
    imageUrl:
        'https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'In the OODA Loop, what gives a smaller team an edge over a giant?',
      options: [
        'A tighter, faster cycle of observing reality and adapting',
        'Writing a 5-year static plan',
        'Avoiding customer feedback',
      ],
      correctIndex: 0,
      explanation:
          'Rapidly updating your mental model and acting on real feedback beats slow, rigid execution.',
    ),
  ),
  BriefReel(
    id: 'mm-switching-costs',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Switching Costs & Moats',
    hook: 'Products embedded into daily workflows rarely lose on price alone.',
    takeaways: [
      'Data history, team habits, and integrations make leaving painful.',
      'High switching costs protect net retention during budget tightening.',
      'Build workflow depth, not just isolated utility.',
    ],
    whyItMatters:
        'When evaluating a product or stock, ask how hard it is for customers to rip it out.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Switching_barriers',
    imageUrl:
        'https://images.unsplash.com/photo-1553877522-43269d4ea984?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What creates durable switching costs in software?',
      options: [
        'Deep workflow habits and data integrations',
        'Flashy onboarding animations',
        'Month-to-month discounting',
      ],
      correctIndex: 0,
      explanation:
          'Embedded workflows and historical data make switching far costlier than renewing.',
    ),
  ),
  BriefReel(
    id: 'mm-margin-of-safety',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Margin of Safety',
    hook: 'Build buffers for the surprises your spreadsheet did not predict.',
    takeaways: [
      'If a bridge holds 10 tons, design it for 30; if cash runway needs 6 months, hold 12.',
      'Forecasts are fragile—buffers absorb timing delays and market shocks.',
      'Applies equally to investing valuation, server capacity, and personal finance.',
    ],
    whyItMatters:
        'Survival during downturns is the prerequisite for compounding in upturns.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Margin_of_safety_(financial)',
    imageUrl:
        'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why do resilient operators and investors insist on a Margin of Safety?',
      options: [
        'To absorb unexpected delays and estimation errors without breaking',
        'To maximize short-term leverage',
        'To avoid tracking metrics',
      ],
      correctIndex: 0,
      explanation:
          'Buffers ensure that when assumptions miss, you stay in the game.',
    ),
  ),
  BriefReel(
    id: 'mm-context-prompts',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Context-First AI Prompts',
    hook: 'Get sharper AI outputs by framing Goal, Constraints, and Format upfront.',
    takeaways: [
      'Vague prompts produce generic averages; explicit constraints remove ambiguity.',
      'State audience, length, tone, and exact output format (bullets, table, JSON).',
      'One concrete example beats three paragraphs of abstract instructions.',
    ],
    whyItMatters:
        'Clear framing turns AI from a novelty toy into a reliable daily thinking partner.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Prompt_engineering',
    imageUrl:
        'https://images.unsplash.com/photo-1620712943543-bcc4688e7485?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What most reliably improves an AI output’s style and structure?',
      options: [
        'Providing explicit constraints and one concrete example',
        'Repeating the prompt twice',
        'Making the prompt as short as possible',
      ],
      correctIndex: 0,
      explanation:
          'Clear constraints plus a concrete example anchor the model to your exact standard.',
    ),
  ),
];
