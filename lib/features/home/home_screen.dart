import 'package:event_app/features/events/models/event_model.dart';
import 'package:event_app/features/events/providers/events_provider.dart';
import 'package:event_app/features/events/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/category_chip.dart';
import '../../../core/widgets/section_header.dart';
import '../../../core/widgets/empty_state_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isOrganizer = ref.watch(isOrganizerProvider);
    final selectedCategory = ref.watch(homeCategoryProvider);
    final filteredEvents = ref.watch(homeCategoryEventsProvider);
    final featuredEvents = MockData.featuredEvents;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, Alex 👋',
                  style: theme.textTheme.headlineMedium,
                ),
                Text(
                  'Find your next experience',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
            actions: [
              // Theme toggle
              IconButton(
                onPressed: () => ref.read(themeProvider.notifier).toggle(),
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  color: theme.colorScheme.onSurface,
                ),
                tooltip: 'Toggle theme',
              ),
              // Role toggle
              IconButton(
                onPressed: () {
                  ref.read(isOrganizerProvider.notifier).state = !isOrganizer;
                  if (!isOrganizer) {
                    context.go(AppRoutes.organizerDashboard);
                  }
                },
                icon: Icon(
                  isOrganizer
                      ? Icons.manage_accounts_outlined
                      : Icons.person_outline_rounded,
                  color: theme.colorScheme.onSurface,
                ),
                tooltip: isOrganizer ? 'Organizer Mode' : 'User Mode',
              ),
              IconButton(
                onPressed: () => context.go(AppRoutes.profile),
                icon: CircleAvatar(
                  radius: 16,
                  backgroundColor: theme.colorScheme.primary.withOpacity(0.15),
                  child: Text(
                    'A',
                    style: TextStyle(
                      color: theme.colorScheme.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 4),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppConstants.spaceMD,
                  AppConstants.spaceMD, AppConstants.spaceMD, 0),
              child: _buildSearchBar(context),
            ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.2, end: 0),
          ),
          // Categories
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: AppConstants.spaceLG),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spaceMD),
                    child: SectionHeader(title: 'Categories'),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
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
                            ref.read(homeCategoryProvider.notifier).state = cat;
                          },
                          icon: _categoryIcon(cat),
                        )
                            .animate(delay: (50 * index).ms)
                            .fadeIn(duration: 300.ms)
                            .slideX(begin: 0.2, end: 0);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Featured events
          if (featuredEvents.isNotEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(top: AppConstants.spaceLG),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.spaceMD),
                      child: SectionHeader(
                        title: 'Featured',
                        actionLabel: 'See all',
                        onActionTap: () => context.go(AppRoutes.search),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: AppConstants.featuredCardHeight,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppConstants.spaceMD),
                        scrollDirection: Axis.horizontal,
                        itemCount: featuredEvents.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 16),
                        itemBuilder: (context, index) {
                          final event = featuredEvents[index];
                          return FeaturedEventCard(
                            event: event,
                            onTap: () => context.go(
                              AppRoutes.eventDetail.replaceAll(':id', event.id),
                            ),
                          )
                              .animate(delay: (100 * index).ms)
                              .fadeIn(duration: 400.ms)
                              .slideX(begin: 0.15, end: 0);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          // All events
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.spaceMD,
              AppConstants.spaceLG,
              AppConstants.spaceMD,
              AppConstants.spaceLG,
            ),
            sliver: SliverToBoxAdapter(
              child: SectionHeader(
                title: selectedCategory == 'All'
                    ? 'All Events'
                    : '$selectedCategory Events',
                actionLabel: 'Filter',
                onActionTap: () => context.go(AppRoutes.search),
              ),
            ),
          ),
          if (filteredEvents.isEmpty)
            SliverFillRemaining(
              child: EmptyStateWidget(
                icon: Icons.event_busy_outlined,
                title: 'No Events Found',
                subtitle: 'No events in this category yet.\nCheck back soon!',
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.spaceMD,
                0,
                AppConstants.spaceMD,
                AppConstants.spaceLG,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final event = filteredEvents[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: EventCard(
                        event: event,
                        onTap: () => context.go(
                          AppRoutes.eventDetail.replaceAll(':id', event.id),
                        ),
                      )
                          .animate(delay: (60 * index).ms)
                          .fadeIn(duration: 400.ms)
                          .slideY(begin: 0.15, end: 0),
                    );
                  },
                  childCount: filteredEvents.length,
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context, ref),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return GestureDetector(
      onTap: () => context.go(AppRoutes.search),
      child: Hero(
        tag: 'search_bar',
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
            borderRadius: BorderRadius.circular(AppConstants.radiusMD),
            border: Border.all(
              color: isDark ? const Color(0xFF3A3760) : const Color(0xFFE0DEFF),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.primary.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(Icons.search_rounded,
                  color: theme.colorScheme.primary.withOpacity(0.7), size: 20),
              const SizedBox(width: 10),
              Text(
                'Search events, artists, venues...',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant.withOpacity(0.6),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(Icons.tune_rounded,
                    color: theme.colorScheme.primary, size: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context, WidgetRef ref) {
    final isOrganizer = ref.watch(isOrganizerProvider);
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF1A1828)
            : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                isSelected: true,
                onTap: () {},
              ),
              _NavItem(
                icon: Icons.search_rounded,
                label: 'Explore',
                isSelected: false,
                onTap: () => context.go(AppRoutes.search),
              ),
              _NavItem(
                icon: Icons.dashboard_outlined,
                label: 'Organizer',
                isSelected: false,
                onTap: () => context.go(AppRoutes.organizerDashboard),
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                label: 'Profile',
                isSelected: false,
                onTap: () => context.go(AppRoutes.profile),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData? _categoryIcon(String category) {
    switch (category) {
      case 'Music':
        return Icons.music_note_outlined;
      case 'Tech':
        return Icons.computer_outlined;
      case 'Sports':
        return Icons.sports_soccer_outlined;
      case 'Art':
        return Icons.palette_outlined;
      case 'Food':
        return Icons.restaurant_outlined;
      case 'Business':
        return Icons.business_center_outlined;
      case 'Health':
        return Icons.favorite_border_rounded;
      case 'Education':
        return Icons.school_outlined;
      default:
        return null;
    }
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isSelected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurfaceVariant.withOpacity(0.6);

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Icon(icon, color: color, size: 22),
              )
            else
              Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
