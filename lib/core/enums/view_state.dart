/// Generic view lifecycle state used by presentation-layer providers
/// so every screen handles loading/empty/error consistently
/// (Project Rules: always handle loading, empty and error states).
enum ViewState {
  initial,
  loading,
  loaded,
  empty,
  error,
}
