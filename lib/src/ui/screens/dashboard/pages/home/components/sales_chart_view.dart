import 'package:domain/library.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/vm/dash_board_view_model.dart';

class SalesChartView extends ConsumerWidget {
  const SalesChartView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(DashBoardViewModel.provider);

    if (vm.isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator(color: appBlue)),
      );
    }

    if (vm.chartData.isEmpty) {
      return const SizedBox(
        height: 200,
        child: Center(child: Text("No data available")),
      );
    }

    final values = vm.chartData.map((e) => e.total).toList();
    final labels = vm.chartData.map((e) => e.name).toList();

    double maxValue = values.reduce((a, b) => a > b ? a : b);
    double chartMaxY = maxValue + 3;

    double barWidth =
        values.length <= 6
            ? 28
            : values.length <= 12
            ? 18
            : 10;

    double barsSpace =
        values.length <= 6
            ? 16
            : values.length <= 12
            ? 12
            : 4;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: appWhite,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: appBlue.withValues(alpha: 0.4), width: 1.5),
      ),
      child: Column(
        children: [
          /// Header + Dropdown
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Total Generated Receipts",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              ),
              Container(
                height: 28,
                width: 135,
                padding: EdgeInsets.symmetric(horizontal: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: appBlue, width: 1.5),
                ),
                child: _RangeDropdown(value: vm.type, onChanged: vm.changeType),
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// Chart
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                maxY: chartMaxY,
                barGroups: List.generate(
                  values.length,
                  (index) => BarChartGroupData(
                    x: index,
                    barsSpace: barsSpace,
                    barRods: [
                      BarChartRodData(
                        toY: values[index],
                        width: barWidth,
                        color: appBlue,
                        borderRadius: BorderRadius.circular(4),
                        rodStackItems: [],
                      ),
                    ],
                    showingTooltipIndicators: [0], // always force tooltip
                  ),
                ),
                barTouchData: BarTouchData(
                  enabled: false, // no tap interaction
                  touchTooltipData: BarTouchTooltipData(
                    tooltipPadding: EdgeInsets.zero,
                    tooltipMargin: 6,
                    getTooltipColor: (group) => Colors.transparent,
                    tooltipBorderRadius: BorderRadius.circular(6),
                    fitInsideHorizontally: true,
                    fitInsideVertically: true,
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      final value = rod.toY.toStringAsFixed(0);

                      return BarTooltipItem(
                        rod.toY > 0 ? value : "",
                        const TextStyle(
                          color: appBlue,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                        ),
                      );
                    },
                  ),
                ),

                titlesData: FlTitlesData(
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 36, // increased for margin
                      getTitlesWidget: (value, _) {
                        final index = value.toInt();
                        if (index < 0 || index >= labels.length) {
                          return const SizedBox.shrink();
                        }

                        if (vm.type == SaleDataType.oneMonth) {
                          if (index != 0 &&
                              index != labels.length - 1 &&
                              index % 5 != 0) {
                            return const SizedBox.shrink();
                          }
                        }
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Transform.rotate(
                            angle: -0.35, // consistent rotation everywhere
                            child: Text(
                              labels[index] ?? "N/A",
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(fontSize: 10),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(
                  show: false,
                  border: Border.all(width: 0.5, color: appBlue),
                ),
              ),
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOut,
            ),
          ),
        ],
      ),
    );
  }
}

class _RangeDropdown extends StatelessWidget {
  final SaleDataType value;
  final ValueChanged<SaleDataType> onChanged;

  const _RangeDropdown({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return DropdownButton<SaleDataType>(
      value: value,

      underline: const SizedBox(),
      items: [
        DropdownMenuItem(
          value: SaleDataType.sixMonths,
          child: Text(
            "Last 6 Months",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        DropdownMenuItem(
          value: SaleDataType.oneYear,
          child: Text(
            "Last 1 Year",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
        DropdownMenuItem(
          value: SaleDataType.oneMonth,
          child: Text(
            "Last 30 Days",
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ),
      ],
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }
}
