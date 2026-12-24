import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:goldku_app/core/components/app_custom_bar.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/education_viewmodel.dart';
import '../widgets/education_article_card.dart';
import '../widgets/education_featured_card.dart';
import '../widgets/education_header_delegate.dart';

class EducationView extends ConsumerStatefulWidget {
  const EducationView({super.key});

  @override
  ConsumerState<EducationView> createState() => _EducationViewState();
}

class _EducationViewState extends ConsumerState<EducationView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final educationState = ref.watch(educationViewModelProvider);
    final viewModel = ref.read(educationViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(isDark: isDark, title: l10n.education),
      body: SafeArea(
        child: educationState.isLoading
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: viewModel.refresh,
                color: const Color(0xFFC5A352),
                child: CustomScrollView(
                  slivers: [
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: EducationHeaderDelegate(
                        isDark: isDark,
                        l10n: l10n,
                        searchController: _searchController,
                        selectedCategory: educationState.selectedCategory,
                        onCategorySelected: viewModel.filterByCategory,
                        onSearch: viewModel.setSearchQuery,
                      ),
                    ),

                    const SliverToBoxAdapter(child: SizedBox(height: 16)),

                    // Recommended / Featured Section
                    if (educationState.featuredArticles.isNotEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: FadeInUp(
                            duration: const Duration(milliseconds: 600),
                            child: EducationFeaturedCard(
                              article: educationState.featuredArticles.first,
                              onTap: () {
                                context.push(
                                  '/education/detail',
                                  extra: educationState.featuredArticles.first,
                                );
                              },
                            ),
                          ),
                        ),
                      ),

                    // "Sedang Tren" Section Header
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(24.w, 32.h, 24.w, 16.h),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  l10n.trendingNow,
                                  style: AppTextStyles.heading2.copyWith(
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  l10n.trendingSubtitle,
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 12.sp,
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Row(
                                children: [
                                  Text(
                                    l10n.viewAll,
                                    style: TextStyle(
                                      color: const Color(0xFFC5A352),
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    color: const Color(0xFFC5A352),
                                    size: 16.sp,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Articles List
                    if (educationState.articles.isEmpty)
                      SliverFillRemaining(
                        child: Center(child: Text(l10n.noArticlesFound)),
                      )
                    else
                      SliverPadding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            return FadeInUp(
                              delay: Duration(milliseconds: index * 50),
                              child: EducationArticleCard(
                                article: educationState.articles[index],
                                isDark: isDark,
                                onTap: () {
                                  context.push(
                                    '/education/detail',
                                    extra: educationState.articles[index],
                                  );
                                },
                              ),
                            );
                          }, childCount: educationState.articles.length),
                        ),
                      ),

                    const SliverToBoxAdapter(child: SizedBox(height: 100)),
                  ],
                ),
              ),
      ),
    );
  }
}
