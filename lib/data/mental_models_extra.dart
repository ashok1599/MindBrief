import 'package:bitewise/models/brief_reel.dart';

/// Additional evergreen mental models (13-25) for Builders, Operators & Investors.
const List<BriefReel> extraMentalModels = [
  BriefReel(
    id: 'mm-first-principles',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'First Principles Thinking',
    hook: 'Break problems down to physical truths instead of reasoning by analogy.',
    takeaways: [
      'Analogy copies what exists; first principles rebuild from fundamental constraints.',
      'List every assumption you hold and ask: "Is this a law of nature, or just habit?"',
      'Often reveals 10x cheaper or faster paths hidden behind industry conventions.',
    ],
    whyItMatters:
        'Breakthrough products come from questioning "the way it has always been priced or built."',
    sourceUrl: 'https://en.wikipedia.org/wiki/First_principle',
    imageUrl:
        'https://images.unsplash.com/photo-1509228627152-72ae9ae6848d?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How does First Principles Thinking differ from reasoning by analogy?',
      options: [
        'It copies industry best practices directly',
        'It decomposes a problem to fundamental truths and rebuilds from there',
        'It avoids asking questions about cost',
      ],
      correctIndex: 1,
      explanation:
          'Stripping away inherited assumptions exposes simpler, cheaper solutions.',
    ),
  ),
  BriefReel(
    id: 'mm-occams-razor',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Occam's Razor",
    hook: 'Among competing explanations, the simplest one with fewest assumptions usually wins.',
    takeaways: [
      'Complex theories feel clever, but every extra assumption adds a failure point.',
      'In debugging and ops, check the simplest cause before blaming rare edge cases.',
      'Prefer simple architectures and strategies over fragile over-engineering.',
    ],
    whyItMatters:
        'Simplicity is faster to test, easier to maintain, and harder to break.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Occam%27s_razor',
    imageUrl:
        'https://images.unsplash.com/photo-1494178270175-e96de2971df9?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "What does Occam's Razor advise when comparing two explanations?",
      options: [
        'Pick the one with the most moving parts',
        'Favor the explanation requiring the fewest unproven assumptions',
        'Always assume a conspiracy',
      ],
      correctIndex: 1,
      explanation:
          'Fewer assumptions mean fewer ways for a hypothesis or system to be wrong.',
    ),
  ),
  BriefReel(
    id: 'mm-hanlons-razor',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Hanlon's Razor",
    hook: 'Never attribute to malice what is adequately explained by oversight or misaligned incentives.',
    takeaways: [
      'Most friction in teams and vendors comes from confusion, overload, or poor tools.',
      'Assuming good faith keeps negotiations calm and solvable.',
      'Fix the system or communication gap instead of escalating emotionally.',
    ],
    whyItMatters:
        'Saves enormous emotional energy and turns potential conflicts into quick fixes.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Hanlon%27s_razor',
    imageUrl:
        'https://images.unsplash.com/photo-1521791136064-7986c2920216?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "How does Hanlon's Razor improve team communication?",
      options: [
        'By assuming mistakes stem from oversight rather than bad intent',
        'By escalating every error immediately',
        'By removing all process documentation',
      ],
      correctIndex: 0,
      explanation:
          'Defaulting to curiosity instead of blame resolves operational issues faster.',
    ),
  ),
  BriefReel(
    id: 'mm-map-territory',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'The Map Is Not the Territory',
    hook: 'Dashboards, projections, and models are abstractions—not reality itself.',
    takeaways: [
      'Every metric or financial model leaves out messy real-world context.',
      'When reality contradicts your spreadsheet, trust reality and update the map.',
      'Talk to real users and inspect raw operations regularly.',
    ],
    whyItMatters:
        'Prevents blind spots caused by mistaking clean KPIs for messy customer truth.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Map%E2%80%93territory_relation',
    imageUrl:
        'https://images.unsplash.com/photo-1524661135-423995f22d0b?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the core warning of "The map is not the territory"?',
      options: [
        'Never use dashboards or models',
        'Models simplify reality and always omit details—verify against the real world',
        'Charts are always more accurate than customer feedback',
      ],
      correctIndex: 1,
      explanation:
          'A model is a useful guide, not the thing itself; real-world feedback must override stale assumptions.',
    ),
  ),
  BriefReel(
    id: 'mm-confirmation-bias',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Confirmation Bias',
    hook: 'We naturally hunt for evidence that proves our favorite thesis right.',
    takeaways: [
      'Once you pitch an idea or buy a stock, your brain filters out warning signs.',
      'Actively seek the strongest counter-argument ("steelman" the other side).',
      'Write down what evidence would change your mind *before* committing.',
    ],
    whyItMatters:
        'Disconfirming evidence is the cheapest insurance against stubborn, expensive mistakes.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Confirmation_bias',
    imageUrl:
        'https://images.unsplash.com/photo-1507842217343-583bb7270b66?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the best practical defense against Confirmation Bias?',
      options: [
        'Only read sources that agree with you',
        'Define what evidence would prove you wrong before committing',
        'Decide faster without reviewing data',
      ],
      correctIndex: 1,
      explanation:
          'Pre-committing to falsification criteria forces objective evaluation.',
    ),
  ),
  BriefReel(
    id: 'mm-sunk-cost',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'The Sunk Cost Fallacy',
    hook: 'Past time or money is gone—only future return on future effort matters.',
    takeaways: [
      'Throwing good money or months after a failing project compounds the loss.',
      'Ask: "If I were starting fresh today with zero history, would I still choose this?"',
      'Killing weak projects early frees your best people for high-upside bets.',
    ],
    whyItMatters:
        'Great capital allocators judge every project from today forward, not by yesterday’s spend.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Sunk_cost',
    imageUrl:
        'https://images.unsplash.com/photo-1518458028785-8fbcd101ebb9?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Which question cleanly cuts through the Sunk Cost Fallacy?',
      options: [
        'How much have we already spent here?',
        'If we started fresh today with zero prior spend, would we still enter this?',
        'How can we hide the past loss?',
      ],
      correctIndex: 1,
      explanation:
          'Evaluating from a clean slate removes emotional attachment to unrecoverable past costs.',
    ),
  ),
  BriefReel(
    id: 'mm-base-rates',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Base Rate Thinking',
    hook: 'Start with how often something succeeds in general before loving your specific story.',
    takeaways: [
      'Inside view: "Our team is special." Outside view: "What % of similar projects succeed?"',
      'Base rates anchor your forecast against over-optimism.',
      'Adjust from the base rate only when you have concrete, unusual advantages.',
    ],
    whyItMatters:
        'Combining outside base rates with inside execution insight prevents wildly unrealistic timelines.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Base_rate_fallacy',
    imageUrl:
        'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the "outside view" in Base Rate Thinking?',
      options: [
        'Looking at historical success rates of similar situations first',
        'Relying purely on gut enthusiasm for your specific plan',
        'Ignoring historical data completely',
      ],
      correctIndex: 0,
      explanation:
          'Historical base rates provide a grounded starting point before adjusting for specifics.',
    ),
  ),
  BriefReel(
    id: 'mm-compounding-flywheel',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Compounding & Flywheels',
    hook: 'Small daily improvements look flat at first—then go vertical if you don’t interrupt them.',
    takeaways: [
      'Applies to capital, code quality, distribution, and personal reputation.',
      'A flywheel links outputs back into inputs (better product → more users → better data).',
      'Avoid resetting the clock with constant strategy pivots.',
    ],
    whyItMatters:
        'Consistency beats intensity because compounding rewards time-in-the-system.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Compound_interest',
    imageUrl:
        'https://images.unsplash.com/photo-1559526324-4b87b5e36e44?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What turns a linear process into a compounding flywheel?',
      options: [
        'Feeding outputs back into stronger inputs for the next cycle',
        'Changing direction every two weeks',
        'Focusing only on one-off launches',
      ],
      correctIndex: 0,
      explanation:
          'When each cycle’s output lowers friction or boosts quality for the next cycle, growth compounds.',
    ),
  ),
  BriefReel(
    id: 'mm-asymmetric-barbell',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Asymmetric Bets (Barbell)',
    hook: 'Pair rock-solid safety on one side with capped-downside, huge-upside experiments on the other.',
    takeaways: [
      'Avoid the fragile middle: modest upside with hidden catastrophic risk.',
      'Keep 85–90% in safe, proven core assets or cashflow.',
      'Put 10–15% into small bets where max loss is 1x but upside is 10x–100x.',
    ],
    whyItMatters:
        'Lets you take bold shots without ever risking ruin.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Barbell_strategy',
    imageUrl:
        'https://images.unsplash.com/photo-1535320903710-d993d3d77d29?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the goal of a Barbell strategy?',
      options: [
        'Put 100% into high-risk bets',
        'Combine a super-safe core with small, capped-loss high-upside bets',
        'Avoid all experimentation forever',
      ],
      correctIndex: 1,
      explanation:
          'Protecting the downside while keeping exposure to asymmetric upside creates resilient growth.',
    ),
  ),
  BriefReel(
    id: 'mm-goodharts-law',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Goodhart's Law",
    hook: 'When a measure becomes a target, it ceases to be a good measure.',
    takeaways: [
      'Rewarding lines of code creates bloat; rewarding ticket count creates tiny tickets.',
      'People optimize whatever KPI gets them paid or promoted.',
      'Pair every growth metric with a counter-metric (e.g., speed paired with defect rate).',
    ],
    whyItMatters:
        'Designing balanced incentives keeps teams focused on real customer value instead of gaming numbers.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Goodhart%27s_law',
    imageUrl:
        'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "How do strong operators prevent Goodhart's Law from distorting metrics?",
      options: [
        'Pair primary targets with quality/health counter-metrics',
        'Pick one single metric and ignore side effects',
        'Stop measuring anything',
      ],
      correctIndex: 0,
      explanation:
          'Counter-metrics catch gaming behavior before it hurts quality or retention.',
    ),
  ),
  BriefReel(
    id: 'mm-chestertons-fence',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Chesterton's Fence",
    hook: 'Never delete a rule, check, or piece of code until you understand why it was put there.',
    takeaways: [
      'Legacy constraints often exist to prevent a painful failure you have not seen yet.',
      'Once you understand the original reason—and verify it no longer applies—remove it cleanly.',
      'Saves teams from re-learning old outages the hard way.',
    ],
    whyItMatters:
        'Respecting context before refactoring avoids breaking invisible load-bearing safeguards.',
    sourceUrl: 'https://en.wikipedia.org/wiki/G._K._Chesterton#Chesterton%27s_fence',
    imageUrl:
        'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "What should you do before removing a legacy rule under Chesterton's Fence?",
      options: [
        'Delete it immediately to move fast',
        'Understand why it was originally built and confirm that reason is obsolete',
        'Rename it without reading it',
      ],
      correctIndex: 1,
      explanation:
          'Understanding the original purpose prevents reintroducing solved failures.',
    ),
  ),
  BriefReel(
    id: 'mm-parkinsons-law',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Parkinson's Law",
    hook: 'Work expands to fill the time available for its completion.',
    takeaways: [
      'A 2-week deadline often produces the exact same output as a 6-week deadline—just slower.',
      'Tight, realistic timeboxes force prioritization and cut perfectionism.',
      'Use short sprints (48h–1w) to ship core value before polishing edges.',
    ],
    whyItMatters:
        'Artificial slack invites scope creep; crisp deadlines create clarity.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Parkinson%27s_law',
    imageUrl:
        'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "How do you use Parkinson's Law to ship faster?",
      options: [
        'Give tasks open-ended timelines',
        'Set tighter timeboxes that force focus on essentials',
        'Add more meetings to track progress',
      ],
      correctIndex: 1,
      explanation:
          'Tight timeboxes eliminate low-value busywork and surface the core deliverable.',
    ),
  ),
  BriefReel(
    id: 'mm-antifragility',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Antifragility',
    hook: 'Some systems don’t just survive shocks—they actually get stronger from stress.',
    takeaways: [
      'Fragile breaks under stress; robust resists stress; antifragile improves from it.',
      'Post-mortems, chaos testing, and small losses build antifragile teams.',
      'Over-optimizing for zero variance creates hidden fragility.',
    ],
    whyItMatters:
        'Design workflows and portfolios that turn volatility and feedback into fuel.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Antifragility',
    imageUrl:
        'https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What makes a system "antifragile" rather than merely "robust"?',
      options: [
        'It never changes under any condition',
        'It adapts and grows stronger after small shocks and stressors',
        'It breaks immediately under pressure',
      ],
      correctIndex: 1,
      explanation:
          'Antifragile systems use feedback from stressors to upgrade their resilience.',
    ),
  ),
];
