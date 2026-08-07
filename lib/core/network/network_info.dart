/// Abstraction repositories use to decide whether a background sync
/// attempt should be made right now. Domain/Data layers depend on this
/// interface only — never on `connectivity_plus` directly — so the
/// concrete implementation can be swapped without touching repository
/// code.
///
/// The concrete implementation (backed by `connectivity_plus`) ships
/// in Phase 11 (Offline Sync & Backup Engine), which is where real
/// connectivity monitoring is introduced per the approved phase order.
/// Until then, this interface exists so Data-layer repository
/// signatures in earlier phases are already correct and never need to
/// change when Phase 11 lands.
abstract class NetworkInfo {
  Future<bool> get isConnected;
  Stream<bool> get onConnectivityChanged;
}
