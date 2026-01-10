import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/account_repository_impl.dart';
import '../../data/datasources/account_remote_data_source.dart';
import '../../domain/repositories/account_repository.dart';

part 'account_di.g.dart';

@riverpod
FirebaseFirestore firestore(Ref ref) {
  return FirebaseFirestore.instance;
}

@riverpod
AccountRemoteDataSource accountRemoteDataSource(Ref ref) {
  return AccountRemoteDataSourceImpl(ref.watch(firestoreProvider));
}

@riverpod
AccountRepository accountRepository(Ref ref) {
  return AccountRepositoryImpl(ref.watch(accountRemoteDataSourceProvider));
}
