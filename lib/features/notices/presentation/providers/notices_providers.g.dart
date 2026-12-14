// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          AsyncValue<SharedPreferences>,
          SharedPreferences,
          FutureOr<SharedPreferences>
        >
    with
        $FutureModifier<SharedPreferences>,
        $FutureProvider<SharedPreferences> {
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $FutureProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<SharedPreferences> create(Ref ref) {
    return sharedPreferences(ref);
  }
}

String _$sharedPreferencesHash() => r'106b441400813a2b4bba3261097e11e5688efb98';

@ProviderFor(readStateStorage)
final readStateStorageProvider = ReadStateStorageProvider._();

final class ReadStateStorageProvider
    extends
        $FunctionalProvider<
          AsyncValue<ReadStateStorage>,
          ReadStateStorage,
          FutureOr<ReadStateStorage>
        >
    with $FutureModifier<ReadStateStorage>, $FutureProvider<ReadStateStorage> {
  ReadStateStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readStateStorageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readStateStorageHash();

  @$internal
  @override
  $FutureProviderElement<ReadStateStorage> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ReadStateStorage> create(Ref ref) {
    return readStateStorage(ref);
  }
}

String _$readStateStorageHash() => r'4846831181ec1b97b15aff71f9767ec8de6053da';

/// The only place where presentation wires the data layer together.

@ProviderFor(noticesRepository)
final noticesRepositoryProvider = NoticesRepositoryProvider._();

/// The only place where presentation wires the data layer together.

final class NoticesRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<NoticesRepository>,
          NoticesRepository,
          FutureOr<NoticesRepository>
        >
    with
        $FutureModifier<NoticesRepository>,
        $FutureProvider<NoticesRepository> {
  /// The only place where presentation wires the data layer together.
  NoticesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<NoticesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NoticesRepository> create(Ref ref) {
    return noticesRepository(ref);
  }
}

String _$noticesRepositoryHash() => r'772c2de921a678baf655bd951da07cda1417bbf7';
