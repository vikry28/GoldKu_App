import 'package:material_ui/material_ui.dart';
import '../../../../core/localization/l10n/app_localizations.dart';

class DashboardErrorView extends StatelessWidget {
  final VoidCallback onRetry;
  const DashboardErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 48),
          const SizedBox(height: 16),
          Text(l10n.errorLoadingData),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}
