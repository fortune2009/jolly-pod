// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:jolly_podcast/main.dart';


void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('audio function test', (WidgetTester tester) async {
testAudioUrl();
  });
}

      void testAudioUrl() async {
    final url = 'https://dts.podtrac.com/redirect.mp3/api.spreaker.com/download/episode/24751116/https_d3ctxlq1ktw2nl_cloudfront_net_production_2020_3_2_61143093_44100_2_2cc8ba5acf5bc.mp3';

    // Test if URL is accessible
    try {
      final response = await http.head(Uri.parse(url));
      if (response.statusCode == 200) {
        print('URL is accessible');
      } else {
        print('URL returned status: ${response.statusCode}');
      }
    } catch (e) {
      print('URL test failed: $e');
    }
  }