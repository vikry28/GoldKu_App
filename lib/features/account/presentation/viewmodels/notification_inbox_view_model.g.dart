// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_inbox_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NotificationInboxViewModel)
final notificationInboxViewModelProvider =
    NotificationInboxViewModelProvider._();

final class NotificationInboxViewModelProvider
    extends
        $StreamNotifierProvider<
          NotificationInboxViewModel,
          List<NotificationEntity>
        > {
  NotificationInboxViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationInboxViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationInboxViewModelHash();

  @$internal
  @override
  NotificationInboxViewModel create() => NotificationInboxViewModel();
}

String _$notificationInboxViewModelHash() =>
    r'1de993fb1c0fb36889793ace61752e6f795808ed';

abstract class _$NotificationInboxViewModel
    extends $StreamNotifier<List<NotificationEntity>> {
  Stream<List<NotificationEntity>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<NotificationEntity>>,
              List<NotificationEntity>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<NotificationEntity>>,
                List<NotificationEntity>
              >,
              AsyncValue<List<NotificationEntity>>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(unreadNotificationsCount)
final unreadNotificationsCountProvider = UnreadNotificationsCountProvider._();

final class UnreadNotificationsCountProvider
    extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  UnreadNotificationsCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadNotificationsCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadNotificationsCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadNotificationsCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadNotificationsCountHash() =>
    r'e60dc20ea89f556928ee42bc59197473a84e6ae6';
