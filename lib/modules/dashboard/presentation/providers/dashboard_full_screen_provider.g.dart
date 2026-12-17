// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_full_screen_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// A dashboard shown full screen: no app bar, no bottom bar, no system bars.

@ProviderFor(DashboardFullScreen)
final dashboardFullScreenProvider = DashboardFullScreenProvider._();

/// A dashboard shown full screen: no app bar, no bottom bar, no system bars.
final class DashboardFullScreenProvider
    extends $NotifierProvider<DashboardFullScreen, bool> {
  /// A dashboard shown full screen: no app bar, no bottom bar, no system bars.
  DashboardFullScreenProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dashboardFullScreenProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dashboardFullScreenHash();

  @$internal
  @override
  DashboardFullScreen create() => DashboardFullScreen();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$dashboardFullScreenHash() =>
    r'2e7bad77e45b271d45823a6dbb5c4817acbe6c75';

/// A dashboard shown full screen: no app bar, no bottom bar, no system bars.

abstract class _$DashboardFullScreen extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
