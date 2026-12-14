import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:portfolio/core/utils/app_constants.dart';
import 'package:portfolio/portfolio_app.dart';

void main() {
  Future<SharedPreferences> boot(WidgetTester tester, Size size) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(PortfolioApp(preferences: prefs));
    await tester.pumpAndSettle();
    return prefs;
  }

  Future<void> tap(WidgetTester tester, Finder target) async {
    await tester.ensureVisible(target.first);
    await tester.pumpAndSettle();
    await tester.tap(target.first);
    await tester.pumpAndSettle();
  }

  test(
    'Every project has a unique URL, a readable README and a valid cover when featured',
    () {
      expect(projects.length, greaterThanOrEqualTo(37));
      expect(projects.map((p) => p.slug).toSet().length, projects.length);
      for (final p in projects) {
        expect(p.slug, matches(RegExp('^[a-z0-9-]+\$')));
        expect(
          File('projects/${p.slug}/README.md').readAsStringSync(),
          contains(p.description),
        );
        expect(p.features.length, greaterThanOrEqualTo(3));
        if (p.cover != null) {
          expect(File(p.artwork).existsSync(), isTrue);
        }
      }
    },
  );
  for (final size in [
    const Size(320, 640),
    const Size(390, 844),
    const Size(820, 1180),
    const Size(1440, 900),
  ]) {
    testWidgets('Home and saved theme at $size', (tester) async {
      final prefs = await boot(tester, size);
      expect(find.text('My Portfolio'), findsNWidgets(2));
      expect(find.text('Ahmed\nMohamed Ali'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await tap(tester, find.byTooltip('Switch to dark mode'));
      expect(prefs.getBool('portfolio.dark'), true);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpWidget(PortfolioApp(preferences: prefs));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Switch to light mode'), findsOneWidget);
      await tap(tester, find.byTooltip('Switch to light mode'));
      expect(prefs.getBool('portfolio.dark'), false);
      await tap(tester, find.text('View work'));
      expect(find.text('Selected work').hitTestable(), findsOneWidget);
      await tap(tester, find.text('All ${projects.length} projects'));
      expect(find.text('Project index'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
  testWidgets('Search, detail, return with search preserved, sort and filter', (
    tester,
  ) async {
    await boot(tester, const Size(390, 844));
    await tap(tester, find.text('All ${projects.length} projects'));
    await tester.enterText(find.byType(TextField), 'tesseract');
    await tester.pumpAndSettle();
    expect(find.text('WordPop'), findsOneWidget);
    expect(find.text('AgriHope'), findsNothing);
    await tap(tester, find.text('WordPop'));
    expect(find.text('KEY FEATURES'), findsOneWidget);
    await tap(tester, find.byTooltip('Switch to dark mode'));
    await tap(tester, find.text('All projects'));
    expect(find.text('AgriHope'), findsNothing);
    await tap(tester, find.byTooltip('Clear search'));
    await tap(tester, find.text('Name A–Z'));
    expect(find.text('Name Z–A'), findsOneWidget);
    await tap(tester, find.text('All categories'));
    await tap(tester, find.text('Accessibility').last);
    expect(find.text('Blind Assist'), findsOneWidget);
    expect(find.text('WordPop'), findsNothing);
    await tester.enterText(find.byType(TextField), 'nomatch');
    await tester.pumpAndSettle();
    await tap(tester, find.text('Reset filters'));
    expect(find.text('WordPop'), findsOneWidget);
  });
  testWidgets('Mobile menu, contact form validation and back to top', (
    tester,
  ) async {
    await boot(tester, const Size(390, 844));
    await tap(tester, find.byTooltip('Menu'));
    await tap(tester, find.text('Contact'));
    expect(find.text('Let’s talk.').hitTestable(), findsOneWidget);
    await tap(tester, find.text('Send message'));
    expect(find.text('Please fill in this field.'), findsNWidgets(3));
    await tap(tester, find.text('Back to top'));
    expect(find.text('View work').hitTestable(), findsOneWidget);
  });
}
