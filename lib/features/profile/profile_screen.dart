import 'package:event_app/features/events/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isOrganizer = ref.watch(isOrganizerProvider);
    final registeredEvents = ref.watch(registeredEventsProvider);

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            title: const Text('Profile'),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => context.go(AppRoutes.home),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                ),
                onPressed: () => ref.read(themeProvider.notifier).toggle(),
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        theme.colorScheme.primary,
                        theme.colorScheme.primary.withOpacity(0.7),
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          CircleAvatar(
                            radius: 48,
                            backgroundColor: Colors.white.withOpacity(0.2),
                            child: const Text(
                              'A',
                              style: TextStyle(
                                fontSize: 38,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: theme.colorScheme.primary, width: 2),
                            ),
                            child: Icon(
                              Icons.edit_rounded,
                              size: 14,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Alex Johnson',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'alex.johnson@email.com',
                        style: TextStyle(color: Colors.white70, fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      // Role badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: Colors.white30),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isOrganizer
                                  ? Icons.manage_accounts_rounded
                                  : Icons.person_rounded,
                              color: Colors.white,
                              size: 14,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              isOrganizer ? 'Organizer' : 'General User',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 400.ms),
                // Stats row
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatItem(
                        value: '${registeredEvents.length}',
                        label: 'Registered',
                        icon: Icons.event_available_outlined,
                      ),
                      _VertDivider(),
                      const _StatItem(
                        value: '12',
                        label: 'Attended',
                        icon: Icons.check_circle_outline_rounded,
                      ),
                      _VertDivider(),
                      const _StatItem(
                        value: '5',
                        label: 'Saved',
                        icon: Icons.bookmark_outline_rounded,
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 150.ms, duration: 400.ms),
                const SizedBox(height: 8),
                // Role switch
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusLG),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.swap_horiz_rounded,
                              color: theme.colorScheme.primary, size: 20),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Switch to Organizer',
                                  style: theme.textTheme.titleLarge),
                              Text('Create and manage your events',
                                  style: theme.textTheme.bodyMedium),
                            ],
                          ),
                        ),
                        Switch.adaptive(
                          value: isOrganizer,
                          onChanged: (val) {
                            ref.read(isOrganizerProvider.notifier).state = val;
                            if (val) context.go(AppRoutes.organizerDashboard);
                          },
                          activeColor: theme.colorScheme.primary,
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
                // Settings
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusLG),
                    ),
                    child: Column(
                      children: [
                        _SettingsItem(
                          icon: Icons.notifications_outlined,
                          label: 'Notifications',
                          color: const Color(0xFF6C5CE7),
                          onTap: () {},
                        ),
                        _Divider(),
                        _SettingsItem(
                          icon: Icons.location_on_outlined,
                          label: 'Location Preferences',
                          color: const Color(0xFF00B894),
                          onTap: () {},
                        ),
                        _Divider(),
                        _SettingsItem(
                          icon: Icons.payment_outlined,
                          label: 'Payment Methods',
                          color: const Color(0xFFFF7675),
                          onTap: () {},
                        ),
                        _Divider(),
                        _SettingsItem(
                          icon: Icons.privacy_tip_outlined,
                          label: 'Privacy & Security',
                          color: const Color(0xFF0984E3),
                          onTap: () {},
                        ),
                        _Divider(),
                        _SettingsItem(
                          icon: Icons.help_outline_rounded,
                          label: 'Help & Support',
                          color: const Color(0xFFFDCB6E),
                          onTap: () {},
                        ),
                        _Divider(),
                        _SettingsItem(
                          icon: Icons.logout_rounded,
                          label: 'Sign Out',
                          color: const Color(0xFFFF7675),
                          isDestructive: true,
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: 250.ms, duration: 400.ms),
                const SizedBox(height: 32),
                Text(
                  'Eventique v1.0.0',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.headlineLarge?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12)),
      ],
    );
  }
}

class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 40,
      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      indent: 56,
      color: Theme.of(context).colorScheme.onSurface.withOpacity(0.08),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  const _SettingsItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.isDestructive = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: color, size: 18),
      ),
      title: Text(
        label,
        style: theme.textTheme.titleLarge?.copyWith(
          color: isDestructive ? const Color(0xFFFF7675) : null,
          fontSize: 15,
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: theme.colorScheme.onSurfaceVariant.withOpacity(0.4),
        size: 18,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    );
  }
}
