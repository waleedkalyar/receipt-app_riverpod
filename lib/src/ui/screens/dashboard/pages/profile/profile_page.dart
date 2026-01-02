import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/screens/auth/login/login_screen.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/profile/vm/profile_viewmodel.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

import 'components/profile_header.dart';
import 'components/profile_stat_card.dart';
import 'components/profile_info_tile.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final profileVm = ref.watch(ProfileViewModel.provider);
    final user = profileVm.user;


    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      ProfileHeaderView(name: user?.username ?? "N/A"),
                      16.height,
                      ProfileStatCard(totalReceipts: user?.totalReceipts ?? 0),
                      16.height,
                      ProfileInfoTile(
                        title: "Email Address",
                        value: user?.email ?? "N/A",
                        icon: Assets.iconsMailFilled,
                      ),
                      10.height,
                      ProfileInfoTile(
                        title: "Phone Number",
                        value: user?.phone ?? "N/A",
                        icon: Assets.iconsPhoneFilled,
                      ),
                      10.height,
                      ProfileInfoTile(
                        title: "Full Name",
                        value: user?.username ?? "N/A",
                        icon: Assets.iconsUserFilled,
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: AppFilledButton(
                width: double.infinity,
                height: 45,
                color: appRed,
                child: Text(
                  "Logout",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: Colors.white),
                ),
                onPressed: () {
                  profileVm.logout().then((_){
                    if(context.mounted){
                      Navigator.pushReplacementNamed(context, LoginScreen.route);
                    }
                  }, onError: (e){

                  });
                },
              ),
            ),
            16.height,
          ],
        ),
      ),
    );
  }
}
