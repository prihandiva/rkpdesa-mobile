import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/notification_repository.dart';

final notificationProvider = AsyncNotifierProvider.autoDispose<NotificationNotifier, List<dynamic>>(() {
  return NotificationNotifier();
});

class NotificationNotifier extends AutoDisposeAsyncNotifier<List<dynamic>> {
  @override
  Future<List<dynamic>> build() async {
    return _fetchNotifications();
  }

  Future<List<dynamic>> _fetchNotifications() async {
    final repository = ref.read(notificationRepositoryProvider);
    return repository.getNotifications();
  }

  Future<void> markAllAsRead() async {
    final repository = ref.read(notificationRepositoryProvider);
    
    // Optimistic update
    if (state.hasValue) {
      final oldData = state.value!;
      final newData = oldData.map((item) {
        final Map<String, dynamic> mutableItem = Map<String, dynamic>.from(item);
        mutableItem['dibaca'] = 1;
        mutableItem['status'] = 'dibaca';
        return mutableItem;
      }).toList();
      state = AsyncValue.data(newData);
    }
    
    try {
      await repository.markAllAsRead();
      // Refetch to ensure sync
      final data = await _fetchNotifications();
      state = AsyncValue.data(data);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}
