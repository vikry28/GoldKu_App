import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_text_styles.dart';

class AccountSectionHeader extends StatelessWidget {
  final String title;

  const AccountSectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Text(
      title,
      style: AppTextStyles.bodyLarge.copyWith(
        color: isDark ? Colors.white : Colors.black,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
    );
  }
}
