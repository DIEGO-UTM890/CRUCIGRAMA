// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$connectivityStatusHash() =>
    r'7e86e33e4d8babda12f7b1cc00e765b9c79f48be';

/// A provider for the connectivity status.
///
/// Copied from [connectivityStatus].
@ProviderFor(connectivityStatus)
final connectivityStatusProvider =
    AutoDisposeStreamProvider<ConnectivityResult>.internal(
      connectivityStatus,
      name: r'connectivityStatusProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$connectivityStatusHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConnectivityStatusRef =
    AutoDisposeStreamProviderRef<ConnectivityResult>;
String _$localWordListHash() => r'2cf2df3ba746b7006706f5d8c1ab67bb77f43b85';

/// A provider for the wordlist from the local asset.
///
/// Copied from [localWordList].
@ProviderFor(localWordList)
final localWordListProvider =
    AutoDisposeFutureProvider<BuiltSet<String>>.internal(
      localWordList,
      name: r'localWordListProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$localWordListHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef LocalWordListRef = AutoDisposeFutureProviderRef<BuiltSet<String>>;
String _$studentWordListHash() => r'7059cc2f1b3fbe088174672d129fc5f42bc91bf6';

/// A provider for the wordlist from the Supabase database.
///
/// Copied from [studentWordList].
@ProviderFor(studentWordList)
final studentWordListProvider =
    AutoDisposeFutureProvider<BuiltSet<String>>.internal(
      studentWordList,
      name: r'studentWordListProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$studentWordListHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StudentWordListRef = AutoDisposeFutureProviderRef<BuiltSet<String>>;
String _$wordListHash() => r'bb393424171f41dec532244e9030fcff097aeba3';

/// A provider for the wordlist to use when generating the crossword.
///
/// Copied from [wordList].
@ProviderFor(wordList)
final wordListProvider = AutoDisposeFutureProvider<BuiltSet<String>>.internal(
  wordList,
  name: r'wordListProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$wordListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WordListRef = AutoDisposeFutureProviderRef<BuiltSet<String>>;
String _$workQueueHash() => r'297192935b85a20243519048088822c6ff30dbac';

/// See also [workQueue].
@ProviderFor(workQueue)
final workQueueProvider = AutoDisposeStreamProvider<model.WorkQueue>.internal(
  workQueue,
  name: r'workQueueProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$workQueueHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WorkQueueRef = AutoDisposeStreamProviderRef<model.WorkQueue>;
String _$currentCrosswordSourceHash() =>
    r'12707ec6bad3340ff6686ee2e9603100f393d0e3';

/// See also [CurrentCrosswordSource].
@ProviderFor(CurrentCrosswordSource)
final currentCrosswordSourceProvider =
    AutoDisposeNotifierProvider<
      CurrentCrosswordSource,
      CrosswordSource
    >.internal(
      CurrentCrosswordSource.new,
      name: r'currentCrosswordSourceProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$currentCrosswordSourceHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$CurrentCrosswordSource = AutoDisposeNotifier<CrosswordSource>;
String _$sizeHash() => r'e551985965bf4119e8d90c0e8aa4f4d68a555b73';

/// A provider that holds the current size of the crossword to generate.
///
/// Copied from [Size].
@ProviderFor(Size)
final sizeProvider = NotifierProvider<Size, CrosswordSize>.internal(
  Size.new,
  name: r'sizeProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$sizeHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Size = Notifier<CrosswordSize>;
String _$puzzleHash() => r'dddad218b4318b008af2db67dd0ff284bcef3231';

/// See also [Puzzle].
@ProviderFor(Puzzle)
final puzzleProvider =
    AutoDisposeNotifierProvider<Puzzle, model.CrosswordPuzzleGame>.internal(
      Puzzle.new,
      name: r'puzzleProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$puzzleHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$Puzzle = AutoDisposeNotifier<model.CrosswordPuzzleGame>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
