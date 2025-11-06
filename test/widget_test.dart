// test_riverpod.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final counterProvider = StateProvider<int>((ref) => 0);

void main() {
  final container = ProviderContainer();
  print(container.read(counterProvider)); // Should print 0
}
