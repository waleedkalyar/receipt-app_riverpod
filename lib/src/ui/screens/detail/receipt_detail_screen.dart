import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/detail/components/receipt_detail_header.dart';
import 'package:receipt_voucher/src/ui/screens/detail/components/transaction_detail_view.dart';
import 'package:receipt_voucher/src/ui/screens/detail/vm/receipt_detail_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class ReceiptDetailScreen extends StatelessWidget {
  static const String route = "detail";

  const ReceiptDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final receiptId = ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      appBar: ReceiptDetailHeader(title: "Receipt Detail"),
      body: Consumer(
        builder: (context, ref, _) {
          final receiptDetailViewModel = ref.watch(
            ReceiptDetailViewModel.provider(receiptId.toString()),
          );

          final state = receiptDetailViewModel.receiptDetailResult;

          if (state is Loading) {
            return const Center(
              child: CircularProgressIndicator(
                color: appBlueDark,
                strokeWidth: 2,
                backgroundColor: appGray,
              ),
            );
          }

          if (state is Failure) {
            return Center(
              child: Text(
                (state as Failure).message,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            );
          }
          if (state is Success) {
            var receiptDetailModel =
                (state as Success<ReceiptDetailModel>).data;
            return SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16.0,right: 16, top: 8, bottom: 8),
                      child: SingleChildScrollView(
                        child: TransactionDetailView(
                          receiptDetail: receiptDetailModel,
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.only(
                            left: 16,
                            right: 16,
                            top: 12,
                            bottom: 12,
                          ),
                          decoration: BoxDecoration(color: appBlueDarkest),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                Assets.iconsDownloadBrokenOutlined,
                                width: 28,
                                height: 28,
                                colorFilter: ColorFilter.mode(
                                  appWhite,
                                  BlendMode.srcIn,
                                ),
                              ),
                              12.width,
                              Text(
                                "Download",
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(color: appWhite),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(height: 12, width: 2, color: appWhite),
                      Expanded(
                        child: InkWell(
                          onTap: (){
                            receiptDetailViewModel.printReceipt(receiptDetailModel);
                          },
                          child: Container(
                            padding: EdgeInsets.only(
                              left: 16,
                              right: 16,
                              top: 12,
                              bottom: 12,
                            ),
                            decoration: BoxDecoration(color: appBlueDarkest),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  Assets.iconsPrintBrokenOutlined,
                                  width: 28,
                                  height: 28,
                                  colorFilter: ColorFilter.mode(
                                    appWhite,
                                    BlendMode.srcIn,
                                  ),
                                ),
                                12.width,
                                Text(
                                  "Print",
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(color: appWhite),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}
