import 'package:cobalagi/app/theme/app_theme.dart';
import 'package:cobalagi/core/widgets/name_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<Map<String, String?>> fonts(WidgetTester tester, String text) async {
    await tester.pumpWidget(MaterialApp(home: NameText(text)));
    expect(find.text(text), findsOneWidget);
    final span = tester.widget<Text>(find.byType(Text)).textSpan! as TextSpan;
    return {
      for (final part in span.children!.cast<TextSpan>())
        part.text!: part.style?.fontFamily,
    };
  }

  testWidgets('only the names get the name font', (tester) async {
    expect(await fonts(tester, "Koba's star ship"), {
      'Koba': AppTheme.nameFont,
      "'s star ship": null,
    });
    expect(await fonts(tester, 'Dukung Coba Lagi'), {
      'Dukung ': null,
      'Coba Lagi': AppTheme.nameFont,
    });
    expect(await fonts(tester, 'Perulangan'), {'Perulangan': null});
  });
}
