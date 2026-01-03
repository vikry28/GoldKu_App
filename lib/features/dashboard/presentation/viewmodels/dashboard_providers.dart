import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../../data/repositories/dashboard_repository_impl.dart';
import '../../domain/usecases/get_gold_investment_usecase.dart';

part 'dashboard_providers.g.dart';

@riverpod
DashboardRepository dashboardRepository(Ref ref) {
  return DashboardRepositoryImpl();
}

@riverpod
GetGoldInvestmentUseCase getGoldInvestmentUseCase(Ref ref) {
  final repository = ref.watch(dashboardRepositoryProvider);
  return GetGoldInvestmentUseCase(repository);
}
