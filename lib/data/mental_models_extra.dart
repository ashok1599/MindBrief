import 'package:bitewise/models/brief_reel.dart';

/// Additional evergreen mental models (13-35) for Builders, Operators & Investors.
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
  BriefReel(
    id: 'mm-network-effects',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Network Effects & Metcalfe's Law",
    hook: 'Every new participant makes the platform exponentially more valuable to everyone else.',
    takeaways: [
      'Value grows roughly with the square of connected nodes—like UPI, WhatsApp, or NSE liquidity.',
      'Two-sided marketplaces (merchants + buyers) create moats competitors cannot easily buy.',
      'Watch out for negative network effects: spam and congestion can reverse the flywheel.',
    ],
    whyItMatters:
        'Explains why winner-take-most tech and fintech platforms compound faster once they cross critical mass.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Network_effect',
    imageUrl:
        'https://images.unsplash.com/photo-1558494949-ef010cbdcc31?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'When does a platform gain a true network effect?',
      options: [
        'When ad spend doubles every quarter',
        'When each additional user directly increases value for existing users',
        'When server costs drop to zero',
      ],
      correctIndex: 1,
      explanation:
          'Direct or cross-side user value makes switching away progressively harder.',
    ),
  ),
  BriefReel(
    id: 'mm-bayes-theorem',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Bayesian Updating',
    hook: 'Start with a base rate, then update your confidence proportionally as new evidence arrives.',
    takeaways: [
      'Never treat one dramatic headline as 100% proof; weigh it against prior odds.',
      'Strong evidence shifts beliefs sharply; noisy anecdotes should barely move them.',
      'Great forecasters and AI models continuously revise probabilities instead of defending egos.',
    ],
    whyItMatters:
        'Turns reactive opinion-switching into calibrated, calm decision-making under uncertainty.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Bayes%27_theorem',
    imageUrl:
        'https://images.unsplash.com/photo-1509228468518-180dd4864904?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What does Bayesian Updating ask you to do when new data appears?',
      options: [
        'Ignore prior base rates completely',
        'Adjust your prior probability based on how diagnostic the new evidence is',
        'Wait until you have 100% certainty before acting',
      ],
      correctIndex: 1,
      explanation:
          'Combining prior odds with the strength of new evidence prevents overreacting to noise.',
    ),
  ),
  BriefReel(
    id: 'mm-mr-market',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Mr. Market',
    hook: 'Treat daily stock prices as quotes from an emotional partner—there to serve you, not instruct you.',
    takeaways: [
      'Some days Mr. Market is euphoric and prices assets sky-high; other days he panics and offers bargains.',
      'You are never forced to trade on his mood swings—you can simply ignore him.',
      'Separate business fundamentals (earnings, cash flow, moat) from daily ticker noise.',
    ],
    whyItMatters:
        'Keeps long-term investors calm during Nifty/Sensex corrections and FOMO rallies alike.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Mr._Market',
    imageUrl:
        'https://images.unsplash.com/photo-1611974789855-9c2a0a7236a3?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "How should an investor use Benjamin Graham's Mr. Market allegory?",
      options: [
        'Buy whenever Mr. Market is most excited',
        'Use his panic as a buying opportunity and ignore his daily mood otherwise',
        'Check stock prices every 15 minutes for guidance',
      ],
      correctIndex: 1,
      explanation:
          'Price quotes are optional offers, not verdicts on the true value of a business.',
    ),
  ),
  BriefReel(
    id: 'mm-lollapalooza',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Lollapalooza Effect',
    hook: 'When 3 or 4 independent forces align in the same direction, the outcome is explosive, not additive.',
    takeaways: [
      'Charlie Munger coined this for moments where incentives, social proof, and economics stack together.',
      'In India: cheap Jio data + Aadhaar eKYC + UPI created a digital payments Lollapalooza.',
      'In reverse, stacked biases (FOMO + leverage + groupthink) cause market bubbles.',
    ],
    whyItMatters:
        'Helps you spot rare inflection points where multiple tailwinds reinforce one another.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Charlie_Munger',
    imageUrl:
        'https://images.unsplash.com/photo-1518186285589-2f7649de83e0?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What defines a Lollapalooza Effect?',
      options: [
        'A single factor working in isolation',
        'Multiple independent forces or biases combining to produce an outsized result',
        'Reverting slowly to the historical average',
      ],
      correctIndex: 1,
      explanation:
          'Confluence multiplies impact far beyond the sum of individual drivers.',
    ),
  ),
  BriefReel(
    id: 'mm-opportunity-cost',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Opportunity Cost',
    hook: 'The real cost of any choice is the best alternative you gave up to take it.',
    takeaways: [
      'Saying "yes" to a mediocre project or low-yield asset silently says "no" to a great one.',
      'Judge every investment or meeting against your next-best available option, not zero.',
      'Time is non-renewable—high-leverage builders protect their calendar ruthlessly.',
    ],
    whyItMatters:
        'Sharpens capital allocation, career bets, and daily focus by making hidden trade-offs visible.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Opportunity_cost',
    imageUrl:
        'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How do you measure the true opportunity cost of a decision?',
      options: [
        'Only by the cash spent out of pocket',
        'By the value of the highest-return alternative foregone',
        'By how many hours the meeting lasted',
      ],
      correctIndex: 1,
      explanation:
          'Every resource—money, attention, engineering hours—could have been deployed elsewhere.',
    ),
  ),
  BriefReel(
    id: 'mm-regret-minimization',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Regret Minimization Framework',
    hook: 'Project yourself to age 80 and ask which choice you would regret not trying.',
    takeaways: [
      'Short-term embarrassment or fear fades quickly; unattempted bold bets linger.',
      'Jeff Bezos used this mental lens to leave Wall Street and start Amazon in 1994.',
      'Best for irreversible, career-defining crossroads where spreadsheets feel inconclusive.',
    ],
    whyItMatters:
        'Zooms out past short-term anxiety so you make courageous, high-conviction life and founder decisions.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Jeff_Bezos',
    imageUrl:
        'https://images.unsplash.com/photo-1507679799987-c73779587ccf?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'When is the Regret Minimization Framework most useful?',
      options: [
        'For routine daily grocery shopping',
        'For major, high-stakes life or career decisions clouded by short-term fear',
        'For optimizing SQL database indexes',
      ],
      correctIndex: 1,
      explanation:
          'Zooming out to age 80 strips away temporary social or financial anxiety.',
    ),
  ),
  BriefReel(
    id: 'mm-eisenhower-matrix',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Eisenhower Matrix',
    hook: 'What is important is seldom urgent, and what is urgent is seldom important.',
    takeaways: [
      'Do Urgent+Important now; Schedule Important+Not Urgent (strategy, health, learning).',
      'Delegate Urgent+Not Important interruptions; Eliminate Not Urgent+Not Important noise.',
      'High performers win in Quadrant 2—before important work turns into a fire.',
    ],
    whyItMatters:
        'Stops reactive inbox/Slack firefighting from crowding out deep strategic work.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Time_management#The_Eisenhower_Method',
    imageUrl:
        'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Which Eisenhower quadrant drives the biggest long-term compounding?',
      options: [
        'Urgent and Not Important',
        'Important but Not Urgent (Quadrant 2)',
        'Neither Urgent nor Important',
      ],
      correctIndex: 1,
      explanation:
          'Strategy, relationships, skill-building, and prevention live in Quadrant 2.',
    ),
  ),
  BriefReel(
    id: 'mm-conways-law',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Conway's Law",
    hook: 'Organizations inevitably ship products and software that mirror their own communication structure.',
    takeaways: [
      'Four siloed teams building a compiler will produce a 4-pass compiler.',
      'If your customer journey feels fragmented, check how internal departments are split.',
      'Use the "Inverse Conway Maneuver": design small, autonomous teams around the product you want.',
    ],
    whyItMatters:
        'Tells leaders that fixing product architecture often requires fixing org boundaries first.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Conway%27s_law',
    imageUrl:
        'https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "What does the 'Inverse Conway Maneuver' recommend?",
      options: [
        'Add more approval layers between teams',
        'Structure teams to match the desired product or system architecture',
        'Keep engineering and product in separate timezones',
      ],
      correctIndex: 1,
      explanation:
          'Org topology shapes system interfaces—align teams with customer-facing boundaries.',
    ),
  ),
  BriefReel(
    id: 'mm-survivorship-bias',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Survivorship Bias',
    hook: 'Studying only the winners hides the graveyard of companies that did the exact same thing and failed.',
    takeaways: [
      'Dropout billionaires are celebrated; thousands of dropouts with identical habits are invisible.',
      'Always ask: "What is missing from this dataset?" before copying a playbook.',
      'Mutual fund rankings and startup advice are heavily distorted by dead funds and failed startups.',
    ],
    whyItMatters:
        'Protects you from mistaking lucky outliers for repeatable, high-probability strategies.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Survivorship_bias',
    imageUrl:
        'https://images.unsplash.com/photo-1504868584819-f8e8b4b6d7e3?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How do you counter Survivorship Bias when studying successful founders?',
      options: [
        'Copy their morning routine word-for-word',
        'Examine failed peers who used similar tactics to see what actually differentiated winners',
        'Read only top-10 bestseller biographies',
      ],
      correctIndex: 1,
      explanation:
          'Comparing winners against the full cohort (including failures) reveals true causal edges.',
    ),
  ),
  BriefReel(
    id: 'mm-skin-in-the-game',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Skin in the Game',
    hook: 'Never trust advice or risk-taking from people who keep the upside but pay no price when wrong.',
    takeaways: [
      'Promoters buying shares in the open market or founders holding equity align incentives.',
      'Asymmetric risk—commission-only advisors or bailed-out executives—breeds reckless bets.',
      'Nassim Taleb’s rule: symmetry of upside and downside keeps systems honest.',
    ],
    whyItMatters:
        'A sharp filter for evaluating fund managers, management teams, consultants, and tech vendors.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Skin_in_the_Game_(book)',
    imageUrl:
        'https://images.unsplash.com/photo-1559526324-4b87b5e36e44?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why does "Skin in the Game" improve decision quality?',
      options: [
        'It guarantees every bet will be profitable',
        'Decision-makers bear real downside if they are wrong, filtering out reckless advice',
        'It eliminates the need for financial audits',
      ],
      correctIndex: 1,
      explanation:
          'Shared downside forces rigor and honesty in forecasts and execution.',
    ),
  ),
];
