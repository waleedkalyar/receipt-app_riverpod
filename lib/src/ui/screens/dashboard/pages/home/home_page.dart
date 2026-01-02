import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/dashboard_app_view.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/home_search_with_tabs.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/quick_actions_view.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/receipts_summery_view.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/sales_chart_view.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/sheet/vm/filters_view_model.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/vm/dash_board_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class HomePage extends ConsumerWidget {
  final Function(int index)? onPageChange;
  const HomePage(this.onPageChange, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(FiltersViewModel.provider);
    var vm = ref.watch(DashBoardViewModel.provider);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              DashboardAppView(userName: vm.user?.username),
              12.height,
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        "Your Sales Overview",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      4.height,
                      SalesChartView(),
                      12.height,
                      Text(
                        "Quick Actions",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      4.height,
                      QuickActionsView(onPageChange: onPageChange,),
                      12.height,
                      Text(
                        "Receipts Overview",
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      4.height,
                      ReceiptsSummeryView(),
                      16.height,
                      HomeSearchWithTabs(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
