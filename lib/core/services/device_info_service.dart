import 'package:uuid/uuid.dart';

/// Resolves and caches a stable per-install device identifier used to
/// populate the `deviceId` field on every [SyncableEntity].
///
/// Phase 0 implementation generates and holds an in-memory UUID for the
/// current app session. Phase 1 (Authentication) will persist this
/// value via secure storage so it survives app restarts and can be
/// listed in the user's "trusted devices" per the Authentication spec.
class DeviceInfoService {
  DeviceInfoService._();
  static final DeviceInfoService instance = DeviceInfoService._();

  static const _uuid = Uuid();
  String? _cachedDeviceId;

  /// Returns a stable device id for this session. Persistence across
  /// restarts is added in Phase 1 once secure storage is wired in.
  String get deviceId {
    return _cachedDeviceId ??= _uuid.v4();
  }
}
