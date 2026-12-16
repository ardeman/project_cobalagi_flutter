import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/src/voice_files.dart';

void main() {
  test('Acehnese speech marks vowels and the screen text does not', () {
    final table =
        jsonDecode(File(aceVowelFile).readAsStringSync())
            as Map<String, Object?>;
    final words = (table['words']! as Map).cast<String, String>();
    for (final MapEntry(:key, :value) in words.entries) {
      expect(key, key.toLowerCase(), reason: key);
      expect(value, isNot(key), reason: '$key needs a vowel mark');
    }

    expect(
      markAceVowels('Hai, lon Koba! Jak tameu\'en pemanasan dilee!'),
      "Hai, lôn Koba! Jak tameu'èn pemanasan dilèe!",
    );
    expect(
      markAceVowels('Pake blok ulang keu trok u bandera!'),
      'Pake blok ulang /kɯ/ /troʔ/ u bandera!',
    );
    expect(
      markAceVowels('Jak tamita harta karun bak planet nyang ilee.'),
      '/ɟaʔ/ /tamiˈta/ /harˈta/ /kaˈrun/ /baʔ/ /plaˈnɛt/ /ɲaŋ/ ilèe.',
    );
    expect(markAceVowels('Hebat!'), 'Hebat!');
    expect(markAceVowels('Buet nyang get!'), 'Buët nyang göt!');
    expect(markAceVowels('Get that!'), 'Göt that!');
    expect(markAceVowels('Boh blok keunoe'), 'Bôh blok keunoe');
    expect(markAceVowels('Padum boh?'), 'Padum boh?');

    final arb =
        jsonDecode(File('lib/app/l10n/app_ace.arb').readAsStringSync())
            as Map<String, Object?>;
    for (final MapEntry(:key, :value) in arb.entries) {
      if (value is! String) continue;
      expect(aceAsShown(markAceVowels(value)), value, reason: key);
    }
  });
}
