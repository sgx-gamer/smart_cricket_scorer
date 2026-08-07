import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../constants/storage_constants.dart';

/// Opens and owns the single Isar instance for the application.
///
/// [schemas] is intentionally empty in Phase 0 — every feature phase
/// appends its generated schema (e.g. `UserIsarModelSchema`) to this
/// list when it introduces its first collection. This file's `open()`
/// method itself never changes; only the schema list grows.
///
/// NOTE: `path_provider` is required here to resolve the on-device
/// storage directory. It is listed as a Phase 0 dependency (not a
/// later "feature-specific" one) because the database bootstrap itself
/// — core infrastructure every feature depends on — cannot function
/// without it. Flagging this explicitly since it wasn't in the
/// originally approved Phase 0 minimal list; confirm before running
/// `flutter pub get`, or tell me to stub storage differently.
class IsarService {
  IsarService._();
  static final IsarService instance = IsarService._();

  Isar? _isar;

  Isar get isar {
    final db = _isar;
    if (db == null) {
      throw StateError(
        'Isar has not been opened yet. Call IsarService.instance.open() '
        'during app bootstrap before accessing IsarService.instance.isar.',
      );
    }
    return db;
  }

  /// Full list of Isar collection schemas. Empty until Phase 1 adds
  /// the first collection (`User`).
  static const List<CollectionSchema<dynamic>> schemas = <CollectionSchema<dynamic>>[
    // Phase 1: UserIsarModelSchema,
    // Phase 2: TeamIsarModelSchema,
    // Phase 3: PlayerIsarModelSchema,
    // Phase 4: GroundIsarModelSchema,
    // Phase 5: TournamentIsarModelSchema,
    // Phase 6: MatchIsarModelSchema,
    // Phase 7: InningsIsarModelSchema, OverIsarModelSchema, BallIsarModelSchema,
    // Phase 8: StatisticsIsarModelSchema,
    // Phase 9: ReportIsarModelSchema,
    // Phase 10: SettingsIsarModelSchema, NotificationIsarModelSchema,
    // Phase 11: BackupIsarModelSchema, SyncQueueIsarModelSchema,
  ];

  Future<Isar> open() async {
    if (_isar != null) return _isar!;

    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open(
      schemas,
      directory: dir.path,
      name: StorageConstants.isarDbName,
      inspector: true,
    );
    return _isar!;
  }

  Future<void> close() async {
    await _isar?.close();
    _isar = null;
  }
}
