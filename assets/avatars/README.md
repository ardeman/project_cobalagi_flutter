# Avatars

The pictures players pick, [Noto Animated Emoji](https://googlefonts.github.io/noto-emoji-animation/) by Google, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode). The licence asks for credit: keep it in `NOTICE.md` and on the website's terms page.

A file is named after the emoji's code point in hex; the list is `avatars` in `lib/features/profiles/data/avatar.dart`.

- `moving/`: the animated pictures, resized from the originals (`https://fonts.gstatic.com/s/e/notoemoji/latest/<code point>/512.webp`) to 160 pixels with every other frame dropped, WebP quality 50. `1f31b`, `1f31e` and `1f407` are 112 pixels, 10 frames a second, quality 35.
- `still/`: one frame of each, so the still and moving pictures match: the first, but the 13th of `1f308` and the 7th of `1f98b` and `1f916`, which start empty, folded or with blank eyes.
