import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../../../core/components/app_toast.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/services/permission_service.dart';
import '../state/scan_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:image_picker/image_picker.dart';

class ScanViewModel {
  final MobileScannerController controller = MobileScannerController();
  final WidgetRef ref;
  final BuildContext context;
  final ImagePicker _picker = ImagePicker();

  ScanViewModel(this.ref, this.context);

  Future<void> checkPermission() async {
    ref.read(scanProvider.notifier).setStatus(ScanStatus.checkingPermission);

    final isGranted = await PermissionService.requestCameraPermission();

    if (isGranted) {
      ref.read(scanProvider.notifier).setStatus(ScanStatus.ready);
    } else {
      ref.read(scanProvider.notifier).setStatus(ScanStatus.error);
      if (context.mounted) {
        AppToast.show(
          context,
          'Camera permission is required to use the scanner.',
          isSuccess: false,
        );
      }
    }
  }

  void onDetect(BarcodeCapture capture) {
    final state = ref.read(scanProvider);
    if (state.status == ScanStatus.completed) return;

    final List<Barcode> barcodes = capture.barcodes;
    for (final barcode in barcodes) {
      if (barcode.rawValue != null) {
        final String code = barcode.rawValue!;
        ref.read(scanProvider.notifier).completeScan();
        _handleScanResult(code);
        break;
      }
    }
  }

  Future<void> scanFromGallery() async {
    final state = ref.read(scanProvider);
    if (state.status == ScanStatus.completed) return;

    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return;

    final BarcodeCapture? capture = await controller.analyzeImage(image.path);

    if (capture != null && capture.barcodes.isNotEmpty) {
      final String? code = capture.barcodes.first.rawValue;
      if (code != null) {
        ref.read(scanProvider.notifier).completeScan();
        _handleScanResult(code);
      } else {
        _showNoBarcodeError();
      }
    } else {
      _showNoBarcodeError();
    }
  }

  void _showNoBarcodeError() {
    if (context.mounted) {
      AppToast.show(
        context,
        'No valid barcode found in the selected image.',
        isSuccess: false,
      );
    }
  }

  void _handleScanResult(String code) {
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    AppToast.show(context, l10n.scanSuccess(code), isSuccess: true);
    context.pop(code);
  }

  void toggleTorch() {
    controller.toggleTorch();
    // Use the controller's value to update state
    final currentTorch = controller.value.torchState;
    ref.read(scanProvider.notifier).setTorchState(currentTorch);
  }

  void switchCamera() {
    controller.switchCamera();
  }

  void dispose() {
    controller.dispose();
  }
}
