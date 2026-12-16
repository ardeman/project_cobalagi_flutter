// Shared helpers for the voice-over tools. Pure Dart plus ffmpeg.
import 'dart:convert';
import 'dart:io';

/// Present while assets/audio/ holds macOS test voices (tool/test_voices.dart).
final testVoicesMarker = File('assets/audio/TEST_VOICES');

File clipFile(String language, String clipId) =>
    File('assets/audio/$language/$clipId.mp3');

/// A native speaker's reading of a clip (tool/record_voice.dart), git-ignored.
File recordingFile(String language, String clipId) =>
    File('recordings/$language/$clipId.wav');

/// The ARB strings of [language], keyed by message name.
Map<String, Object?> loadStrings(String language) =>
    jsonDecode(File('lib/app/l10n/app_$language.arb').readAsStringSync())
        as Map<String, Object?>;

/// Words on screen stay unmarked. Acehnese speech to ElevenLabs gets the
/// vowel marks back from [aceVowelFile], so lôn is not read as lon.
const aceVowelFile = 'tool/speech/ace_vowels.json';

final _aceMark = RegExp(r'[àáâäèéêëìíîïòóôöùúûü]');

String _stripAceMark(String text) => text.replaceAllMapped(_aceMark, (match) {
  return switch (match[0]!) {
    'à' || 'á' || 'â' || 'ä' => 'a',
    'è' || 'é' || 'ê' || 'ë' => 'e',
    'ì' || 'í' || 'î' || 'ï' => 'i',
    'ò' || 'ó' || 'ô' || 'ö' => 'o',
    'ù' || 'ú' || 'û' || 'ü' => 'u',
    _ => match[0]!,
  };
});

class _AceVowels {
  _AceVowels(this.phrases, this.words, this.pattern);

  final List<(String, String)> phrases;
  final Map<String, String> words;
  final RegExp pattern;

  static _AceVowels load() {
    final json =
        jsonDecode(File(aceVowelFile).readAsStringSync())
            as Map<String, Object?>;
    final phrases = (json['phrases']! as Map).cast<String, String>();
    final words = (json['words']! as Map).cast<String, String>();
    final keys = words.keys.toList()
      ..sort((a, b) => b.length.compareTo(a.length));
    return _AceVowels(
      [for (final entry in phrases.entries) (entry.key, entry.value)]
        ..sort((a, b) => b.$1.length.compareTo(a.$1.length)),
      words,
      RegExp(
        '\\b(${keys.map(RegExp.escape).join('|')})\\b',
        caseSensitive: false,
      ),
    );
  }
}

_AceVowels? _aceVowels;

/// [display] as Acehnese should be spoken: vowel marks restored, the verb
/// bôh (put) distinguished from boh (a thing), and IPA where a mark still
/// comes out as the wrong sound.
String markAceVowels(String display) {
  final table = _aceVowels ??= _AceVowels.load();
  var text = display;
  for (final (from, to) in table.phrases) {
    text = text.replaceAll(from, to);
  }
  return text.replaceAllMapped(table.pattern, (match) {
    final found = match[0]!;
    final spoken = table.words[found.toLowerCase()]!;
    if (found.startsWith(RegExp('[A-Z]'))) {
      return spoken[0].toUpperCase() + spoken.substring(1);
    }
    return spoken;
  });
}

/// The screen spelling of [spoken], undoing [markAceVowels].
///
/// göt is written get on screen: ö cannot be shown, and the plain letter
/// used there is e, not o. Phrase replacements, including IPA for sounds
/// the vowel marks still mispronounce, are put back before the marks go.
String aceAsShown(String spoken) {
  final table = _aceVowels ??= _AceVowels.load();
  var text = spoken;
  final phrases = [...table.phrases]
    ..sort((a, b) => b.$2.length.compareTo(a.$2.length));
  for (final (from, to) in phrases) {
    text = text.replaceAll(to, from);
  }
  return _stripAceMark(text).replaceAllMapped(
    RegExp(r'\b[Gg]ot\b'),
    (match) => match[0] == 'Got' ? 'Get' : 'get',
  );
}

/// The MP3 voice format in `tool/elevenlabs.json` (`mp3_<sampleRate>_<kbps>`).
///
/// Clips are stored mono. One speaker has no stereo image, so a second
/// channel would spend half the bits on silence.
class VoiceFormat {
  const VoiceFormat({
    required this.name,
    required this.sampleRate,
    required this.bitrateKbps,
  });

