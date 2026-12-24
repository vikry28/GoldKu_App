import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class ScanView extends StatelessWidget {
  const ScanView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppCustomBar(
        title: l10n.scanPayTitle,
        isDark: true, // Always dark for camera view typically
        showBackButton: true,
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Simulate Camera Feed
          Container(
            color: Colors.grey[900],
            width: double.infinity,
            height: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt, color: Colors.white24, size: 100.sp),
                SizedBox(height: 40.h),
                ElevatedButton(
                  onPressed: () {
                    // Simulate scanning a user ID
                    context.pushReplacement(
                      '/wallet/transfer',
                      extra: 'GK-992341',
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD4AF37),
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.w,
                      vertical: 12.h,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  child: Text(
                    "Simulasi Scan (User: GK-992341)",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Overlay
          Container(
            width: 250.w,
            height: 250.w,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [_corner(0), _corner(1)],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [_corner(3), _corner(2)],
                ),
              ],
            ),
          ),

          Positioned(
            bottom: 100.h,
            child: Text(
              l10n.scanInstruction,
              style: TextStyle(color: Colors.white, fontSize: 14.sp),
            ),
          ),
        ],
      ),
    );
  }

  Widget _corner(int rot) {
    return RotatedBox(
      quarterTurns: rot,
      child: Container(
        width: 20.w,
        height: 20.w,
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: const Color(0xFFD4AF37), width: 4),
            left: BorderSide(color: const Color(0xFFD4AF37), width: 4),
          ),
        ),
      ),
    );
  }
}
