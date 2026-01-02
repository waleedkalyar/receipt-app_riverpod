import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_search_switch_field.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/invoices_list.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/home/components/pending_for_deposit_list.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/vm/dash_board_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class HomeSearchWithTabs extends ConsumerStatefulWidget {
  const HomeSearchWithTabs({super.key});

  @override
  ConsumerState<HomeSearchWithTabs> createState() => _HomeSearchWithTabsState();
}

class _HomeSearchWithTabsState extends ConsumerState<HomeSearchWithTabs>
    with SingleTickerProviderStateMixin {
  final List<String> _radioFilters = [
    "Company",
    'Customer Code',
    'Contact Number',
    'NID Number',
  ];

  bool _isFilterSwitchOn = false;
  int _selectedFilterIndex = 0;
  int _selectedTab = 0;

  late TabController _tabController;

  late DashBoardViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = ref.read(DashBoardViewModel.provider);
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      setState(() {
        _selectedTab = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Search field with switch
        AppSearchSwitchField(
          controller: vm.searchController,
          hintText: "Search by ${_radioFilters[_selectedFilterIndex]}",
          onSwitchChange: (value) {
            setState(() {
              _isFilterSwitchOn = value;
              vm.onAdvanceSearchChange(value);
            });
          },
        ),
        8.height,

        /// Filter Tabs
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child:
              _isFilterSwitchOn
                  ? SizedBox(
                    height: 40, // ✅ required for horizontal ListView
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _radioFilters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final isSelected = index == _selectedFilterIndex;

                        return InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            setState(() {
                              _selectedFilterIndex = index;
                              vm.setSearchFilter(_selectedFilterIndex);
                            });
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Radio<int>(
                                activeColor: appBlueDark,
                                value: index,
                                groupValue: _selectedFilterIndex,
                                onChanged: (value) {
                                  if (value == null) return;
                                  setState(() {
                                    _selectedFilterIndex = value;
                                  });
                                },
                              ),
                              Text(
                                _radioFilters[index],
                                style: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.copyWith(
                                  color: isSelected ? appBlueDark : appBlack,
                                  fontWeight:
                                      isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  )
                  : const SizedBox.shrink(),
        ),

        /// 🔹 Custom Tab Bar
        _CustomHomeTabBar(controller: _tabController),

        const SizedBox(height: 12),

        _selectedTab == 0 ? InvoicesList() : PendingForDepositList(),

        /// Tab content (optional)
        // TabBarView(
        //   controller: _tabController,
        //   children: [
        //    InvoicesList(),
        //     const Center(child: Text("Pending for deposit Content")),
        //   ],
        // ),
      ],
    );
  }
}

class _CustomHomeTabBar extends StatelessWidget {
  final TabController controller;

  const _CustomHomeTabBar({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: appBlueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: controller,
        indicator: BoxDecoration(
          color: appBlueDark,
          borderRadius: BorderRadius.circular(12),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: Colors.transparent,
        labelColor: appWhite,
        unselectedLabelColor: appBlueDarkest,
        labelStyle: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        unselectedLabelStyle: Theme.of(context).textTheme.bodyMedium,
        tabs: const [
          Tab(text: "Due for Collections"),
          Tab(text: "Pending for deposit"),
        ],
      ),
    );
  }
}
