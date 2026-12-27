import 'dart:ui' show Color;

/// A picture a child can pick: an emoji on a colour. It stands still on the
/// free plan and moves on the full one (`ProfileAvatar`).
final class Avatar {
  const Avatar(this.emoji, this.color);

  /// The avatar saved as [index] in a profile. One this version doesn't know
  /// (from a newer app) shows as one it does.
  factory Avatar.of(int index) => avatars[index % avatars.length];

  /// The emoji's code point in hex, which names its pictures.
  final String emoji;
  final Color color;

  String get still => 'assets/avatars/still/$emoji.webp';
  String get moving => 'assets/avatars/moving/$emoji.webp';
}

/// The avatars, by the index saved in a profile. Keep the order and add new
/// ones at the end: a profile stores only the index.
///
/// The first twelve stand where icons stood up to 2.13.0, each the emoji
/// closest to its icon on the same colour, so players and progress files from
/// before then keep their avatar.
const avatars = <Avatar>[
  Avatar('1f680', Color(0xFFFF8A65)), // rocket
  Avatar('1f916', Color(0xFFBA68C8)), // robot
  Avatar('1f30d', Color(0xFF4FC3F7)), // Earth
  Avatar('2708', Color(0xFF81C784)), // airplane (was a satellite)
  Avatar('1f31b', Color(0xFFFFC83D)), // moon
  Avatar('2728', Color(0xFF4DB6AC)), // sparkles
  Avatar('2b50', Color(0xFFF06292)), // star
  Avatar('1f31e', Color(0xFFFFB74D)), // sun
  Avatar('26a1', Color(0xFF7986CB)), // lightning
  Avatar('1f43e', Color(0xFFA1887F)), // paw prints
  Avatar('1f407', Color(0xFF9575CD)), // rabbit
  Avatar('2764', Color(0xFFE57373)), // heart
  Avatar('1f431', Color(0xFF4FC3F7)), // cat
  Avatar('1f43c', Color(0xFFF06292)), // panda
  Avatar('1f98a', Color(0xFF4DB6AC)), // fox
  Avatar('1f981', Color(0xFF81C784)), // lion
  Avatar('1f984', Color(0xFFBA68C8)), // unicorn
  Avatar('1f422', Color(0xFFFFB74D)), // turtle
  Avatar('1f98b', Color(0xFF7986CB)), // butterfly
  Avatar('1f41f', Color(0xFFFF8A65)), // fish
  Avatar('1f60e', Color(0xFF9575CD)), // sunglasses
  Avatar('1f308', Color(0xFF4DB6AC)), // rainbow
  Avatar('26bd', Color(0xFF81C784)), // football
  Avatar('1f451', Color(0xFFE57373)), // crown
];
