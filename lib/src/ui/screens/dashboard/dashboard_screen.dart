import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/home_page.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/pending_page.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/profile/profile_page.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/reports/reports_page.dart';

class DashboardScreen extends StatefulWidget {
  static const String route = "dashboard";

  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final List<Widget> _pages = [];
  int _selectedPage = 0;

  @override
  void initState() {
    _pages.add( HomePage((index){
      setState(() {
        _selectedPage = index;
      });
    }));
    _pages.add(const PendingPage());
    _pages.add(const ReportsPage());
    _pages.add(const ProfilePage());

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: appBlue,
        unselectedItemColor: appGrayDark,
        iconSize: 24,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedPage,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        unselectedLabelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: appBlack,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
        selectedLabelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: appBlue,
          fontWeight: FontWeight.w800,
          fontSize: 12,
        ),
        selectedIconTheme: Theme.of(context).iconTheme.copyWith(color: appBlue),
        unselectedIconTheme: Theme.of(
          context,
        ).iconTheme.copyWith(color: appBlack),
        onTap: (index) {
          setState(() {
            _selectedPage = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.iconsHomeOutlined,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
            ),
            label: "Home",
            activeIcon: SvgPicture.asset(
              Assets.iconsHomeBroken,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.iconsPendingOutlined,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
            ),
            label: "Pending",
            activeIcon: SvgPicture.asset(
              Assets.iconsPendingBroken,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.iconsReportsOutlined,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
            ),
            label: "Reports",
            activeIcon: SvgPicture.asset(
              Assets.iconsReportsBroken,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
            ),
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(
              Assets.iconsUserOutlined,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
            ),
            label: "Profile",
            activeIcon: SvgPicture.asset(
              Assets.iconsUserBroken,
              width: 24,
              height: 24,
              fit: BoxFit.fill,
              colorFilter: const ColorFilter.mode(appBlue, BlendMode.srcIn),
            ),
          ),
        ],
      ),
      body: _pages[_selectedPage],
    );
  }
}
