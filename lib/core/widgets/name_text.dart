import 'package:cobalagi/app/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// A title whose names, "Coba Lagi" and "Koba", stand out in their own font.
///
/// For titles and labels only: in a sentence the names stay in the app's
/// font, so children learning to read see one kind of letters.
class NameText extends StatelessWidget {
  const NameText(
    this.text, {
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    super.key,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  static final _names = RegExp(r'Coba Lagi|\bKoba\b');

  @override
  Widget build(BuildContext context) {
    final spans = <TextSpan>[];
    text.splitMapJoin(
      _names,
      onMatch: (match) {
        spans.add(
          TextSpan(
            text: match[0],
            style: const TextStyle(
              fontFamily: AppTheme.nameFont,
              fontWeight: FontWeight.w700,
            ),
          ),
        );
        return '';
      },
      onNonMatch: (rest) {
        if (rest.isNotEmpty) spans.add(TextSpan(text: rest));
        return '';
      },
    );
    return Text.rich(
      TextSpan(children: spans),
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