  /// The ElevenLabs `output_format` string, such as `mp3_22050_32`.
  final String name;

  final int sampleRate;
  final int bitrateKbps;

  static final _pattern = RegExp(r'^mp3_(\d+)_(\d+)$');

  static VoiceFormat parse(String format) {
    final match = _pattern.firstMatch(format);
    if (match == null) {
      throw FormatException(
        'Unsupported output_format "$format". '
        'Voice clips use mp3_<sampleRate>_<kbps>.',
      );
    }
    return VoiceFormat(
      name: format,
      sampleRate: int.parse(match.group(1)!),
      bitrateKbps: int.parse(match.group(2)!),
    );
  }

  /// The format new clips are requested and stored in.
  static VoiceFormat load() {
    final config =
        jsonDecode(File('tool/elevenlabs.json').readAsStringSync())
            as Map<String, Object?>;
    final format = config['output_format'];
    if (format is! String) {
      throw const FormatException(
        'tool/elevenlabs.json needs a string output_format.',
      );
    }
    return parse(format);
  }
}

/// Language folders under `assets/audio/`. Sound effects and music keep
/// their own rates.
List<String> bundledVoiceLanguages() {
  const notVoice = {'sfx', 'music'};
  final languages = <String>[];
  for (final entity in Directory('assets/audio').listSync()) {
    if (entity is! Directory) continue;
    final name = entity.path.split(Platform.pathSeparator).last;
    if (!notVoice.contains(name)) languages.add(name);
  }
  languages.sort();
  return languages;
}

/// ffmpeg arguments for a mono CBR MP3, at LAME's highest quality for the
/// bitrate.
List<String> monoMp3Args({required int sampleRate, required int bitrateKbps}) =>
    [
      '-ac',
      '1',
      '-ar',
      '$sampleRate',
      '-c:a',
      'libmp3lame',
      '-compression_level',
      '0',
      '-b:a',
      '${bitrateKbps}k',
    ];

/// Trims silence at both ends and evens out loudness, writing a mono MP3,
/// so every clip sounds equally loud whatever made it.
///
/// [bitrateKbps] stays 64 for sound effects. Voice clips pass [VoiceFormat],
/// so a lower `output_format` is what gets stored.
Future<void> normalizeAudio(
  String input,
  String output, {
  int sampleRate = 22050,
  int bitrateKbps = 64,
}) => runChecked('ffmpeg', [
  '-y',
  '-loglevel',
  'error',
  '-i',
  input,
  '-af',
  'silenceremove=start_periods=1:start_threshold=-50dB,areverse,'
      'silenceremove=start_periods=1:start_threshold=-50dB,areverse,'
      'loudnorm=I=-16:TP=-1.5:LRA=11',
  ...monoMp3Args(sampleRate: sampleRate, bitrateKbps: bitrateKbps),
  output,
]);

/// Trims silence at both ends, keeping the recording's quality, so
/// speech-to-speech converts (and bills) only the spoken part.
Future<void> trimSilence(String input, String output) => runChecked('ffmpeg', [
  '-y',
  '-loglevel',
  'error',
  '-i',
  input,
  '-af',
  'silenceremove=start_periods=1:start_threshold=-50dB,areverse,'
      'silenceremove=start_periods=1:start_threshold=-50dB,areverse',
  output,
]);

Future<void> runChecked(String command, List<String> args) async {
  final result = await Process.run(command, args);
  if (result.exitCode != 0) {
    throw ProcessException(command, args, '${result.stderr}', result.exitCode);
  }
}

/// A setting from the environment, or else from the git-ignored `.env` file.
String? setting(String name) {
  final fromEnvironment = Platform.environment[name];
  if (fromEnvironment != null && fromEnvironment.isNotEmpty) {
    return fromEnvironment;
  }
  final file = File('.env');
  if (!file.existsSync()) return null;
  for (final line in file.readAsLinesSync()) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) continue;
    final eq = trimmed.indexOf('=');
    if (eq < 0 || trimmed.substring(0, eq).trim() != name) continue;
    var value = trimmed.substring(eq + 1).trim();
    if (value.length >= 2 &&
        (value.startsWith('"') && value.endsWith('"') ||
            value.startsWith("'") && value.endsWith("'"))) {
      value = value.substring(1, value.length - 1);
    }
    return value.isEmpty ? null : value;
  }
  return null;
}
