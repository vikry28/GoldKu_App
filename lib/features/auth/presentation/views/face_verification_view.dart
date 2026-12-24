import 'package:animate_do/animate_do.dart';
import 'package:camera/camera.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_toast.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../../../../core/services/permission_service.dart';
import '../../../../core/utils/logger.dart';

class FaceVerificationView extends ConsumerStatefulWidget {
  final Map<String, dynamic>? extra;
  const FaceVerificationView({super.key, this.extra});

  @override
  ConsumerState<FaceVerificationView> createState() =>
      _FaceVerificationViewState();
}

class _FaceVerificationViewState extends ConsumerState<FaceVerificationView> {
  CameraController? _controller;
  bool _isInitialized = false;
  bool _isVerifying = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final granted = await PermissionService.requestCameraPermission();
    if (!granted) {
      if (mounted) {
        AppToast.show(
          context,
          'Camera permission is required for face verification',
          isError: true,
        );
        context.pop();
      }
      return;
    }

    final cameras = await availableCameras();
    final frontCamera = cameras.firstWhere(
      (camera) => camera.lensDirection == CameraLensDirection.front,
      orElse: () => cameras.first,
    );

    _controller = CameraController(
      frontCamera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await _controller!.initialize();
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Camera initialization error: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _startVerification() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    setState(() {
      _isVerifying = true;
    });

    try {
      final image = await _controller!.takePicture();

      final success = await ref
          .read(authViewModelProvider.notifier)
          .verifyFace(image.path);

      if (mounted) {
        if (success) {
          AppToast.show(
            context,
            AppLocalizations.of(context)!.verificationSuccessful,
            isSuccess: true,
          );
          context.go('/');
        } else {
          setState(() {
            _isVerifying = false;
          });
          AppToast.show(
            context,
            AppLocalizations.of(context)!.errorTitle,
            isSuccess: false,
          );
        }
      }
    } catch (e) {
      AppLogger.error("Failed to take picture", e);
      if (mounted) {
        setState(() {
          _isVerifying = false;
        });
        AppToast.show(
          context,
          "Gagal mengambil foto. Silakan coba lagi.",
          isError: true,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          if (_isInitialized)
            SizedBox.expand(child: CameraPreview(_controller!))
          else
            const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),

          // Custom Overlay
          Positioned.fill(child: CustomPaint(painter: FaceOverlayPainter())),

          // UI Elements
          Positioned(
            top: 60.h,
            left: 20.w,
            child: IconButton(
              icon: HugeIcon(
                icon: HugeIcons.strokeRoundedArrowLeft01,
                color: Colors.white,
              ),
              onPressed: () {
                ref.read(authViewModelProvider.notifier).signOut();
                context.go('/login');
              },
            ),
          ),

          Positioned(
            bottom: 60.h,
            left: 24.w,
            right: 24.w,
            child: Column(
              children: [
                FadeInUp(
                  child: Text(
                    _isVerifying ? l10n.verifying : l10n.faceVerification,
                    style: AppTextStyles.heading2.copyWith(color: Colors.white),
                  ),
                ),
                SizedBox(height: 12.h),
                FadeInUp(
                  delay: const Duration(milliseconds: 100),
                  child: Text(
                    l10n.faceVerificationDesc,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                ),
                SizedBox(height: 40.h),
                if (!_isVerifying)
                  FadeInUp(
                    delay: const Duration(milliseconds: 200),
                    child: _buildActionButton(),
                  ),
              ],
            ),
          ),

          if (_isVerifying)
            Center(
              child: FadeIn(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(color: AppColors.primary),
                    SizedBox(height: 20.h),
                    Text(
                      l10n.analyzingFace,
                      style: AppTextStyles.bodyLarge.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    return InkWell(
      onTap: _startVerification,
      child: Container(
        width: 80.w,
        height: 80.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.white.withValues(alpha: 0.3),
              blurRadius: 20,
              spreadRadius: 5,
            ),
          ],
        ),
        child: HugeIcon(
          icon: HugeIcons.strokeRoundedCamera01,
          color: Colors.black,
          size: 32.sp,
        ),
      ),
    );
  }
}

class FaceOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withValues(alpha: 0.7);

    // Draw background with hole
    final path = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height))
      ..addOval(
        Rect.fromCenter(
          center: Offset(size.width / 2, size.height / 2),
          width: 280.w,
          height: 280.w,
        ),
      )
      ..fillType = PathFillType.evenOdd;

    canvas.drawPath(path, paint);

    // Draw border
    final borderPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height / 2),
        width: 280.w,
        height: 280.w,
      ),
      borderPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
