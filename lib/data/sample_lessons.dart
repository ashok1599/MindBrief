import 'package:bitewise/models/lesson.dart';

/// Curated starter micro-lessons for BiteWise.
const List<MicroLesson> sampleLessons = [
  MicroLesson(
    id: 'feynman-technique',
    title: 'The Feynman Technique',
    subtitle: 'Expose gaps in your understanding by teaching simply.',
    category: LessonCategory.productivity,
    readMinutes: 2,
    xpReward: 25,
    cards: [
      'Most people confuse familiarity with understanding. Re-reading notes feels productive, yet fails under pressure.',
      'Step 1: Pick a concept and explain it in plain language as if teaching a 12-year-old. Avoid jargon completely.',
      'Step 2: Notice where you hesitate or rely on buzzwords. Those exact spots are your real knowledge gaps.',
      'Step 3: Return to the source material only for those gaps, then simplify your explanation again until it flows.',
    ],
    quiz: LessonQuiz(
      question: 'What is the primary purpose of avoiding jargon in the Feynman Technique?',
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
  MicroLesson(
    id: 'attention-residue',
    title: 'Attention Residue',
    subtitle: 'Why quick context switches silently drain your focus.',
    category: LessonCategory.psychology,
    readMinutes: 3,
    xpReward: 30,
    cards: [
      'When you switch from Task A to Task B, part of your attention stays stuck thinking about Task A.',
      'Research by Sophie Leroy shows even a 30-second email check leaves measurable cognitive drag for minutes afterward.',
      'Batch shallow tasks (messages, approvals) into two fixed windows instead of checking them between deep work.',
      'Before switching tasks, write a one-line "next step" note so your brain feels safe letting Task A go.',
    ],
    quiz: LessonQuiz(
      question: 'How can you reduce attention residue when pausing an unfinished task?',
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
  MicroLesson(
    id: 'rule-of-72',
    title: 'The Rule of 72',
    subtitle: 'Estimate compound growth in your head in two seconds.',
    category: LessonCategory.finance,
    readMinutes: 2,
    xpReward: 20,
    cards: [
      'Compound growth is hard to intuit, but the Rule of 72 gives a remarkably accurate mental shortcut.',
      'Divide 72 by your annual return rate (%) to find roughly how many years it takes for money to double.',
      'Example: At 8% annual return, 72 / 8 = 9 years to double. At 12%, it takes just 6 years.',
      'It works in reverse too: 6% inflation cuts purchasing power roughly in half every 12 years.',
    ],
    quiz: LessonQuiz(
      question: 'Using the Rule of 72, about how long does it take an investment at 9% to double?',
      options: [
        '6 years',
        '8 years',
        '10 years',
      ],
      correctIndex: 1,
      explanation: '72 divided by 9 equals 8 years.',
    ),
  ),
  MicroLesson(
    id: 'active-listening-loop',
    title: 'The Echo & Clarify Loop',
    subtitle: 'Turn tense conversations into collaborative problem solving.',
    category: LessonCategory.communication,
    readMinutes: 2,
    xpReward: 25,
    cards: [
      'In fast discussions, people often prepare their reply while the other person is still speaking.',
      'Instead, summarize their core point in your own words before sharing your view: "So the main concern is..."',
      'Follow with a calibration question: "Did I capture that right, or did I miss something?"',
      'Once someone feels genuinely heard, defensiveness drops and solutions happen twice as fast.',
    ],
    quiz: LessonQuiz(
      question: 'What should you do right before presenting your counter-argument?',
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
  MicroLesson(
    id: 'structured-prompts',
    title: 'Context-First AI Prompts',
    subtitle: 'Get sharper outputs by framing role, constraints, and format.',
    category: LessonCategory.tech,
    readMinutes: 3,
    xpReward: 30,
    cards: [
      'Vague prompts produce generic averages. AI models perform best when ambiguity is removed upfront.',
      'Use a 3-part frame: Goal (what you want), Constraints (length, tone, audience), and Format (table, bullets, JSON).',
      'Adding one concrete example of your desired output style beats three paragraphs of abstract instructions.',
      'Iterate by critiquing the structure first, then refining the details.',
    ],
    quiz: LessonQuiz(
      question: 'Which addition most reliably improves an AI output’s style and structure?',
      options: [
        'Repeating the request twice',
        'Providing one concrete example of the desired format',
        'Making the prompt as short as possible',
      ],
      correctIndex: 1,
      explanation:
          'A concrete example anchors tone, structure, and level of detail far better than abstract adjectives.',
    ),
  ),
];
