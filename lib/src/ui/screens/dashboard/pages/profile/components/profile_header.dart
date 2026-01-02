import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';

class ProfileHeaderView extends StatelessWidget {
  final String name;

  const ProfileHeaderView({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: LinearGradient(
          colors: [appBlueDark.withValues(alpha: 0.1), appBlue.withValues(alpha: 0.1)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: Opacity(
                opacity: 0.08 ,
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network("https://img.freepik.com/free-photo/person-preparing-get-driver-license_23-2150167629.jpg?semt=ais_hybrid&w=740&q=80", fit: BoxFit.cover,)),
              )),
          Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  gradient: LinearGradient(
                    colors: [appBlueDark.withValues(alpha: 0.5), appBlue.withValues(alpha: 0.3)],
                  )
                )
              ),
          ),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Large Avatar
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white.withOpacity(0.20),
                  child: SvgPicture.asset(
                    Assets.iconsUserFilled,
                    width: 50,
                    height: 50,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),

                const SizedBox(width: 32),

                // Name Text
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
