import 'package:flutter_riverpod/flutter_riverpod.dart';

final selectedDiamondProvider = StateProvider<int?>((ref) => null);

final priceProvider = Provider<double>((ref) {
  final selected = ref.watch(selectedDiamondProvider);
  if (selected == null) return 0;
  return selected * 150; 
});
