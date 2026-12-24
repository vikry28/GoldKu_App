// ignore_for_file: subtype_of_sealed_class
import 'package:mocktail/mocktail.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:goldku_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:goldku_app/features/auth/domain/entities/user_entity.dart';
import 'package:goldku_app/features/account/domain/repositories/account_repository.dart';
import 'package:goldku_app/features/account/domain/repositories/notification_repository.dart';
import 'package:goldku_app/features/account/domain/usecases/account_usecases.dart';
import 'package:goldku_app/features/account/domain/usecases/notification_usecases.dart';
import 'package:goldku_app/features/buy_gold/domain/repositories/buy_gold_repository.dart';
import 'package:goldku_app/features/buy_gold/domain/usecases/buy_gold_usecase.dart';
import 'package:goldku_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:goldku_app/features/dashboard/domain/usecases/get_gold_investment_usecase.dart';
import 'package:goldku_app/features/portfolio/domain/repositories/gold_repository.dart';
import 'package:goldku_app/features/wallet/domain/repositories/wallet_repository.dart';
import 'package:goldku_app/features/wallet/domain/usecases/wallet_usecases.dart';
import 'package:goldku_app/features/education/domain/repositories/education_repository.dart';
import 'package:goldku_app/features/education/domain/usecases/education_usecases.dart';
import 'package:goldku_app/features/portfolio/domain/usecases/portfolio_usecases.dart';
import 'package:goldku_app/features/portfolio/data/services/gold_ai_service.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

// Repositories
class MockAuthRepository extends Mock implements AuthRepository {}

class MockAccountRepository extends Mock implements AccountRepository {}

class MockNotificationRepository extends Mock
    implements NotificationRepository {}

class MockBuyGoldRepository extends Mock implements BuyGoldRepository {}

class MockDashboardRepository extends Mock implements DashboardRepository {}

class MockGoldRepository extends Mock implements GoldRepository {}

class MockWalletRepository extends Mock implements WalletRepository {}

class MockEducationRepository extends Mock implements EducationRepository {}

// Use Cases
class MockAddNotificationUseCase extends Mock
    implements AddNotificationUseCase {}

class MockGetUserProfileUseCase extends Mock implements GetUserProfileUseCase {}

class MockBuyGoldUseCase extends Mock implements BuyGoldUseCase {}

class MockGetGoldInvestmentUseCase extends Mock
    implements GetGoldInvestmentUseCase {}

class MockGetBankAccountsUseCase extends Mock
    implements GetBankAccountsUseCase {}

class MockGetPaymentMethodsUseCase extends Mock
    implements GetPaymentMethodsUseCase {}

class MockWatchWalletBalanceUseCase extends Mock
    implements WatchWalletBalanceUseCase {}

class MockWatchArticlesUseCase extends Mock implements WatchArticlesUseCase {}

class MockWatchIsLikedUseCase extends Mock implements WatchIsLikedUseCase {}

class MockWatchIsSavedUseCase extends Mock implements WatchIsSavedUseCase {}

class MockToggleLikeUseCase extends Mock implements ToggleLikeUseCase {}

class MockToggleSaveUseCase extends Mock implements ToggleSaveUseCase {}

class MockExportReportUseCase extends Mock implements ExportReportUseCase {}

class MockTopUpWalletUseCase extends Mock implements TopUpWalletUseCase {}

class MockAddBankAccountUseCase extends Mock implements AddBankAccountUseCase {}

class MockVerifyBankAccountUseCase extends Mock
    implements VerifyBankAccountUseCase {}

class MockTransferWalletUseCase extends Mock implements TransferWalletUseCase {}

class MockWithdrawWalletUseCase extends Mock implements WithdrawWalletUseCase {}

class MockGoldAiService extends Mock implements GoldAiService {}

// Others
class MockFirebaseMessaging extends Mock implements FirebaseMessaging {}

class MockUserEntity extends Mock implements UserEntity {}

// Firebase
class MockFirebaseFirestore extends Mock implements FirebaseFirestore {}

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUser extends Mock implements User {}

class MockCollectionReference extends Mock
    implements CollectionReference<Map<String, dynamic>> {}

class MockDocumentReference extends Mock
    implements DocumentReference<Map<String, dynamic>> {}

class MockDocumentSnapshot extends Mock
    implements DocumentSnapshot<Map<String, dynamic>> {}

class MockQuerySnapshot extends Mock
    implements QuerySnapshot<Map<String, dynamic>> {}

class MockQueryDocumentSnapshot extends Mock
    implements QueryDocumentSnapshot<Map<String, dynamic>> {}

class FakeQuerySnapshot extends Fake
    implements QuerySnapshot<Map<String, dynamic>> {
  @override
  List<QueryDocumentSnapshot<Map<String, dynamic>>> get docs => [];
}

class MockTransaction extends Mock implements Transaction {}

class FakeTransaction extends Fake implements Transaction {}

class MockQuery extends Mock implements Query<Map<String, dynamic>> {}

class FakeFieldValue extends Fake implements FieldValue {}

class FakeSetOptions extends Fake implements SetOptions {}
