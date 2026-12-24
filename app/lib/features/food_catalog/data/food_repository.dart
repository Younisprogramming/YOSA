import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../domain/food.dart';

class FoodRepository {
  FoodRepository(this.ref);

  final Ref ref;

  Future<List<Food>> catalog() async {
    final result = await ref
        .read(syncServiceProvider)
        .cachedGet('foods', '/foods', query: {'limit': 500});
    return [
      for (final row in result.data as List<dynamic>)
        Food.fromJson(row as Map<String, dynamic>),
    ];
  }

  Future<Food> createCustom(Map<String, dynamic> values) async {
    final data = await ref.read(apiClientProvider).post('/foods', values);
    ref.invalidate(catalogProvider);
    return Food.fromJson(data as Map<String, dynamic>);
  }
}

final foodRepositoryProvider = Provider(FoodRepository.new);

final catalogProvider = FutureProvider<List<Food>>(
  (ref) => ref.watch(foodRepositoryProvider).catalog(),
);
