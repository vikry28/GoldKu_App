// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_di.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(firestore)
final firestoreProvider = FirestoreProvider._();

final class FirestoreProvider
    extends
        $FunctionalProvider<
          FirebaseFirestore,
          FirebaseFirestore,
          FirebaseFirestore
        >
    with $Provider<FirebaseFirestore> {
  FirestoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'firestoreProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$firestoreHash();

  @$internal
  @override
  $ProviderElement<FirebaseFirestore> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  FirebaseFirestore create(Ref ref) {
    return firestore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FirebaseFirestore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FirebaseFirestore>(value),
    );
  }
}

String _$firestoreHash() => r'0e25e335c5657f593fc1baf3d9fd026e70bca7fa';

@ProviderFor(accountRemoteDataSource)
final accountRemoteDataSourceProvider = AccountRemoteDataSourceProvider._();

final class AccountRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AccountRemoteDataSource,
          AccountRemoteDataSource,
          AccountRemoteDataSource
        >
    with $Provider<AccountRemoteDataSource> {
  AccountRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountRemoteDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AccountRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountRemoteDataSource create(Ref ref) {
    return accountRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountRemoteDataSource>(value),
    );
  }
}

String _$accountRemoteDataSourceHash() =>
    r'4a4c507b297df1dab3f7e904caa8fcd6023e3087';

@ProviderFor(accountRepository)
final accountRepositoryProvider = AccountRepositoryProvider._();

final class AccountRepositoryProvider
    extends
        $FunctionalProvider<
          AccountRepository,
          AccountRepository,
          AccountRepository
        >
    with $Provider<AccountRepository> {
  AccountRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'accountRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$accountRepositoryHash();

  @$internal
  @override
  $ProviderElement<AccountRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AccountRepository create(Ref ref) {
    return accountRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AccountRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AccountRepository>(value),
    );
  }
}

String _$accountRepositoryHash() => r'eeeaa3b5312ebfcf523510110a981a865958ff5b';

@ProviderFor(getUserProfileUseCase)
final getUserProfileUseCaseProvider = GetUserProfileUseCaseProvider._();

final class GetUserProfileUseCaseProvider
    extends
        $FunctionalProvider<
          GetUserProfileUseCase,
          GetUserProfileUseCase,
          GetUserProfileUseCase
        >
    with $Provider<GetUserProfileUseCase> {
  GetUserProfileUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getUserProfileUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getUserProfileUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetUserProfileUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetUserProfileUseCase create(Ref ref) {
    return getUserProfileUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetUserProfileUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetUserProfileUseCase>(value),
    );
  }
}

String _$getUserProfileUseCaseHash() =>
    r'84297b0eca4fb161f37364e5b3f56ec98a02ec54';

@ProviderFor(updateUserProfileUseCase)
final updateUserProfileUseCaseProvider = UpdateUserProfileUseCaseProvider._();

final class UpdateUserProfileUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateUserProfileUseCase,
          UpdateUserProfileUseCase,
          UpdateUserProfileUseCase
        >
    with $Provider<UpdateUserProfileUseCase> {
  UpdateUserProfileUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateUserProfileUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateUserProfileUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateUserProfileUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateUserProfileUseCase create(Ref ref) {
    return updateUserProfileUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateUserProfileUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateUserProfileUseCase>(value),
    );
  }
}

String _$updateUserProfileUseCaseHash() =>
    r'60145e4ab747a05d60b924f894fc3e715e2151f7';

@ProviderFor(deleteAccountUseCase)
final deleteAccountUseCaseProvider = DeleteAccountUseCaseProvider._();

final class DeleteAccountUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteAccountUseCase,
          DeleteAccountUseCase,
          DeleteAccountUseCase
        >
    with $Provider<DeleteAccountUseCase> {
  DeleteAccountUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteAccountUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteAccountUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteAccountUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteAccountUseCase create(Ref ref) {
    return deleteAccountUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteAccountUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteAccountUseCase>(value),
    );
  }
}

String _$deleteAccountUseCaseHash() =>
    r'611590ec57a31c9fb89010937319cf064d1513ca';

@ProviderFor(uploadProfilePhotoUseCase)
final uploadProfilePhotoUseCaseProvider = UploadProfilePhotoUseCaseProvider._();

final class UploadProfilePhotoUseCaseProvider
    extends
        $FunctionalProvider<
          UploadProfilePhotoUseCase,
          UploadProfilePhotoUseCase,
          UploadProfilePhotoUseCase
        >
    with $Provider<UploadProfilePhotoUseCase> {
  UploadProfilePhotoUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uploadProfilePhotoUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uploadProfilePhotoUseCaseHash();

  @$internal
  @override
  $ProviderElement<UploadProfilePhotoUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UploadProfilePhotoUseCase create(Ref ref) {
    return uploadProfilePhotoUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UploadProfilePhotoUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UploadProfilePhotoUseCase>(value),
    );
  }
}

String _$uploadProfilePhotoUseCaseHash() =>
    r'0d9c0245c20113103b1eb43f70bab5cc3d1320de';

@ProviderFor(deleteProfilePhotoUseCase)
final deleteProfilePhotoUseCaseProvider = DeleteProfilePhotoUseCaseProvider._();

final class DeleteProfilePhotoUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteProfilePhotoUseCase,
          DeleteProfilePhotoUseCase,
          DeleteProfilePhotoUseCase
        >
    with $Provider<DeleteProfilePhotoUseCase> {
  DeleteProfilePhotoUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteProfilePhotoUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteProfilePhotoUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteProfilePhotoUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteProfilePhotoUseCase create(Ref ref) {
    return deleteProfilePhotoUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteProfilePhotoUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteProfilePhotoUseCase>(value),
    );
  }
}

