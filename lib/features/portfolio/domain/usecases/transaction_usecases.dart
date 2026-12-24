import '../../../../core/utils/pagination_result.dart';
import '../repositories/gold_repository.dart';

class GetTransactionsPaginatedUseCase {
  final GoldRepository repository;
  GetTransactionsPaginatedUseCase(this.repository);

  Future<PaginationResult<TransactionEntity>> execute(
    String userId, {
    int limit = 20,
    Object? lastDocument,
  }) {
    return repository.getTransactionsPaginated(
      userId,
      limit: limit,
      lastDocument: lastDocument,
    );
  }
}
