import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neptune_game/app.dart';

void main() {
  testWidgets('Neptune App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: NeptuneApp()));

    expect(find.text('NEPTUNE'), findsOneWidget);
    expect(find.text('START GAME'), findsOneWidget);
  });
}
