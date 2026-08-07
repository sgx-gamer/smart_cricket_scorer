import '../enums/sync_status.dart';

/// Field contract every Isar `@collection` model must implement, per
/// Database Schema doc — "Common Fields (Available in Every
/// Collection)".
///
/// This is intentionally a plain Dart mixin with NO Isar annotations,
/// because Isar's `@collection`/`@Index`/`@Enumerated` annotations must
/// live on the concrete generated class itself, not on a shared mixin,
/// for `isar_generator` to pick them up correctly. Each feature's
/// concrete model (e.g. `UserIsarModel`, `TeamIsarModel`) applies this
/// mixin for compile-time field parity, then re-declares Isar-specific
/// annotations (`@Index()`, `@Enumerated(EnumType.name)`, etc.) locally.
///
/// Example (added in Phase 1):
/// ```dart
/// @collection
/// class UserIsarModel with SyncableEntity {
///   Id isarId = Isar.autoIncrement;
///
///   @override
///   @Index(unique: true)
///   late String uuid;
///   ...
/// }
/// ```
mixin SyncableEntity {
  /// Permanent UUID — the cross-feature relationship identifier.
  /// Never reference another entity by Isar's local auto-increment id.
  late String uuid;

  late DateTime createdAt;
  late DateTime updatedAt;
  DateTime? deletedAt;

  /// Soft delete flag — historical records are never physically deleted
  /// (Security Rules: "Never physically delete match history").
  bool isDeleted = false;

  SyncStatus syncStatus = SyncStatus.pending;

  int syncVersion = 0;

  String? createdBy;
  String? updatedBy;
  String? deviceId;
}
