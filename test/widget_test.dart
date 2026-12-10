
import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:taste_with_tongue/main.dart';
import 'package:taste_with_tongue/screens/home_screen.dart';
import 'package:taste_with_tongue/services/meal_api.dart';

void main() {
  testWidgets('TasteWithTongue app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const TasteWithTongueApp());

    expect(find.text('TasteWithTongue'), findsWidgets);
  });

  testWidgets('shows loading indicator while categories load',
      (WidgetTester tester) async {
    final completer = Completer<http.Response>();

    final client = MockClient((request) => completer.future);
    final api = MealApi(client: client);

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(api: api),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    completer.complete(
      http.Response(jsonEncode({'categories': []}), 200),
    );

    await tester.pump();
    await tester.pump();

    client.close();
  });

  testWidgets('displays categories after successful loading',
      (WidgetTester tester) async {
    final client = MockClient((request) async {
      return http.Response(
        jsonEncode({
          'categories': [
            {
              'idCategory': '1',
              'strCategory': 'Beef',
              'strCategoryThumb': 'https://example.com/beef.jpg',
            }
          ]
        }),
        200,
      );
    });

    final api = MealApi(client: client);

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(api: api),
      ),
    );

    await tester.pump();
    await tester.pump();

    expect(find.text('Beef'), findsOneWidget);

    client.close();
  });

  testWidgets('shows error and retries category loading',
      (WidgetTester tester) async {
    int requestCount = 0;

    final client = MockClient((request) async {
      requestCount++;

      if (requestCount == 1) {
        return http.Response('Server error', 500);
      }

      return http.Response(
        jsonEncode({
          'categories': [
            {
              'idCategory': '1',
              'strCategory': 'Beef',
              'strCategoryThumb': 'https://example.com/beef.jpg',
            }
          ]
        }),
        200,
      );
    });

    final api = MealApi(client: client);

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(api: api),
      ),
    );

    await tester.pump();
    await tester.pump();

    expect(find.text('Could not load categories.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    await tester.pump();
    await tester.pump();

    expect(find.text('Beef'), findsOneWidget);
    expect(requestCount, 2);

    client.close();
  });
}
