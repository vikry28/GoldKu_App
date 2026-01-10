import 'package:animate_do/animate_do.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../../../../core/components/app_toast.dart';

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
    setState(() {
      _isVerifying = true;
    });

    // Simulate face verification processing
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      final name = widget.extra?['name'] as String?;
      final phoneNumber = widget.extra?['phoneNumber'] as String?;
      final email = widget.extra?['email'] as String?;
      final password = widget.extra?['password'] as String?;

      if (email != null && password != null) {
        // Email Registration Flow
        ref
            .read(authViewModelProvider.notifier)
            .signUpWithEmail(email, password, name ?? '');
        // Navigation will be handled by the listener in build()
      } else if (phoneNumber != null) {
        // Phone Verification Flow
        // Trigger phone auth to get verificationId
        ref.read(authViewModelProvider.notifier).signInWithPhone(phoneNumber, (
          verificationId,
        ) {
          context.pushReplacement(
            '/otp',
            extra: {
              'verificationId': verificationId,
              'phoneNumber': phoneNumber,
              'name': name, // Pass name if available
            },
          );
        });
      } else {
        // Fallback
        context.pushReplacement('/otp');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    ref.listen(authViewModelProvider, (previous, next) {
      if (next is AsyncError) {
        setState(() {
          _isVerifying = false;
        }); // Process stopped
        AppToast.show(context, next.error.toString(), isError: true);
      } else if (next is AsyncData &&
          next.value != null &&
          widget.extra?['email'] != null) {
        context.go('/');
      }
    });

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
              onPressed: () => context.pop(),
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
