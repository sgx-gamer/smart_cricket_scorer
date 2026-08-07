import 'dart:async';

/// Mixin for any class (Notifier, controller, service) that owns
/// stream subscriptions and needs a single place to cancel them all,
/// preventing the memory leaks called out in the Performance
/// Optimization rules.
mixin DisposableMixin {
  final List<StreamSubscription> _subscriptions = [];

  void registerSubscription(StreamSubscription subscription) {
    _subscriptions.add(subscription);
  }

  void disposeSubscriptions() {
    for (final sub in _subscriptions) {
      sub.cancel();
    }
    _subscriptions.clear();
  }
}
