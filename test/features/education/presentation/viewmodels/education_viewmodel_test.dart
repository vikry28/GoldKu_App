import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goldku_app/features/education/domain/entities/education_article.dart';
import 'package:goldku_app/features/education/presentation/viewmodels/education_viewmodel.dart';
import 'package:goldku_app/features/education/presentation/viewmodels/education_di.dart';
import 'package:goldku_app/features/account/presentation/viewmodels/account_view_model.dart';
import 'package:goldku_app/features/account/presentation/state/account_state.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../helpers/test_mocks.dart';

void main() {
  late MockWatchArticlesUseCase mockWatchArticlesUseCase;

  setUp(() {
    mockWatchArticlesUseCase = MockWatchArticlesUseCase();
  });

  ProviderContainer createContainer({
    List<EducationArticle>? articles,
    Locale locale = const Locale('en'),
  }) {
    when(
      () => mockWatchArticlesUseCase.execute(),
    ).thenAnswer((_) => Stream.value(articles ?? []));

    final container = ProviderContainer(
      overrides: [
        watchArticlesUseCaseProvider.overrideWithValue(
          mockWatchArticlesUseCase,
        ),
        accountViewModelProvider.overrideWith(
          () => FakeAccountViewModel(locale),
        ),
      ],
    );

    return container;
  }

  group('EducationViewModel', () {
    final testArticles = [
      EducationArticle(
        id: '1',
        title: 'Investment Basics',
        description: 'Learn basics',
        content: 'Content 1',
        imageUrl: '',
        author: 'Author',
        authorRole: 'Expert',
        publishedAt: DateTime.now(),
        readingTimeMinutes: 5,
        readersCount: 100,
        category: EducationCategory.basics,
        isFeatured: true,
      ),
      EducationArticle(
        id: '2',
        title: 'Advanced Analysis',
        description: 'Analysis tips',
        content: 'Content 2',
        imageUrl: '',
        author: 'Author',
        authorRole: 'Expert',
        publishedAt: DateTime.now(),
        readingTimeMinutes: 10,
        readersCount: 200,
        category: EducationCategory.analysis,
      ),
    ];

    test('initial state should load articles and apply filters', () async {
      final container = createContainer(articles: testArticles);

      // Start listening to the viewmodel
      container.listen(educationViewModelProvider, (p, n) {});

      // Wait for data to flow through providers
      await Future.delayed(const Duration(milliseconds: 100));

      final state = container.read(educationViewModelProvider);

      expect(state.isLoading, false);
      expect(state.articles.length, 2);
      expect(state.featuredArticles.length, 1);
      expect(state.featuredArticles.first.id, '1');
    });

    test(
      'filterByCategory should update state with filtered articles',
      () async {
        final container = createContainer(articles: testArticles);
        container.listen(educationViewModelProvider, (p, n) {});
        await Future.delayed(const Duration(milliseconds: 100));

        final notifier = container.read(educationViewModelProvider.notifier);
        notifier.filterByCategory(EducationCategory.analysis);

        final state = container.read(educationViewModelProvider);
        expect(state.selectedCategory, EducationCategory.analysis);
        expect(state.articles.length, 1);
        expect(state.articles.first.id, '2');
      },
    );

    test('setSearchQuery should update state with matching articles', () async {
      final container = createContainer(articles: testArticles);
      container.listen(educationViewModelProvider, (p, n) {});
      await Future.delayed(const Duration(milliseconds: 100));

      final notifier = container.read(educationViewModelProvider.notifier);
      notifier.setSearchQuery('basics');

      final state = container.read(educationViewModelProvider);
      expect(state.searchQuery, 'basics');
      expect(state.articles.length, 1);
      expect(state.articles.first.id, '1');
    });

    test('refresh should invalidate stream', () async {
      final container = createContainer(articles: testArticles);
      container.listen(educationViewModelProvider, (p, n) {});
      await Future.delayed(const Duration(milliseconds: 100));

      final notifier = container.read(educationViewModelProvider.notifier);
      await notifier.refresh();

      verify(() => mockWatchArticlesUseCase.execute()).called(greaterThan(0));
    });
  });
}

class FakeAccountViewModel extends AccountViewModel {
  final Locale _locale;
  FakeAccountViewModel(this._locale);

  @override
  AccountState build() {
    return AccountState(
      locale: _locale,
      themeMode: ThemeMode.light,
      currency: 'USD',
    );
  }
}