String _$deleteProfilePhotoUseCaseHash() =>
    r'efc97767de25b9e7cfb7be85155066b11ed45b49';

@ProviderFor(notificationRepository)
final notificationRepositoryProvider = NotificationRepositoryProvider._();

final class NotificationRepositoryProvider
    extends
        $FunctionalProvider<
          NotificationRepository,
          NotificationRepository,
          NotificationRepository
        >
    with $Provider<NotificationRepository> {
  NotificationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationRepositoryHash();

  @$internal
  @override
  $ProviderElement<NotificationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NotificationRepository create(Ref ref) {
    return notificationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NotificationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NotificationRepository>(value),
    );
  }
}

String _$notificationRepositoryHash() =>
    r'57a80a041b98d6fc6677c63a6e8d7523d3fa0184';

@ProviderFor(watchNotificationsUseCase)
final watchNotificationsUseCaseProvider = WatchNotificationsUseCaseProvider._();

final class WatchNotificationsUseCaseProvider
    extends
        $FunctionalProvider<
          WatchNotificationsUseCase,
          WatchNotificationsUseCase,
          WatchNotificationsUseCase
        >
    with $Provider<WatchNotificationsUseCase> {
  WatchNotificationsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'watchNotificationsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$watchNotificationsUseCaseHash();

  @$internal
  @override
  $ProviderElement<WatchNotificationsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  WatchNotificationsUseCase create(Ref ref) {
    return watchNotificationsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(WatchNotificationsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<WatchNotificationsUseCase>(value),
    );
  }
}

String _$watchNotificationsUseCaseHash() =>
    r'c5e3c48d8cb88438ca12cb57d400bbe664961b59';

@ProviderFor(getNotificationsPaginatedUseCase)
final getNotificationsPaginatedUseCaseProvider =
    GetNotificationsPaginatedUseCaseProvider._();

final class GetNotificationsPaginatedUseCaseProvider
    extends
        $FunctionalProvider<
          GetNotificationsPaginatedUseCase,
          GetNotificationsPaginatedUseCase,
          GetNotificationsPaginatedUseCase
        >
    with $Provider<GetNotificationsPaginatedUseCase> {
  GetNotificationsPaginatedUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getNotificationsPaginatedUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getNotificationsPaginatedUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetNotificationsPaginatedUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetNotificationsPaginatedUseCase create(Ref ref) {
    return getNotificationsPaginatedUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetNotificationsPaginatedUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetNotificationsPaginatedUseCase>(
        value,
      ),
    );
  }
}

String _$getNotificationsPaginatedUseCaseHash() =>
    r'bf9ee750906a50dd681f5c61ec1a76f3dc39f17a';

@ProviderFor(markAsReadUseCase)
final markAsReadUseCaseProvider = MarkAsReadUseCaseProvider._();

final class MarkAsReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkAsReadUseCase,
          MarkAsReadUseCase,
          MarkAsReadUseCase
        >
    with $Provider<MarkAsReadUseCase> {
  MarkAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAsReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkAsReadUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAsReadUseCase create(Ref ref) {
    return markAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAsReadUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAsReadUseCase>(value),
    );
  }
}

String _$markAsReadUseCaseHash() => r'1115e5ca1633ea02e8b117e747d076b62061c091';

@ProviderFor(markAllAsReadUseCase)
final markAllAsReadUseCaseProvider = MarkAllAsReadUseCaseProvider._();

final class MarkAllAsReadUseCaseProvider
    extends
        $FunctionalProvider<
          MarkAllAsReadUseCase,
          MarkAllAsReadUseCase,
          MarkAllAsReadUseCase
        >
    with $Provider<MarkAllAsReadUseCase> {
  MarkAllAsReadUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'markAllAsReadUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$markAllAsReadUseCaseHash();

  @$internal
  @override
  $ProviderElement<MarkAllAsReadUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MarkAllAsReadUseCase create(Ref ref) {
    return markAllAsReadUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MarkAllAsReadUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MarkAllAsReadUseCase>(value),
    );
  }
}

String _$markAllAsReadUseCaseHash() =>
    r'99e341413084d536b7e0400f6a91e0c4347cb191';

@ProviderFor(deleteNotificationUseCase)
final deleteNotificationUseCaseProvider = DeleteNotificationUseCaseProvider._();

final class DeleteNotificationUseCaseProvider
    extends
        $FunctionalProvider<
          DeleteNotificationUseCase,
          DeleteNotificationUseCase,
          DeleteNotificationUseCase
        >
    with $Provider<DeleteNotificationUseCase> {
  DeleteNotificationUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deleteNotificationUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deleteNotificationUseCaseHash();

  @$internal
  @override
  $ProviderElement<DeleteNotificationUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeleteNotificationUseCase create(Ref ref) {
    return deleteNotificationUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeleteNotificationUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeleteNotificationUseCase>(value),
    );
  }
}

String _$deleteNotificationUseCaseHash() =>
    r'476cb2747d3222508e06f944d299e1fd3a85a006';

@ProviderFor(addNotificationUseCase)
final addNotificationUseCaseProvider = AddNotificationUseCaseProvider._();

final class AddNotificationUseCaseProvider
    extends
        $FunctionalProvider<
          AddNotificationUseCase,
          AddNotificationUseCase,
          AddNotificationUseCase
        >
    with $Provider<AddNotificationUseCase> {
  AddNotificationUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addNotificationUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addNotificationUseCaseHash();

  @$internal
  @override
  $ProviderElement<AddNotificationUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AddNotificationUseCase create(Ref ref) {
    return addNotificationUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AddNotificationUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AddNotificationUseCase>(value),
    );
  }
}

String _$addNotificationUseCaseHash() =>
    r'0d78a955dd7805967dd0bf9133db74bac38bb768';
