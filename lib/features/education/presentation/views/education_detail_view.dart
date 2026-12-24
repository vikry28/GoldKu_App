import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:goldku_app/core/components/app_custom_bar.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../domain/entities/education_article.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:share_plus/share_plus.dart';
import '../widgets/education_detail_bottom_bar.dart';
import '../widgets/education_detail_content.dart';
import '../viewmodels/education_action_viewmodel.dart';

class EducationDetailView extends ConsumerWidget {
  final EducationArticle article;

  const EducationDetailView({super.key, required this.article});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final actionsAsync = ref.watch(
      educationActionViewModelProvider(article.id),
    );
    final actionsNotifier = ref.read(
      educationActionViewModelProvider(article.id).notifier,
    );

    final isLiked = actionsAsync.value?['liked'] ?? false;
    final isSaved = actionsAsync.value?['saved'] ?? false;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : Colors.white,
      appBar: AppCustomBar(
        isDark: isDark,
        showBackButton: true,
        actions: [
          _buildActionIcon(
            isDark: isDark,
            icon: HugeIcons.strokeRoundedBookmark02,
            color: isSaved ? const Color(0xFFC5A352) : null,
            onPressed: () => actionsNotifier.toggleSave(),
          ),
          _buildActionIcon(
            isDark: isDark,
            icon: HugeIcons.strokeRoundedShare01,
            onPressed: () => _handleShare(context, article),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                EducationDetailContent(article: article, isDark: isDark),
                const SizedBox(height: 120),
              ],
            ),
          ),

          // Bottom Bar
          EducationDetailBottomBar(
            isDark: isDark,
            isLiked: isLiked,
            onFavoriteTap: () => actionsNotifier.toggleLike(),
            onShareTap: () => _handleShare(context, article),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon({
    required bool isDark,
    required dynamic icon,
    Color? color,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      icon: HugeIcon(
        icon: icon,
        color: color ?? (isDark ? Colors.white : Colors.black),
        size: 22,
      ),
      onPressed: onPressed,
    );
  }

  void _handleShare(BuildContext context, EducationArticle article) {
    final l10n = AppLocalizations.of(context)!;
    final String shareText = l10n.shareArticleText(
      article.description,
      article.title,
    );
    SharePlus.instance.share(
      ShareParams(text: shareText, subject: article.title),
    );
  }
}
