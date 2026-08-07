import 'package:uuid/uuid.dart';

/// Single source of truth for permanent entity ID generation.
/// Every feature's repository calls this instead of importing `uuid`
/// directly, so the ID strategy (v4 today) can change in one place
/// if ever required.
class IdGeneratorService {
  IdGeneratorService._();
  static const _uuid = Uuid();

  static String generate() => _uuid.v4();
}
