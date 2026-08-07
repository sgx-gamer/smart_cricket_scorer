/// Mixin giving any Riverpod Notifier a consistent `isBusy` flag helper
/// for wrapping async actions (submit, delete, sync) without every
/// feature re-inventing its own busy/loading boolean pattern.
mixin LoadingStateMixin {
  bool _isBusy = false;
  bool get isBusy => _isBusy;

  Future<T> runBusy<T>(Future<T> Function() action) async {
    _isBusy = true;
    try {
      return await action();
    } finally {
      _isBusy = false;
    }
  }
}
