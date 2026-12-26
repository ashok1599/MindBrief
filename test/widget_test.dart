import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:bitewise/main.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
      'Briefs supports intuition check, Share sheet, Models tab, and Progress',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const BiteWiseApp(loadNetworkImages: false, showSplash: false),
    );

    // Switch to Morning edition and verify prominent India brief.
    await tester.tap(find.text('Morning'));
    await tester.pumpAndSettle();

    expect(
      find.text('India’s Digital Public Infrastructure Is Scaling Across 10+ Nations'),
      findsOneWidget,
    );

    // Answer the Slide 1 Intuition Check (+10 XP).
    await tester.tap(find.text('10+ countries'));
    await tester.pumpAndSettle();
    expect(find.text('10+ countries ✓'), findsOneWidget);

    // Verify dedicated Podcasts chip filters to Podcast briefs.
    await tester.tap(find.text('🎙️ Podcasts'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Podcast'), findsWidgets);

    // Verify prominent Leadership chip filters directly to Leadership briefs.
    await tester.tap(find.text('Leadership'));
    await tester.pumpAndSettle();
    expect(
      find.text('Great Leaders Delegate Context, Not Just Tasks'),
      findsOneWidget,
    );
    await tester.tap(find.text('All').first);
    await tester.pumpAndSettle();

    // Open Share Insight Card sheet.
    await tester.tap(find.text('Share'));
    await tester.pumpAndSettle();
    expect(find.text('SHARE INSIGHT CARD'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();

    // Switch to dedicated Models tab and master The Feynman Technique (+25 XP).
    await tester.tap(find.text('Models'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('The Feynman Technique'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('The Feynman Technique'), findsOneWidget);
    await tester.tap(find.text('The Feynman Technique'));
    await tester.pumpAndSettle();

    // Jump to Quiz step in the full-screen ModelReaderScreen.
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('To reveal hidden gaps in your understanding'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Mastered! +25 XP earned.'), findsOneWidget);

    await tester.ensureVisible(find.text('Done'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Mastered ✓'), findsWidgets);

    // Verify XP (10 intuition + 25 model = 35 XP), Rank, Streak Freeze, and Topic Balance.
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('Signal Spotter'), findsOneWidget);
    expect(find.text('35 XP'), findsOneWidget);

    await tester.ensureVisible(find.text('Activate'));
    await tester.tap(find.text('Activate'));
    await tester.pumpAndSettle();
    expect(find.text('Streak Protected'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Topic Balance'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    expect(find.text('Topic Balance'), findsOneWidget);
    expect(find.text('India'), findsOneWidget);
  });

  testWidgets('Saving a brief supports 1-line note and spaced review',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const BiteWiseApp(loadNetworkImages: false, showSplash: false),
    );

    // Save the current brief.
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    // Open Saved tab and add a 1-line note.
    await tester.tap(find.text('Saved').last);
    await tester.pumpAndSettle();
    expect(find.text('No saved briefs yet'), findsNothing);

    await tester.tap(find.byIcon(Icons.edit_note_rounded).first);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField),
      'Apply active recall to my weekly reading',
    );
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(
      find.text('Note: Apply active recall to my weekly reading'),
      findsOneWidget,
    );

    // Trigger spaced repetition review from Progress tab (+35 XP badge).
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Test Spaced Repetition Review (+35 XP)'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Test Spaced Repetition Review (+35 XP)'));
    await tester.pumpAndSettle();

    expect(find.text('🔄 Review Due • +35 XP'), findsOneWidget);

    // Tap headphones button to open Commute Audio Brief bar.
    await tester.tap(find.byIcon(Icons.headphones_rounded));
    await tester.pumpAndSettle();
    expect(find.textContaining('Commute Audio •'), findsOneWidget);
  });

  testWidgets('Animated splash screen transitions into MindBrief home',
      (WidgetTester tester) async {
    await tester.pumpWidget(const BiteWiseApp(loadNetworkImages: false));

    expect(find.text('MindBrief'), findsOneWidget);
    expect(
      find.text('5-Min Smart Briefs · Interactive Mental Models'),
      findsOneWidget,
    );

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Morning'), findsOneWidget);
  });
}
