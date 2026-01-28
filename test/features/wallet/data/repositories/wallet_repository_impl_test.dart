import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:goldku_app/features/wallet/data/repositories/wallet_repository_impl.dart';
import '../../../../helpers/test_mocks.dart';

void main() {
  late WalletRepositoryImpl repository;
  late MockFirebaseFirestore mockFirestore;
  late MockFirebaseAuth mockAuth;
  late MockUser mockUser;
  late MockTransaction mockTransaction;

  late MockCollectionReference mockWalletsRef;
  late MockCollectionReference mockUsersRef;
  late MockCollectionReference mockTransactionsRef;

  late MockDocumentReference mockSenderWalletRef;
  late MockDocumentReference mockDestWalletRef;
  late MockDocumentReference mockDestUserRef;
  late MockDocumentReference mockSenderTxRef;
  late MockDocumentReference mockDestTxRef;

  late MockDocumentSnapshot mockSenderWalletSnap;
  late MockDocumentSnapshot mockDestWalletSnap;
  late MockDocumentSnapshot mockDestUserSnap;

  setUpAll(() {
    registerFallbackValue(FakeTransaction());
    registerFallbackValue(MockDocumentReference());
    registerFallbackValue(FakeSetOptions());
    registerFallbackValue(Duration.zero);
    registerFallbackValue(<String, dynamic>{});

    // Register the exact handler type used in runTransaction<void>
    registerFallbackValue((Transaction tx) async {});
  });

  setUp(() {
    mockFirestore = MockFirebaseFirestore();
    mockAuth = MockFirebaseAuth();
    mockUser = MockUser();
    mockTransaction = MockTransaction();

    mockWalletsRef = MockCollectionReference();
    mockUsersRef = MockCollectionReference();
    mockTransactionsRef = MockCollectionReference();

    mockSenderWalletRef = MockDocumentReference();
    mockDestWalletRef = MockDocumentReference();
    mockDestUserRef = MockDocumentReference();
    mockSenderTxRef = MockDocumentReference();
    mockDestTxRef = MockDocumentReference();

    mockSenderWalletSnap = MockDocumentSnapshot();
    mockDestWalletSnap = MockDocumentSnapshot();
    mockDestUserSnap = MockDocumentSnapshot();

    repository = WalletRepositoryImpl(firestore: mockFirestore, auth: mockAuth);

    // Context stubs
    when(() => mockAuth.currentUser).thenReturn(mockUser);
    when(() => mockUser.uid).thenReturn('sender_uid');

    // Collection stubs
    when(() => mockFirestore.collection('wallets')).thenReturn(mockWalletsRef);
    when(() => mockFirestore.collection('users')).thenReturn(mockUsersRef);
    when(
      () => mockFirestore.collection('transactions'),
    ).thenReturn(mockTransactionsRef);

    // Document stubs
    when(
      () => mockWalletsRef.doc('sender_uid'),
    ).thenReturn(mockSenderWalletRef);
    when(() => mockWalletsRef.doc('dest_uid')).thenReturn(mockDestWalletRef);
    when(() => mockUsersRef.doc('dest_uid')).thenReturn(mockDestUserRef);

    // Transactions doc counter for sequential calls
    final txRefs = [mockSenderTxRef, mockDestTxRef];
    var txCounter = 0;
    when(
      () => mockTransactionsRef.doc(),
    ).thenAnswer((_) => txRefs[txCounter++ % 2]);

    when(() => mockSenderTxRef.id).thenReturn('tx_sender_id');
    when(() => mockDestTxRef.id).thenReturn('tx_dest_id');

    // Transaction generic method stubs
    when(
      () => mockTransaction.update(any(), any()),
    ).thenReturn(mockTransaction);
    when(
      () => mockTransaction.set<Map<String, dynamic>>(any(), any()),
    ).thenReturn(mockTransaction);
    when(
      () => mockTransaction.set<Map<String, dynamic>>(any(), any(), any()),
    ).thenReturn(mockTransaction);
    when(() => mockTransaction.delete(any())).thenReturn(mockTransaction);

    when(() => mockTransaction.get<Map<String, dynamic>>(any())).thenAnswer((
      inv,
    ) async {
      final ref = inv.positionalArguments[0];
      if (ref == mockSenderWalletRef) return mockSenderWalletSnap;
      if (ref == mockDestWalletRef) return mockDestWalletSnap;
      if (ref == mockDestUserRef) return mockDestUserSnap;
      return mockDestUserSnap;
    });

    // Idempotency sub-path
    final mockQuery = MockQuery();
    when(
      () =>
          mockTransactionsRef.where(any(), isEqualTo: any(named: 'isEqualTo')),
    ).thenReturn(mockQuery);
    when(
      () => mockQuery.where(any(), isEqualTo: any(named: 'isEqualTo')),
    ).thenReturn(mockQuery);
    when(() => mockQuery.limit(any())).thenReturn(mockQuery);
    when(() => mockQuery.get()).thenAnswer((_) async => FakeQuerySnapshot());
  });

  group('WalletRepositoryImpl - Transfer', () {
    test('should transfer successfully when valid', () async {
      const amount = 50000;
      const destUid = 'dest_uid';

      // 1. Initial existence checks (outside transaction)
      when(
        () => mockDestUserRef.get(),
      ).thenAnswer((_) async => mockDestUserSnap);
      when(() => mockDestUserSnap.exists).thenReturn(true);

      // 2. Mock exactly how runTransaction is called
      // We must match Future<void> Function(Transaction) and the runTransaction<void> call.
      when(
        () => mockFirestore.runTransaction<void>(
          any<TransactionHandler<void>>(),
          timeout: any(named: 'timeout'),
          maxAttempts: any(named: 'maxAttempts'),
        ),
      ).thenAnswer((invocation) async {
        final handler =
            invocation.positionalArguments[0] as TransactionHandler<void>;
        await handler(mockTransaction);
        return;
      });

      // 3. Inside transaction data
      when(() => mockSenderWalletSnap.exists).thenReturn(true);
      when(() => mockSenderWalletSnap.data()).thenReturn({'balance': 100000});
      when(() => mockDestWalletSnap.exists).thenReturn(true);
      when(() => mockDestUserSnap.exists).thenReturn(true);

      // Act
      final result = await repository.transfer(amount, destUid);

      // Assert
      expect(result, 'tx_sender_id');
      verify(
        () => mockTransaction.update(mockSenderWalletRef, any()),
      ).called(1);
      verify(() => mockTransaction.update(mockDestWalletRef, any())).called(1);
    });

    test('should throw exception if destination user does not exist', () async {
      const destUid = 'dest_uid';

      when(
        () => mockDestUserRef.get(),
      ).thenAnswer((_) async => mockDestUserSnap);
      when(() => mockDestUserSnap.exists).thenReturn(false);

      expect(
        () => repository.transfer(50000, destUid),
        throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'message',
            contains('Destination user not found'),
          ),
        ),
      );
    });
  });
}
