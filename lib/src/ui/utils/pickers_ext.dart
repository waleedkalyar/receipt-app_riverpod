import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:receipt_voucher/generated/assets.dart';
import 'package:receipt_voucher/src/app/res/colors.dart';
import 'package:receipt_voucher/src/ui/utils/extensions.dart';

extension PickerExtensions on BuildContext {
  Future<void> showFileOrImagePicker(Function(String path) onFileSelect) async {
    // Show user options
    final selectedSource = await showModalBottomSheet<String>(
      backgroundColor: appWhite,
      isDismissible: true,
      context: this,
      builder: (BuildContext context) {
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: appWhite,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Wrap(
              children: <Widget>[
                Align(
                  alignment: AlignmentDirectional.center,
                  child: Container(
                    width: 80,
                    height: 4,
                    decoration: BoxDecoration(
                      color: appGrayLight,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                12.height,
                Align(
                  alignment: AlignmentDirectional.center,
                  child: Text(
                    'Select Source',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                ),
                8.height,
                const Divider(thickness: 0.7, color: appGrayLight),
                12.height,
                ListTile(
                  leading: SvgPicture.asset(
                    Assets.iconsSolarCamera,
                    width: 26,
                    height: 26,
                    colorFilter: const ColorFilter.mode(
                      appGrayDark,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: Text(
                    'Capture From Camera',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => Navigator.pop(context, 'camera'),
                ),
                ListTile(
                  leading: SvgPicture.asset(
                    Assets.iconsSolarGallery,
                    width: 26,
                    height: 26,
                    colorFilter: const ColorFilter.mode(
                      appGrayDark,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: Text(
                    'Select From Gallery',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => Navigator.pop(context, 'gallery'),
                ),
                ListTile(
                  leading: SvgPicture.asset(
                    Assets.iconsSolarFolder,
                    width: 26,
                    height: 26,
                    colorFilter: const ColorFilter.mode(
                      appGrayDark,
                      BlendMode.srcIn,
                    ),
                  ),
                  title: Text(
                    'Pick From Files',
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => Navigator.pop(context, 'files'),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (selectedSource == null) return;

    if (selectedSource == 'camera') {
      final picker = ImagePicker();
      final XFile? photo = await picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        onFileSelect(photo.path);
      }
    } else if (selectedSource == 'gallery') {
      final picker = ImagePicker();
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        onFileSelect(image.path);
      }
    } else if (selectedSource == 'files') {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: false,
        dialogTitle: "Select Your Document",
        allowedExtensions: ["pdf", "jpg", "png", "jpeg", "docx", "doc", "webp"],
        type: FileType.custom,
      );
      if (result != null && result.files.first.path != null) {
        onFileSelect(result.files.first.path!);
      }
    }
  }

  Future<void> showFileOrImagePickerMultiple(
      Function(List<String> paths) onFilesSelect,
      ) async {
    final selectedSource = await showModalBottomSheet<String>(
      backgroundColor: appWhite,
      context: this,
      isDismissible: true,
      builder: (BuildContext context) {
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: appWhite,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Wrap(
              children: <Widget>[
                // Grabber
                Align(
                  alignment: AlignmentDirectional.center,
                  child: Container(
                    width: 80,
                    height: 4,
                    decoration: BoxDecoration(
                      color: appGrayLight,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                12.height,
                Align(
                  alignment: Alignment.center,
                  child: Text(
                    'Select Source',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                ),
                8.height,
                const Divider(thickness: 0.7, color: appGrayLight),
                12.height,

                // Camera
                ListTile(
                  leading: SvgPicture.asset(
                    Assets.iconsSolarCamera,
                    width: 26,
                    height: 26,
                    colorFilter:
                    const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
                  ),
                  title: Text(
                    'Capture From Camera',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => Navigator.pop(context, 'camera'),
                ),

                // Gallery — MULTIPLE
                ListTile(
                  leading: SvgPicture.asset(
                    Assets.iconsSolarGallery,
                    width: 26,
                    height: 26,
                    colorFilter:
                    const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
                  ),
                  title: Text(
                    'Select From Gallery',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => Navigator.pop(context, 'gallery'),
                ),

                // Files — MULTIPLE
                ListTile(
                  leading: SvgPicture.asset(
                    Assets.iconsSolarFolder,
                    width: 26,
                    height: 26,
                    colorFilter:
                    const ColorFilter.mode(appGrayDark, BlendMode.srcIn),
                  ),
                  title: Text(
                    'Pick From Files',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  onTap: () => Navigator.pop(context, 'files'),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (selectedSource == null) return;

    // ==============================
    //  CAMERA (single image only)
    // ==============================
    if (selectedSource == 'camera') {
      final picker = ImagePicker();
      final XFile? photo = await picker.pickImage(source: ImageSource.camera);

      if (photo != null) {
        onFilesSelect([photo.path]);
      }
    }

    // ==============================
    //  GALLERY MULTIPLE
    // ==============================
    else if (selectedSource == 'gallery') {
      final picker = ImagePicker();
      final List<XFile> images = await picker.pickMultiImage();

      if (images.isNotEmpty) {
        onFilesSelect(images.map((e) => e.path).toList());
      }
    }

    // ==============================
    //  FILE PICKER MULTIPLE
    // ==============================
    else if (selectedSource == 'files') {
      final result = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        dialogTitle: "Select Files",
        type: FileType.custom,
        allowedExtensions: [
          "pdf", "jpg", "png", "jpeg", "docx", "doc", "webp"
        ],
      );

      if (result != null) {
        final paths = result.paths.whereType<String>().toList();
        if (paths.isNotEmpty) {
          onFilesSelect(paths);
        }
      }
    }
  }

}
