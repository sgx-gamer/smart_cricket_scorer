/// Synchronization lifecycle state for every syncable local record.
/// Source: API & Synchronization spec — Sync Indicators / Queue Status.
enum SyncStatus {
  pending,
  syncing,
  synced,
  failed,
  conflict,
}

extension SyncStatusX on SyncStatus {
  String get label {
    switch (this) {
      case SyncStatus.pending:
        return 'Pending';
      case SyncStatus.syncing:
        return 'Syncing';
      case SyncStatus.synced:
        return 'Synced';
      case SyncStatus.failed:
        return 'Failed';
      case SyncStatus.conflict:
        return 'Conflict';
    }
  }
}
