import 'package:domain/library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stepindicator/flutter_stepindicator.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/components/app_filled_button.dart';
import 'package:receipt_voucher/src/ui/dialogs/error_dialog.dart';
import 'package:receipt_voucher/src/ui/dialogs/loading_dialog.dart';
import 'package:receipt_voucher/src/ui/screens/create/components/create_receipt_header.dart';
import 'package:receipt_voucher/src/ui/screens/create/pages/create_receipt_page_one.dart';
import 'package:receipt_voucher/src/ui/screens/create/pages/create_receipt_page_two.dart';
import 'package:receipt_voucher/src/ui/screens/create/vm/create_receipt_view_model.dart';
import 'package:receipt_voucher/src/ui/screens/dashboard/pages/pending/vm/pending_view_model.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

class CreateReceiptScreen extends ConsumerStatefulWidget {
  static const String route = "create";

  const CreateReceiptScreen({super.key});

  @override
  ConsumerState<CreateReceiptScreen> createState() =>
      _CreateReceiptScreenState();
}

class _CreateReceiptScreenState extends ConsumerState<CreateReceiptScreen> {
  final List<Widget> _pages = [
    const CreateReceiptPageOne(),
   // const CreateReceiptPageTwo(),
    //const CreateReceiptPageThree(),
  ];

  final PageController _pageController = PageController();
  int _selectedPage = 0;

  late CreateReceiptViewModel vm;
  late PendingViewModel pendingVm;

  @override
  void initState() {
    vm = ref.read(CreateReceiptViewModel.provider);
    pendingVm = ref.read(PendingViewModel.provider);

    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    Future.microtask(() {
      if (vm.isValidToNavigate(page)) {
        _pageController.animateToPage(
          page,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<CreateReceiptViewModel>(CreateReceiptViewModel.provider, (
      previous,
      next,
    ) {
      final result = next.createReceiptResult;
      // If result is null, show loading or hide based on isLoading
      if (result == null) {
        //next.isLoading ? context.showLoadingDialog() : context.hideLoadingDialog();
        return;
      }

      // Handle all states in one place
      result.when(
        loading: () => context.showLoadingDialog(),
        success: (user) {
          context.hideLoadingDialog();
          context.showSuccessDialog(
            "Receipt created successfully",
            onPressed: () {
              pendingVm.refresh();
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          );
        },
        failure: (message) {
          context.hideLoadingDialog();
          context.showErrorDialog(message);
        },
      );
    });
    return Scaffold(
      appBar: CreateReceiptHeader(
        title: "Create Receipt",
        onBackPressed: () {
          if (_selectedPage > 0) {
            _pageController.animateToPage(
              _selectedPage - 1,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          } else {
            Navigator.pop(context);
          }
        },
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            //8.height,
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 42.0),
            //   child: FlutterStepIndicator(
            //     list: _pages,
            //     page: _selectedPage,
            //     height: 20,
            //     onChange: (newPage) {
            //       // print(newPage);
            //       // Animate PageView to the tapped step
            //       _goToPage(newPage);
            //     },
            //   ),
            // ),
            Expanded(
              child: GestureDetector(
                onHorizontalDragUpdate: (details) {
                  // Swipe right -> backward
                  if (details.delta.dx > 0 && _selectedPage > 0) {
                    _pageController.position.moveTo(
                      _pageController.position.pixels - details.delta.dx,
                    );
                  }
                  // Swipe left -> forward (blocked)
                },
                child: PageView(
                  controller: _pageController,
                  physics: NeverScrollableScrollPhysics(),
                  // only allow swipe back from 2nd+ pages
                  onPageChanged: (index) {
                    setState(() {
                      _selectedPage = index;
                    });
                  },
                  children: _pages,
                ),
              ),
            ),
            Container(
              color: appWhite,
              padding: const EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: 42,
              ),
              child: AppFilledButton(
                child: Text(
                  _selectedPage != _pages.length - 1 ? "Next" : "Submit",
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(color: appWhite),
                ),
                onPressed: () {
                  if (_selectedPage < _pages.length - 1) {
                    _goToPage(_selectedPage + 1);
                  } else {
                    vm.submitForm();
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
