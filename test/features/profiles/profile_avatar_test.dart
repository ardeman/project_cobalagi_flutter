import 'dart:io';

import 'package:cobalagi/core/entitlement/entitlement_cubit.dart';
import 'package:cobalagi/core/entitlement/entitlement_service.dart';
import 'package:cobalagi/core/entitlement/plan.dart';
import 'package:cobalagi/features/profiles/data/avatar.dart';
import 'package:cobalagi/features/profiles/view/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<List<String>> shown(
    WidgetTester tester,
    Plan plan, {
    bool still = false,
    bool reducedMotion = false,
  }) async {
    final service = StaticEntitlementService(plan);
    final cubit = EntitlementCubit(service);
    addTearDown(cubit.close);
    await cubit.load();
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(disableAnimations: reducedMotion),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: BlocProvider.value(
            value: cubit,
            child: ProfileAvatar(avatar: 0, still: still),
          ),
        ),
      ),
    );
    return [
      for (final image in tester.widgetList<Image>(find.byType(Image)))
        (image.image as AssetImage).assetName,
    ];
  }

  testWidgets('stands still on the free plan', (tester) async {
    expect(await shown(tester, Plan.free), [avatars[0].still]);
  });

  testWidgets('moves on the full plan', (tester) async {
    expect(await shown(tester, Plan.full), contains(avatars[0].moving));
  });

  testWidgets('stands still with reduced motion or when asked to', (
    tester,
  ) async {
    expect(await shown(tester, Plan.full, reducedMotion: true), [
      avatars[0].still,
    ]);
    expect(await shown(tester, Plan.full, still: true), [avatars[0].still]);
  });

  test('the first twelve keep the place and colour of the old icons', () {
    expect(avatars.take(12).map((a) => a.emoji), [
      '1f680', '1f916', '1f30d', '2708', '1f31b', '2728', //
      '2b50', '1f31e', '26a1', '1f43e', '1f407', '2764',
    ]);
    expect(avatars.take(12).map((a) => a.color.toARGB32()), [
      0xFFFF8A65, 0xFFBA68C8, 0xFF4FC3F7, 0xFF81C784, 0xFFFFC83D, 0xFF4DB6AC, //
      0xFFF06292, 0xFFFFB74D, 0xFF7986CB, 0xFFA1887F, 0xFF9575CD, 0xFFE57373,
    ]);
  });

  test('every avatar is a different emoji with both pictures', () {
    expect(avatars.map((a) => a.emoji).toSet(), hasLength(avatars.length));
    for (final avatar in avatars) {
      expect(File(avatar.still).existsSync(), isTrue, reason: avatar.still);
      expect(File(avatar.moving).existsSync(), isTrue, reason: avatar.moving);
    }
  });
}
