import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/scan_viewmodel.dart';
import '../state/scan_state.dart';
import '../widgets/scanner_overlay.dart';
import '../widgets/scanner_action_button.dart';

class ScanView extends ConsumerStatefulWidget {
  const ScanView({super.key});

  static const String route = '/scan';

  @override
  ConsumerState<ScanView> createState() => _ScanViewState();
}

class _ScanViewState extends ConsumerState<ScanView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late ScanViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _viewModel = ScanViewModel(ref, context);
    _viewModel.checkPermission();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    ref.watch(scanProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // 1. Scanner Camera
          MobileScanner(
            controller: _viewModel.controller,
            fit: BoxFit.cover,
            placeholderBuilder: (context) {
              return Container(
                color: Colors.black,
                child: const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                ),
              );
            },
            onDetect: _viewModel.onDetect,
            errorBuilder: (context, error) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error, color: Colors.white, size: 64),
                    SizedBox(height: 16.h),
                    Text(
                      'Scanner Error: ${error.errorCode.name}',
                      style: const TextStyle(color: Colors.white),
                    ),
                    SizedBox(height: 8.h),
                    ElevatedButton(
                      onPressed: () => _viewModel.controller.start(),
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              );
            },
          ),

          // 2. Scanner Overlay
          ScannerOverlay(animation: _animationController),

          // 3. UI Overlay - Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black.withAlpha(180), Colors.transparent],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 8.h,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: Colors.white,
                        ),
                        onPressed: () => context.pop(),
                      ),
                      const Spacer(),
                      Text(
                        l10n.scanTitle,
                        style: AppTextStyles.heading3.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: ValueListenableBuilder(
                          valueListenable: _viewModel.controller,
                          builder: (context, state, child) {
                            switch (state.torchState) {
                              case TorchState.off:
                                return const Icon(
                                  Icons.flash_off,
                                  color: Colors.white,
                                );
                              case TorchState.on:
                                return const Icon(
                                  Icons.flash_on,
                                  color: Colors.yellow,
                                );
                              default:
                                return const Icon(
                                  Icons.flash_off,
                                  color: Colors.white,
                                );
                            }
                          },
                        ),
                        onPressed: _viewModel.toggleTorch,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 4. UI Overlay - Footer
          Positioned(
            bottom: 60.h,
            left: 0,
            right: 0,
            child: Center(
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(150),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      l10n.scanInstruction,
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ScannerActionButton(
                        icon: Icons.flip_camera_ios,
                        onTap: _viewModel.switchCamera,
                      ),
                      SizedBox(width: 24.w),
                      ScannerActionButton(
                        icon: Icons.image,
                        onTap: () => _viewModel.scanFromGallery(),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
