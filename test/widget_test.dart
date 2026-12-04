import 'package:flutter_test/flutter_test.dart';
import 'package:taste_with_tongue/main.dart';

void main() {
  testWidgets('TasteWithTongue app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const TasteWithTongueApp());

    expect(find.text('TasteWithTongue'), findsWidgets);
  });
}