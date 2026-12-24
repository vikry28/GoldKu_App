import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/repositories/gold_repository.dart';
import '../../data/repositories/firebase_gold_repository.dart';
import '../../domain/usecases/transaction_usecases.dart';
import '../../domain/usecases/portfolio_usecases.dart';

part 'portfolio_di.g.dart';

@riverpod
GoldRepository goldRepository(Ref ref) {
  return FirebaseGoldRepository();
}

@riverpod
GetTransactionsPaginatedUseCase getTransactionsPaginatedUseCase(Ref ref) {
  final repository = ref.watch(goldRepositoryProvider);
  return GetTransactionsPaginatedUseCase(repository);
}

@riverpod
ExportReportUseCase exportReportUseCase(Ref ref) {
  return ExportReportUseCase();
}
