import 'dart:io';

import 'package:flutter/material.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/screens/create/components/upload_document_view.dart';
import 'package:receipt_voucher/src/ui/utils/pickers_ext.dart';

class DocumentsDisplayView extends StatefulWidget {
  final Function(List<String> filePaths) onDocumentsUpdated;

  const DocumentsDisplayView({super.key, required this.onDocumentsUpdated});

  @override
  State<DocumentsDisplayView> createState() => _DocumentsDisplayViewState();
}

class _DocumentsDisplayViewState extends State<DocumentsDisplayView> {
  final List<String> _documents = [];

  void _addFiles(List<String> paths) {
    // Prevent duplicates
    for (final p in paths) {
      if (!_documents.contains(p)) _documents.add(p);
    }
    widget.onDocumentsUpdated(_documents);
    setState(() {});
  }

  void _removeFile(String path) {
    _documents.remove(path);
    widget.onDocumentsUpdated(_documents);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_documents.isEmpty)
          UploadDocumentView(
            onTap: () => context.showFileOrImagePickerMultiple(_addFiles),
          ),

        if (_documents.isNotEmpty)
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Selected Documents",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  InkWell(
                    customBorder: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    onTap:
                        () => context.showFileOrImagePickerMultiple(_addFiles),
                    child: Text(
                      "Add More",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(color: appBlueDark),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _documents.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final path = _documents[index];

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      /// Square image preview
                      AspectRatio(
                        aspectRatio: 1,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.file(File(path), fit: BoxFit.cover),
                        ),
                      ),

                      /// Delete button positioned half outside top-right
                      Positioned(
                        right: -6,
                        top: -6,
                        child: InkWell(
                          onTap: () => _removeFile(path),
                          customBorder: const CircleBorder(),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.close,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
      ],
    );
  }
}
