import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/buy_gold_repository_impl.dart';
import '../../domain/repositories/buy_gold_repository.dart';
import '../../domain/usecases/buy_gold_usecase.dart';

part 'buy_gold_di.g.dart';

@riverpod
BuyGoldRepository buyGoldRepository(Ref ref) {
  return BuyGoldRepositoryImpl(FirebaseFirestore.instance);
}

@riverpod
BuyGoldUseCase buyGoldUseCase(Ref ref) {
  final repository = ref.watch(buyGoldRepositoryProvider);
  return BuyGoldUseCase(repository);
}
