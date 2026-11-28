import 'package:fixmate_ai/features/recent/model/recent_item.dart';
import 'package:fixmate_ai/features/recent/service/recent_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RecentState {
  final List<RecentItem> items;
  final String searchQuery;
  final String selectedFilter;

  const RecentState({
    this.items = const [],
    this.searchQuery = '',
    this.selectedFilter = 'All',
  });

  RecentState copyWith({
    List<RecentItem>? items,
    String? searchQuery,
    String? selectedFilter,
  }) {
    return RecentState(
      items: items ?? this.items,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilter: selectedFilter ?? this.selectedFilter,
    );
  }
}

class RecentController extends Notifier<RecentState> {
  @override
  RecentState build() {
    return RecentState(items: ref.read(recentServiceProvider).getItems());
  }

  List<RecentItem> get filteredItems {
    final query = state.searchQuery.toLowerCase().trim();
    return state.items.where((item) {
      final matchesSearch =
          item.title.toLowerCase().contains(query) ||
          item.subtitle.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);

      final matchesFilter =
          state.selectedFilter == 'All' || item.status == state.selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  void search(String value) {
    state = state.copyWith(searchQuery: value);
  }

  void changeFilter(String filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  Future<void> addItem(RecentItem item) async {
    await ref.read(recentServiceProvider).saveItem(item);

    state = state.copyWith(items: ref.read(recentServiceProvider).getItems());
  }

  Future<void> deleteItem(String id) async {
    await ref.read(recentServiceProvider).deleteItem(id);
    state = state.copyWith(items: ref.read(recentServiceProvider).getItems());
  }

  Future<void> clear() async {
    await ref.read(recentServiceProvider).clear();
    state = state.copyWith(items: []);
  }
}

final recentControllerProvider =
    NotifierProvider<RecentController, RecentState>(RecentController.new);
