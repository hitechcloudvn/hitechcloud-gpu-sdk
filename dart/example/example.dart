// Example: credentials come from HITECHCLOUD_TOKEN.
// Run: dart run example/example.dart
import 'package:hitechcloud_gpu/hitechcloud_gpu.dart';

Future<void> main() async {
  final client = Gpu();
  try {
    final result = await client.services.service();
    print(result);
  } on ApiException catch (e) {
    print('HTTP ${e.status} ${e.code ?? ''}: ${e.message}');
  } finally {
    client.close();
  }
}
