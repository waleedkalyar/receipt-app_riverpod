import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/ui/components/app_dropdown_input.dart';
import 'package:receipt_voucher/src/ui/screens/create/components/documents_display_view.dart';
import 'package:receipt_voucher/src/ui/screens/create/components/upload_document_view.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';
import 'package:receipt_voucher/src/ui/utils/pickers_ext.dart';

class CreateReceiptPageThree extends StatelessWidget {
  const CreateReceiptPageThree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              12.height,
              Text("Status", style: Theme.of(context).textTheme.bodyMedium),
              3.height,
              AppDropdownInput<String>(
                hint: "Select Status",
                options: ["Pending for Verification", "Confirmed", "Declined"],
                getLabel: (String value) => value,
              ),
              12.height,
              DocumentsDisplayView( onDocumentsUpdated: (docPaths){},)
            ],
          ),
        ),
      ),
    );
  }
}
