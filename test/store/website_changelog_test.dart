import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/website_changelog.dart';

void main() {
  test('the website changelog matches the store release notes', () {
    expect(
      File(pagePath).readAsStringSync(),
      buildChangelogPage(),
      reason: 'Run: dart run tool/website_changelog.dart',
    );
  });

  test('the home page shows the newest release notes', () {
    expect(
      File(homePath).readAsStringSync(),
      buildHomePage(),
      reason: 'Run: dart run tool/website_changelog.dart',
    );
  });

  test('every build has release notes and an entry in store/releases.json', () {
    final notes = Directory('store/changelogs/en-US')
        .listSync()
        .map((f) => f.uri.pathSegments.last)
        .where((name) => name.endsWith('.txt'))
        .map((name) => int.parse(name.replaceAll('.txt', '')))
        .toSet();
    final page = buildChangelogPage();
    for (final build in notes) {
      expect(page, contains('id="build-$build"'), reason: 'build $build');
    }
  });

  test('test builds of one version share its card', () {
    final page = buildChangelogPage();
    final versions = RegExp(
      r'<h2>(?:<span class="newest"[^>]*>[^<]*</span> )?([\d.]+)</h2>',
    ).allMatches(page).map((m) => m[1]).toList();
    expect(versions.toSet(), hasLength(versions.length));
    // Version 2.6.1 had three test uploads; they share one card with
    // one section each (anchors keep the build ids, labels do not).
    expect(page, contains('id="build-21"'));
    expect(page, contains('id="build-22"'));
    expect(page, contains('id="build-23"'));
    expect(
      RegExp(
        r'<h2>(?:<span class="newest"[^>]*>[^<]*</span> )?2\.6\.1</h2>',
      ).allMatches(page),
      hasLength(1),
    );
    expect(page, isNot(contains('class="build"')));
  });

  test('every page has the same menu and footer', () {
    String part(String page, String tag) {
      final html = File('website/$page').readAsStringSync();
      final start = html.indexOf('  <$tag>');
      final end = html.indexOf('  </$tag>');
      expect(start, isNonNegative, reason: '$page has no <$tag>');
      return html.substring(start, end);
    }

    // The home page links to its own sections without leaving the page.
    String asHome(String header) => header
        .replaceAll('href="index.html#', 'href="#')
        .replaceAll(
          '<a class="brand" href="index.html" data-keep-lang',
          '<a class="brand" href="#top"',
        )
        .replaceAllMapped(
          RegExp(r'href="(#[a-z]+)" data-keep-lang'),
          (m) => 'href="${m[1]}"',
        );

    final header = part('privacy.html', 'header');
    final footer = part('privacy.html', 'footer');
    expect(part('changelog.html', 'header'), header);
    expect(part('changelog.html', 'footer'), footer);
    expect(part('index.html', 'header'), asHome(header));
    expect(part('index.html', 'footer'), footer);
    expect(part('404.html', 'header'), header);
    expect(part('404.html', 'footer'), footer);
    expect(part('support.html', 'header'), header);
    expect(part('support.html', 'footer'), footer);
    expect(part('terms.html', 'header'), header);
    expect(part('terms.html', 'footer'), footer);
    expect(part('stats.html', 'header'), header);
    expect(part('stats.html', 'footer'), footer);
  });
}
