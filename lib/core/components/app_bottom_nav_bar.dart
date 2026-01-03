import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<CustomNavBarItem> items;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.08),
            blurRadius: 8,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Active indicator at the top
          if (currentIndex < items.length &&
              !items[currentIndex].isCenterButton)
            AnimatedPositioned(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeInOut,
              left: _calculateIndicatorPosition(currentIndex, items.length),
              top: 0,
              child: Container(
                width: _getItemWidth(items.length),
                height: 3.h,
                decoration: BoxDecoration(gradient: AppColors.goldGradient),
              ),
            ),
          // Bottom navigation items
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = currentIndex == index;
              final isCenterButton = item.isCenterButton;

              if (isCenterButton) {
                return _buildCenterButton(context, item, index);
              }

              return _buildNavItem(context, item, index, isSelected, isDark);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    CustomNavBarItem item,
    int index,
    bool isSelected,
    bool isDark,
  ) {
    final color = isSelected
        ? AppColors.primary
        : (isDark ? const Color(0xFF9E9E9E) : const Color(0xFF757575));

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onTap(index),
          splashColor: AppColors.primary.withValues(alpha: 0.1),
          highlightColor: AppColors.primary.withValues(alpha: 0.05),
          child: SizedBox(
            height: 70.h,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Icon Position
                Positioned(
                  top: 15.h,
                  child: Theme(
                    data: Theme.of(context).copyWith(
                      iconTheme: IconThemeData(color: color, size: 24.sp),
                    ),
                    child: item.icon,
                  ),
                ),
                // Label Position
                Positioned(
                  bottom: 15.h,
                  child: Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      color: color,
                      height: 1.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterButton(
    BuildContext context,
    CustomNavBarItem item,
    int index,
  ) {
    final isSelected = currentIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          color: Colors.transparent,
          height: 70.h,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // Elevated button positioned above
              Positioned(
                top: -25.h,
                child: Container(
                  width: 59.w,
                  height: 59.w,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFE8B923), Color(0xFFB8860B)],
                    ),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFE8B923).withValues(alpha: 0.4),
                        blurRadius: 12,
                        offset: const Offset(0, 3),
                        spreadRadius: 0,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        iconTheme: IconThemeData(
                          color: Colors.white,
                          size: 26.sp,
                        ),
                      ),
                      child: item.icon,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 15.h,
                child: Text(
                  item.label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? AppColors.textGold
                        : AppColors.textGold.withValues(alpha: 0.85),
                    height: 1.2,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _calculateIndicatorPosition(int index, int totalItems) {
    final screenWidth = ScreenUtil().screenWidth;
    final itemWidth = screenWidth / totalItems;
    return itemWidth * index;
  }

  double _getItemWidth(int totalItems) {
    return ScreenUtil().screenWidth / totalItems;
  }
}

class CustomNavBarItem {
  final Widget icon;
  final String label;
  final bool isCenterButton;

  const CustomNavBarItem({
    required this.icon,
    required this.label,
    this.isCenterButton = false,
  });
}
