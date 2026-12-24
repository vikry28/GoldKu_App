import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_text_styles.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class DashboardEmptyActivity extends ConsumerWidget {
  const DashboardEmptyActivity({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Text(
          l10n.noTransactions,
          style: AppTextStyles.bodySmall.copyWith(color: Colors.grey),
        ),
      ),
    );
  }
}
