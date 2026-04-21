import 'package:event_app/features/events/providers/events_provider.dart';
import 'package:event_app/features/events/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/empty_state_widget.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
    _searchController.addListener(() {
      ref.read(searchQueryProvider.notifier).state = _searchController.text;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final selectedLocation = ref.watch(searchLocationProvider);
    final results = ref.watch(searchResultsProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            ref.read(searchQueryProvider.notifier).state = '';
            ref.read(selectedCategoryProvider.notifier).state = 'All';
            context.go(AppRoutes.home);
          },
        ),
        title: Hero(
          tag: 'search_bar',
          child: Material(
            color: Colors.transparent,
            child: TextField(
              controller: _searchController,
              focusNode: _focusNode,
              style: theme.textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: 'Search events...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: EdgeInsets.zero,
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          ref.read(searchQueryProvider.notifier).state = '';
                        },
                      )
                    : null,
              ),
              onSubmitted: (val) {
                ref.read(searchQueryProvider.notifier).state = val;
              },
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(
            height: 1,
            color: isDark ? const Color(0xFF2A2840) : const Color(0xFFEEECFF),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category filters
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: SizedBox(
              height: 44,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spaceMD),
                scrollDirection: Axis.horizontal,
                itemCount: AppConstants.categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final cat = AppConstants.categories[index];
                  return CategoryChip(
                    label: cat,
                    isSelected: selectedCategory == cat,
                    onTap: () {
                      ref.read(selectedCategoryProvider.notifier).state = cat;
                    },
                  );
                },
              ),
            ),
          ),
          // Location filters
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: SizedBox(
              height: 36,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spaceMD),
                scrollDirection: Axis.horizontal,
                itemCount: AppConstants.locations.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final loc = AppConstants.locations[index];
                  final isSelected = selectedLocation == loc;
                  return GestureDetector(
                    onTap: () {
                      ref.read(searchLocationProvider.notifier).state = loc;
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.secondary.withOpacity(0.15)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(
                          color: isSelected
                              ? theme.colorScheme.secondary
                              : isDark
                                  ? const Color(0xFF3A3760)
                                  : const Color(0xFFE0DEFF),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          if (isSelected) ...[
                            Icon(Icons.location_on_rounded,
                                size: 12, color: theme.colorScheme.secondary),
                            const SizedBox(width: 4),
                          ],
                          Text(
                            loc == 'All Locations' ? '📍 All' : loc,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: isSelected
                                  ? theme.colorScheme.secondary
                                  : theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          // Results count
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceMD, vertical: 4),
            child: Text(
              '${results.length} event${results.length == 1 ? '' : 's'} found',
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ).animate().fadeIn(duration: 200.ms),
          ),
          // Results
          Expanded(
            child: results.isEmpty
                ? EmptyStateWidget(
                    icon: Icons.search_off_rounded,
                    title: 'No results found',
                    subtitle: 'Try different keywords or adjust your filters',
                    actionLabel: 'Clear filters',
                    onAction: () {
                      _searchController.clear();
                      ref.read(searchQueryProvider.notifier).state = '';
                      ref.read(selectedCategoryProvider.notifier).state = 'All';
                      ref.read(searchLocationProvider.notifier).state =
                          'All Locations';
                    },
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppConstants.spaceMD,
                      8,
                      AppConstants.spaceMD,
                      AppConstants.spaceLG,
                    ),
                    physics: const BouncingScrollPhysics(),
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final event = results[index];
                      return EventCard(
                        event: event,
                        onTap: () => context.go(
                          AppRoutes.eventDetail.replaceAll(':id', event.id),
                        ),
                      )
                          .animate(delay: (50 * index).ms)
                          .fadeIn(duration: 300.ms)
                          .slideY(begin: 0.1, end: 0);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
