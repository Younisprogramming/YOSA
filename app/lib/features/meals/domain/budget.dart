/// Mirrors the server's limits so the builder can warn before saving.
/// The server remains the authority.
abstract final class Budget {
  static const kcalBlockRatio = 1.02;
  static const macroBlockRatio = 1.10;
}
