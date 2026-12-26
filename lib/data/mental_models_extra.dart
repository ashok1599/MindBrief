import 'package:bitewise/models/brief_reel.dart';

/// Additional evergreen mental models (13-52) for Builders, Operators & Investors.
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
  BriefReel(
    id: 'mm-loss-aversion',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Loss Aversion',
    hook: 'Losing ₹10,000 hurts roughly twice as much psychologically as gaining ₹10,000 feels good.',
    takeaways: [
      'Kahneman & Tversky showed humans take irrational risks to avoid locking in a loss.',
      'In markets, loss aversion makes investors hold falling losers too long and sell winners early.',
      'Pre-commit exit rules and position sizing before entering any trade or project.',
    ],
    whyItMatters:
        'Recognizing loss aversion stops emotional panic-holding and sharpens risk discipline.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Loss_aversion',
    imageUrl:
        'https://images.unsplash.com/photo-1579621970563-ebec7560ff3e?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How does Loss Aversion distort investing decisions?',
      options: [
        'It makes investors ignore all risk',
        'People feel losses ~2x more strongly than gains, leading to holding losers too long',
        'It guarantees higher returns on index funds',
      ],
      correctIndex: 1,
      explanation:
          'Pain of realizing a loss often traps investors in declining positions.',
    ),
  ),
  BriefReel(
    id: 'mm-anchoring-bias',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Anchoring Bias',
    hook: 'The first number you hear silently pulls every estimate and negotiation that follows.',
    takeaways: [
      'A stock’s 52-week high or an initial salary quote anchors your sense of "fair value."',
      'Always value an asset or offer from fresh fundamentals before looking at past prices.',
      'In negotiations, set a well-researched first anchor early.',
    ],
    whyItMatters:
        'Prevents irrelevant historical numbers from hijacking pricing, hiring, and investing judgment.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Anchoring_effect',
    imageUrl:
        'https://images.unsplash.com/photo-1554224154-22dec7ec8818?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How do you defend against Anchoring Bias when evaluating a stock?',
      options: [
        'Compare only against its all-time high price',
        'Estimate intrinsic value from cash flows and multiples before checking past highs',
        'Wait for a round-number price target',
      ],
      correctIndex: 1,
      explanation:
          'Independent bottom-up valuation breaks the pull of arbitrary reference prices.',
    ),
  ),
  BriefReel(
    id: 'mm-dunning-kruger',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Dunning–Kruger Effect',
    hook: 'Beginners often feel most confident right before they discover how deep a field really is.',
    takeaways: [
      'A little knowledge creates "Mount Stupid" overconfidence because you cannot yet see what you miss.',
      'Intermediate learners hit the "Valley of Despair" as complexity becomes visible.',
      'Seek feedback from true domain veterans and test predictions against reality.',
    ],
    whyItMatters:
        'Keeps founders and learners humble early and resilient when complex realities show up.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Dunning%E2%80%93Kruger_effect',
    imageUrl:
        'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why do novices sometimes overestimate their skill in a new domain?',
      options: [
        'They lack the meta-skill needed to see their own blind spots',
        'Novices always outperform experts',
        'Experts deliberately hide basic rules',
      ],
      correctIndex: 0,
      explanation:
          'Competence is required not just to do well, but also to judge what good looks like.',
    ),
  ),
  BriefReel(
    id: 'mm-availability-heuristic',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Availability Heuristic',
    hook: 'Your brain confuses "easy to recall" with "statistically probable."',
    takeaways: [
      'Dramatic news crashes feel common while silent, steady risks go unnoticed.',
      'Recent outages or viral tweets distort team priorities away from high-frequency bugs.',
      'Always check actual base-rate frequency before reacting to vivid anecdotes.',
    ],
    whyItMatters:
        'Stops sensational headlines from driving your portfolio, roadmap, or anxiety.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Availability_heuristic',
    imageUrl:
        'https://images.unsplash.com/photo-1504711434969-e33886168f5c?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What mistake does the Availability Heuristic cause?',
      options: [
        'Underweighting vivid stories',
        'Judging probability by how easily dramatic examples come to mind',
        'Relying too heavily on spreadsheets',
      ],
      correctIndex: 1,
      explanation:
          'Media salience is a poor proxy for real-world statistical frequency.',
    ),
  ),
  BriefReel(
    id: 'mm-fundamental-attribution',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Fundamental Attribution Error',
    hook: 'We blame others’ character when they stumble, but blame circumstances when we do.',
    takeaways: [
      'If a teammate misses a deadline, we assume laziness; if we miss, we blame traffic or overload.',
      'Ask "What system, incentive, or constraint shaped this behavior?" before judging.',
      'Great managers fix environments rather than labeling people.',
    ],
    whyItMatters:
        'Builds empathy, sharper hiring diagnostics, and healthier cross-team trust.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Fundamental_attribution_error',
    imageUrl:
        'https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How does Fundamental Attribution Error skew team feedback?',
      options: [
        'It over-attributes others’ mistakes to personality instead of situational constraints',
        'It ignores character completely',
        'It makes everyone overly forgiving',
      ],
      correctIndex: 0,
      explanation:
          'Checking situational bottlenecks reveals fixable process issues.',
    ),
  ),
  BriefReel(
    id: 'mm-social-proof',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Social Proof',
    hook: 'In uncertainty, humans look sideways at the crowd—even when the crowd is wrong.',
    takeaways: [
      'Used wisely, reviews and adoption signals save research time.',
      'Used blindly, social proof fuels IPO manias, hype cycles, and herd mistakes.',
      'Separate genuine product utility from FOMO momentum.',
    ],
    whyItMatters:
        'Helps you harness social proof in growth while staying independent in investing.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Social_proof',
    imageUrl:
        'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'When is Social Proof most dangerous for decision-makers?',
      options: [
        'When independent analysis is replaced by copying a hyped crowd',
        'When checking verified customer retention metrics',
        'When asking two domain experts for feedback',
      ],
      correctIndex: 0,
      explanation:
          'Crowds amplify sentiment; verify fundamentals independently.',
    ),
  ),
  BriefReel(
    id: 'mm-galls-law',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Gall's Law",
    hook: 'A complex system that works invariably evolved from a simple system that worked.',
    takeaways: [
      'Complex systems designed from scratch in one giant leap almost always fail.',
      'Start with a small, working end-to-end loop—then iterate complexity only where needed.',
      'Applies equally to microservices, startups, and personal habits.',
    ],
    whyItMatters:
        'Saves months of over-engineering by forcing a working v1 before scaling architecture.',
    sourceUrl: 'https://en.wikipedia.org/wiki/John_Gall_(author)#Gall\'s_law',
    imageUrl:
        'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "What does Gall's Law advise when building a large platform?",
      options: [
        'Design every future subsystem upfront before launching',
        'Ship a simple working core first and evolve complexity step by step',
        'Skip testing until version 3.0',
      ],
      correctIndex: 1,
      explanation:
          'Working simple systems provide real feedback for safe evolution.',
    ),
  ),
  BriefReel(
    id: 'mm-brooks-law',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Brooks's Law",
    hook: 'Adding engineers to a late software project usually makes it even later.',
    takeaways: [
      'New teammates need ramp-up time from your best builders, slowing output first.',
      'Communication channels grow quadratically: n(n−1)/2 paths as headcount rises.',
      'When behind schedule, cut scope or clarify ownership before adding headcount.',
    ],
    whyItMatters:
        'Prevents panic hiring from turning a 2-week slip into a 2-month coordination jam.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Brooks%27s_law',
    imageUrl:
        'https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "Why does adding people to a late project often delay it further?",
      options: [
        'Onboarding overhead and rising communication paths slow existing builders',
        'Computers run slower with more users',
        'Codebases cannot be branched',
      ],
      correctIndex: 0,
      explanation:
          'Ramp-up and coordination tax outweigh raw headcount in the short term.',
    ),
  ),
  BriefReel(
    id: 'mm-bottleneck-toc',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Theory of Constraints',
    hook: 'Any improvement made anywhere other than the system’s bottleneck is an illusion.',
    takeaways: [
      'Every pipeline—factory, sales funnel, or app—has one primary throughput constraint.',
      'Speeding up non-bottleneck steps just piles up inventory in front of the real choke point.',
      'Identify the #1 constraint, elevate it, and repeat when the bottleneck shifts.',
    ],
    whyItMatters:
        'Focuses engineering and ops effort on the single lever that actually increases output.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Theory_of_constraints',
    imageUrl:
        'https://images.unsplash.com/photo-1581091226825-a6a2a5aee158?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'According to Theory of Constraints, where should optimization focus?',
      options: [
        'Equally across every team regardless of throughput',
        'Directly on the single bottleneck limiting total system flow',
        'On the fastest step to make it even faster',
      ],
      correctIndex: 1,
      explanation:
          'Total throughput can only rise when the limiting constraint is widened.',
    ),
  ),
  BriefReel(
    id: 'mm-moats-porter',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Porter's Five Forces & Moats",
    hook: 'High profits attract fierce competition unless structural barriers protect your economics.',
    takeaways: [
      'Evaluate rivalry, new entrants, substitutes, buyer power, and supplier power.',
      'Durable moats come from scale economies, network effects, switching costs, or brand.',
      'Great management in a brutal industry rarely beats average management in a strong moat.',
    ],
    whyItMatters:
        'Essential lens for picking compounding businesses and defensible startup markets.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Porter%27s_five_forces_analysis',
    imageUrl:
        'https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "Why do Porter's Five Forces matter for long-term investors?",
      options: [
        'They reveal whether industry structure lets a company keep high returns on capital',
        'They predict tomorrow’s intraday stock price',
        'They measure only marketing spend',
      ],
      correctIndex: 0,
      explanation:
          'Competitive structure determines whether profits compound or get competed away.',
    ),
  ),
  BriefReel(
    id: 'mm-prisoners-dilemma',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Prisoner's Dilemma",
    hook: 'When rivals cannot trust each other, both defect into a price war that hurts everyone.',
    takeaways: [
      'One-shot games reward defection; repeated games reward cooperation and reputation.',
      'Price wars in telecom or ride-hailing are classic multi-player Prisoner’s Dilemmas.',
      'Build transparent rules and repeat-game trust to escape race-to-the-bottom traps.',
    ],
    whyItMatters:
        'Explains competitor pricing, geopolitics, and how to design win-win partnerships.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Prisoner%27s_dilemma',
    imageUrl:
        'https://images.unsplash.com/photo-1526374965328-7f61d4dc18c5?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: "What changes the outcome of a Prisoner's Dilemma toward cooperation?",
      options: [
        'Playing anonymously once',
        'Repeated interactions with memory, reputation, and accountability',
        'Hiding all terms of the agreement',
      ],
      correctIndex: 1,
      explanation:
          'Iterated games make long-term trust more profitable than one-time defection.',
    ),
  ),
  BriefReel(
    id: 'mm-tragedy-commons',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Tragedy of the Commons',
    hook: 'Shared resources deplete when individuals keep 100% of the benefit and share the cost.',
    takeaways: [
      'From groundwater and fisheries to shared Slack channels and cloud budgets—unpriced commons get spammed.',
      'Solve it with clear quotas, ownership, or usage pricing.',
      'In engineering, shared test environments break unless teams own their hygiene.',
    ],
    whyItMatters:
        'Helps leaders design sustainable incentives for shared budgets, teams, and public goods.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Tragedy_of_the_commons',
    imageUrl:
        'https://images.unsplash.com/photo-1473341304170-971dccb5ac1e?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why do unpriced shared resources tend to get overused?',
      options: [
        'Each user captures full personal gain while spreading the cost across everyone',
        'Shared resources have infinite capacity',
        'Users prefer paying higher fees',
      ],
      correctIndex: 0,
      explanation:
          'Aligning usage with clear quotas or ownership prevents depletion.',
    ),
  ),
  BriefReel(
    id: 'mm-black-swan',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Black Swan Events',
    hook: 'Rare, unpredicted outliers carry massive impact—and look obvious only in hindsight.',
    takeaways: [
      'Bell-curve averages fail when a single tail event wipes out 10 years of steady gains.',
      'Don’t try to predict every Black Swan; build robustness so you survive them.',
      'Keep liquidity, low leverage, and diverse backups.',
    ],
    whyItMatters:
        'Protects portfolios and businesses from "100-year storms" that happen every decade.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Black_swan_theory',
    imageUrl:
        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the smartest defense against Black Swan events?',
      options: [
        'Use maximum leverage during calm markets',
        'Stay resilient with liquidity buffers and low fragility rather than relying on forecasts',
        'Assume historical averages will never break',
      ],
      correctIndex: 1,
      explanation:
          'Resilience beats prediction when extreme tail events strike.',
    ),
  ),
  BriefReel(
    id: 'mm-mean-reversion',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Regression to the Mean',
    hook: 'Extreme hot streaks and slumps naturally drift back toward the underlying average.',
    takeaways: [
      'An unusually booming quarter or a top-decile mutual fund year often includes luck.',
      'Expect extreme outliers to cool down rather than extrapolating them forever.',
      'Judge skill over multi-cycle baselines, not single-year spikes.',
    ],
    whyItMatters:
        'Stops you from buying at peak euphoria or firing a great team after one unlucky month.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Regression_toward_the_mean',
    imageUrl:
        'https://images.unsplash.com/photo-1590283603385-17ffb3a7f29f?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What does Regression to the Mean warn against?',
      options: [
        'Assuming extreme recent outperformance will continue indefinitely',
        'Tracking long-term averages',
        'Diversifying across sectors',
      ],
      correctIndex: 0,
      explanation:
          'Extreme results blend skill with luck, and the luck component fades over time.',
    ),
  ),
  BriefReel(
    id: 'mm-steelmanning',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'Steelmanning',
    hook: 'Articulate the strongest possible version of the opposing view before you critique it.',
    takeaways: [
      'Strawmanning attacks a weak caricature and teaches you nothing.',
      'If you can state a critic’s case better than they can, you earn real credibility—and spot your own blind spots.',
      'Ideal for architecture reviews, investment memos, and board debates.',
    ],
    whyItMatters:
        'Upgrades decision quality and turns tense debates into high-trust problem solving.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Straw_man#Steelmanning',
    imageUrl:
        'https://images.unsplash.com/photo-1455390582262-044cdead277a?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'What is the core habit of Steelmanning?',
      options: [
        'Mocking the weakest point in a rival’s argument',
        'Formulating the strongest, most charitable version of the opposing view before responding',
        'Avoiding all disagreement in meetings',
      ],
      correctIndex: 1,
      explanation:
          'Testing your thesis against the best counter-argument exposes real weaknesses.',
    ),
  ),
  BriefReel(
    id: 'mm-bikeshedding',
    edition: BriefEdition.evening,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: "Bikeshedding (Law of Triviality)",
    hook: 'Committees spend 45 minutes debating button colors and 2 minutes approving a ₹50 Cr budget.',
    takeaways: [
      'Everyone understands trivial details, so everyone weighs in; complex risks intimidate people into silence.',
      'Notice when a meeting stalls on low-stakes bikesheds and redirect to the core risk.',
      'Timebox cosmetic debates and assign clear single-threaded owners.',
    ],
    whyItMatters:
        'Reclaims hours of leadership attention for decisions that actually move the needle.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Law_of_triviality',
    imageUrl:
        'https://images.unsplash.com/photo-1506784983877-45594efa4cbe?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'Why do teams spend disproportionate time on trivial topics?',
      options: [
        'Trivial topics are easy for everyone to opine on compared to complex core risks',
        'Trivial topics always have higher ROI',
        'Complex decisions require no discussion',
      ],
      correctIndex: 0,
      explanation:
          'Accessibility invites opinions; leaders must guard time for high-stakes complexity.',
    ),
  ),
  BriefReel(
    id: 'mm-two-way-doors',
    edition: BriefEdition.morning,
    category: BriefCategory.mentalModels,
    source: 'BiteWise',
    pubDate: 'Evergreen',
    title: 'One-Way vs. Two-Way Doors',
    hook: 'Move fast on reversible two-way doors; save deep deliberation for irreversible one-way doors.',
    takeaways: [
      'Jeff Bezos’s decision speed rule: most product and UI experiments are easily reversible.',
      'Treating two-way doors like one-way doors creates slow bureaucracy.',
      'Reserve heavy sign-offs for irreversible bets: debt, M&A, or public trust.',
    ],
    whyItMatters:
        'Doubles execution velocity without sacrificing rigor on company-defining bets.',
    sourceUrl: 'https://en.wikipedia.org/wiki/Decision-making',
    imageUrl:
        'https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=1080&q=80',
    quiz: BriefQuiz(
      question: 'How should a team handle a reversible "two-way door" decision?',
      options: [
        'Run a 6-week committee review',
        'Decide quickly with ~70% information and iterate from real feedback',
        'Wait for 100% consensus across all departments',
      ],
      correctIndex: 1,
      explanation:
          'Reversible experiments are cheaper to test in reality than to debate endlessly.',
    ),
  ),
];
