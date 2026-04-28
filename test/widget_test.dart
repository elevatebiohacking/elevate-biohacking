// This is a basic Flutter widget test for ELEVATE Biohacking

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';   // Change this if your project name is different

void main() {
  testWidgets('ELEVATE Biohacking app launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ElevateBiohackingApp());

    // Verify the app title appears
    expect(find.text('ELEVATE Biohacking'), findsOneWidget);

    // Verify Tools tab is accessible (default starting tab)
    expect(find.text('Biohacking Tools'), findsOneWidget);

    // Verify bottom navigation has all tabs
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Forums'), findsOneWidget);
    expect(find.text('Chat'), findsOneWidget);
    expect(find.text('Tools'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}