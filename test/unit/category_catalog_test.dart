import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/sections/controller/category_catalog.dart';

void main() {
  setUpAll(() {
    CategoryCatalog.loadFromJson(
      jsonDecode(File('assets/data/app_categories.json').readAsStringSync())
          as Map<String, dynamic>,
      jsonDecode(File('assets/data/website_categories.json').readAsStringSync())
          as Map<String, dynamic>,
    );
  });

  group('apps', () {
    test('matches display names, process names and bundle ids', () {
      expect(CategoryCatalog.categoryForApp('Google Chrome'), 'Web Browsing');
      expect(CategoryCatalog.categoryForApp('', appId: 'chrome.exe'), 'Web Browsing');
      expect(CategoryCatalog.categoryForApp('x', appId: r'C:\Program Files\Microsoft VS Code\Code.exe'), 'Development');
      expect(CategoryCatalog.categoryForApp('Safari', appId: 'com.apple.Safari'), 'Web Browsing');
      expect(CategoryCatalog.categoryForApp('Spotify'), 'Music');
      expect(CategoryCatalog.categoryForApp('Finder'), 'System');
      expect(CategoryCatalog.categoryForApp('Microsoft Excel'), 'Productivity');
      expect(CategoryCatalog.categoryForApp('Steam'), 'Gaming');
      expect(CategoryCatalog.categoryForApp('1Password'), 'Security');
      expect(CategoryCatalog.categoryForApp('ChatGPT'), 'AI Tools');
    });

    test('tolerates version suffixes and trailing detail', () {
      expect(CategoryCatalog.categoryForApp('Visual Studio Code - project'), 'Development');
      expect(CategoryCatalog.categoryForApp('Google Chrome (x64)'), 'Web Browsing');
      expect(CategoryCatalog.categoryForApp('Blender 4.2'), 'Creative');
    });

    test('does not match generic words inside unrelated names', () {
      expect(CategoryCatalog.categoryForApp('Knowledge Base Helper'), isNull);
      expect(CategoryCatalog.categoryForApp('Totally Unknown Thing 9000'), isNull);
    });
  });

  group('websites', () {
    test('matches the most specific suffix', () {
      expect(CategoryCatalog.categoryForDomain('github.com'), 'Development');
      expect(CategoryCatalog.categoryForDomain('gist.github.com'), 'Development');
      expect(CategoryCatalog.categoryForDomain('www.youtube.com'), 'Entertainment');
      expect(CategoryCatalog.categoryForDomain('mail.google.com'), 'Communication');
      expect(CategoryCatalog.categoryForDomain('docs.google.com'), 'Productivity');
      expect(CategoryCatalog.categoryForDomain('https://www.nytimes.com/section/x'), 'News');
      expect(CategoryCatalog.categoryForDomain('amazon.co.uk'), 'Shopping');
      expect(CategoryCatalog.categoryForDomain('chatgpt.com'), 'AI Tools');
    });

    test('unknown domains are null', () {
      expect(CategoryCatalog.categoryForDomain('some-random-site-xyz.example'), isNull);
    });
  });

  test('every category in the data has a definition', () {
    final apps = jsonDecode(File('assets/data/app_categories.json').readAsStringSync())
        as Map<String, dynamic>;
    final sites = jsonDecode(File('assets/data/website_categories.json').readAsStringSync())
        as Map<String, dynamic>;
    final defined = CategoryCatalog.categories.map((c) => c.name).toSet();
    for (final c in (apps['apps'] as Map).keys) {
      expect(defined, contains(c));
    }
    for (final c in sites.keys) {
      expect(defined, contains(c));
    }
    expect(CategoryCatalog.isProductive('Gaming'), isFalse);
    expect(CategoryCatalog.isProductive('Development'), isTrue);
    expect(CategoryCatalog.isProductive('Uncategorized'), isFalse);
  });
}
