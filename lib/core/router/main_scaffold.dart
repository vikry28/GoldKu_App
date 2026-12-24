import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../components/app_bottom_nav_bar.dart';
import '../localization/l10n/app_localizations.dart';

class MainScaffold extends ConsumerStatefulWidget {
  final Widget child;
  final String currentPath;

  const MainScaffold({
    super.key,
    required this.child,
    required this.currentPath,
  });

  @override
  ConsumerState<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends ConsumerState<MainScaffold> {
  int _getCurrentIndex() {
    switch (widget.currentPath) {
      case '/':
        return 0;
      case '/portfolio':
        return 1;
      case '/buy-gold':
        return 2;
      case '/education':
        return 3;
      case '/account':
        return 4;
      default:
        return 0;
    }
  }

  void _onNavTap(int index) {
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/portfolio');
        break;
      case 2:
        if (widget.currentPath == '/portfolio') {
          context.push('/buy-gold');
        } else {
          context.push('/scan');
        }
        break;
      case 3:
        context.go('/education');
        break;
      case 4:
        context.go('/account');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _getCurrentIndex();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final l10n = AppLocalizations.of(context)!;
    final navItems = [
      CustomNavBarItem(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedHome01,
          color: isDark ? Colors.white : Colors.black,
        ),
        label: l10n.navHome,
      ),
      CustomNavBarItem(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedPieChart,
          color: isDark ? Colors.white : Colors.black,
        ),
        label: l10n.navPortfolio,
      ),
      CustomNavBarItem(
        icon: HugeIcon(
          icon: currentIndex == 1
              ? HugeIcons.strokeRoundedAdd01
              : HugeIcons.strokeRoundedQrCode01,
          color: isDark ? Colors.white : Colors.black,
        ),
        label: currentIndex == 1 ? l10n.navBuyGold : 'Scan',
        isCenterButton: true,
      ),
      CustomNavBarItem(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedBookOpen01,
          color: isDark ? Colors.white : Colors.black,
        ),
        label: l10n.navEducation,
      ),
      CustomNavBarItem(
        icon: HugeIcon(
          icon: HugeIcons.strokeRoundedUser,
          color: isDark ? Colors.white : Colors.black,
        ),
        label: l10n.navAccount,
      ),
    ];

    return Scaffold(
      body: widget.child,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: currentIndex,
        onTap: _onNavTap,
        items: navItems,
      ),
    );
  }
}
