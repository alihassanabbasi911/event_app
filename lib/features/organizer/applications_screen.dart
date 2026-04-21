import 'package:event_app/features/events/models/event_model.dart';
import 'package:event_app/features/events/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/widgets/empty_state_widget.dart';

class ApplicationsScreen extends ConsumerWidget {
  const ApplicationsScreen({super.key, required this.eventId});

  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final events = ref.watch(eventsProvider);
    final event = events.firstWhere(
      (e) => e.id == eventId,
      orElse: () => MockData.events.first,
    );
    final applicants = ref.watch(applicantsProvider);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final approved =
        applicants.where((a) => a.status == AppConstants.statusApproved).length;
    final pending =
        applicants.where((a) => a.status == AppConstants.statusPending).length;
    final rejected =
        applicants.where((a) => a.status == AppConstants.statusRejected).length;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.go(AppRoutes.organizerDashboard),
        ),
        title: Text(
          event.title,
          style: theme.textTheme.bodyMedium,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: Column(
        children: [
          // Stats summary
          Container(
            margin: const EdgeInsets.all(AppConstants.spaceMD),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
              borderRadius: BorderRadius.circular(AppConstants.radiusLG),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.07),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              children: [
                _SummaryChip(
                  count: applicants.length,
                  label: 'Total',
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                _SummaryChip(
                  count: approved,
                  label: 'Approved',
                  color: const Color(0xFF00B894),
                ),
                const SizedBox(width: 8),
                _SummaryChip(
                  count: pending,
                  label: 'Pending',
                  color: const Color(0xFFFDCB6E),
                ),
                const SizedBox(width: 8),
                _SummaryChip(
                  count: rejected,
                  label: 'Rejected',
                  color: const Color(0xFFFF7675),
                ),
              ],
            ),
          ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1, end: 0),

          // Applicant list
          Expanded(
            child: applicants.isEmpty
                ? const EmptyStateWidget(
                    icon: Icons.people_outline_rounded,
                    title: 'No Applications Yet',
                    subtitle:
                        'Applications will appear here once people register.',
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(
                      AppConstants.spaceMD,
                      0,
                      AppConstants.spaceMD,
                      AppConstants.spaceLG,
                    ),
                    physics: const BouncingScrollPhysics(),
                    itemCount: applicants.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final applicant = applicants[index];
                      return _ApplicantCard(applicant: applicant, index: index)
                          .animate(delay: (60 * index).ms)
                          .fadeIn(duration: 300.ms)
                          .slideY(begin: 0.08, end: 0);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({
    required this.count,
    required this.label,
    required this.color,
  });

  final int count;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(
              '$count',
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }
}

class _ApplicantCard extends StatelessWidget {
  const _ApplicantCard({required this.applicant, required this.index});

  final Applicant applicant;
  final int index;

  Color _statusColor(String status) {
    switch (status) {
      case AppConstants.statusApproved:
        return const Color(0xFF00B894);
      case AppConstants.statusRejected:
        return const Color(0xFFFF7675);
      default:
        return const Color(0xFFFDCB6E);
    }
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case AppConstants.statusApproved:
        return Icons.check_circle_outline_rounded;
      case AppConstants.statusRejected:
        return Icons.cancel_outlined;
      default:
        return Icons.access_time_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final statusColor = _statusColor(applicant.status);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        border: Border.all(
          color: statusColor.withOpacity(0.15),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar
          Stack(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: theme.colorScheme.primary.withOpacity(0.15),
                backgroundImage: applicant.avatarUrl != null
                    ? NetworkImage(applicant.avatarUrl!)
                    : null,
                child: applicant.avatarUrl == null
                    ? Text(
                        applicant.name[0],
                        style: TextStyle(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      )
                    : null,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
                      width: 2,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(applicant.name, style: theme.textTheme.titleLarge),
                const SizedBox(height: 2),
                Text(
                  applicant.email,
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                ),
                const SizedBox(height: 4),
                Text(
                  'Applied ${DateFormat('MMM d, y').format(applicant.appliedAt)}',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Status badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: statusColor.withOpacity(0.3)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(_statusIcon(applicant.status),
                    size: 12, color: statusColor),
                const SizedBox(width: 5),
                Text(
                  applicant.status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
