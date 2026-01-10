import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../viewmodels/education_viewmodel.dart';
import '../widgets/education_article_card.dart';
import '../widgets/education_category_filter.dart';
import '../widgets/education_featured_card.dart';

class EducationView extends ConsumerWidget {
  const EducationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final educationState = ref.watch(educationViewModelProvider);
    final viewModel = ref.read(educationViewModelProvider.notifier);

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.backgroundDark
          : const Color(0xFFF9FAFB),
      body: SafeArea(
        child: educationState.when(
          data: (state) {
            return RefreshIndicator(
              onRefresh: viewModel.refresh,
              color: const Color(0xFFC5A352),
              child: CustomScrollView(
                slivers: [
                  // Search Bar at Top
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 24.h),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF1E1E1E)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(30.r),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedSearch01,
                              color: const Color(0xFFC5A352),
                              size: 20.sp,
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                l10n.educationSearchHint,
                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 20.h,
                              color: Colors.grey[200],
                              margin: EdgeInsets.symmetric(horizontal: 12.w),
                            ),
                            HugeIcon(
                              icon: HugeIcons.strokeRoundedFilter,
                              color: Colors.grey[400]!,
                              size: 18.sp,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Category Filter
                  SliverToBoxAdapter(
                    child: FadeIn(
                      duration: const Duration(milliseconds: 600),
                      child: EducationCategoryFilter(
                        selectedCategory: state.selectedCategory,
                        onCategorySelected: viewModel.filterByCategory,
                        isDark: isDark,
                      ),
                    ),
                  ),

                  const SliverToBoxAdapter(child: SizedBox(height: 24)),

                  // Recommended / Featured Section
                  if (state.featuredArticles.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 24.w),
                        child: FadeInUp(
                          duration: const Duration(milliseconds: 600),
                          child: EducationFeaturedCard(
                            article: state.featuredArticles.first,
                            onTap: () {
                              context.push(
                                '/education/detail',
                                extra: state.featuredArticles.first,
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
                  if (state.articles.isEmpty)
                    SliverFillRemaining(
                      child: Center(child: Text(l10n.noArticlesFound)),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate((context, index) {
                          return FadeInUp(
                            delay: Duration(milliseconds: index * 50),
                            child: EducationArticleCard(
                              article: state.articles[index],
                              isDark: isDark,
                              onTap: () {
                                context.push(
                                  '/education/detail',
                                  extra: state.articles[index],
                                );
                              },
                            ),
                          );
                        }, childCount: state.articles.length),
                      ),
                    ),

                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(child: Text('Error: $error')),
        ),
      ),
    );
  }
}
