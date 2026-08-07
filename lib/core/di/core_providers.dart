import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';

import '../database/isar_service.dart';
import '../services/device_info_service.dart';

/// Central registry of core-layer Riverpod providers.
///
/// Feature-level DI (repository providers, use-case providers) lives
/// inside each feature's own `presentation/providers` folder and
/// depends on these core providers — never the other way around.

/// Exposes the opened [Isar] instance. Must only be read after
/// `IsarService.instance.open()` has completed during app bootstrap
/// (see `main.dart`), which is guaranteed by [isarInitProvider].
final isarProvider = Provider<Isar>((ref) {
  return IsarService.instance.isar;
});

/// Async provider that performs the actual Isar open — awaited once
/// in `main.dart` before `runApp`, and also safe to watch from a
/// `FutureProvider`-consuming splash screen if init needs to be
/// re-observed.
final isarInitProvider = FutureProvider<Isar>((ref) async {
  return IsarService.instance.open();
});

final deviceIdProvider = Provider<String>((ref) {
  return DeviceInfoService.instance.deviceId;
});
