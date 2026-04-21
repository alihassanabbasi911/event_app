import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../events/models/event_model.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/primary_button.dart';

class EventFormWidget extends ConsumerStatefulWidget {
  const EventFormWidget({
    super.key,
    this.existingEvent,
    required this.onSubmit,
  });

  final Event? existingEvent;
  final void Function(Event event) onSubmit;

  @override
  ConsumerState<EventFormWidget> createState() => _EventFormWidgetState();
}

class _EventFormWidgetState extends ConsumerState<EventFormWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;
  late final TextEditingController _locationController;
  late final TextEditingController _priceController;
  DateTime? _selectedDate;
  String _selectedCategory = 'Tech';

  @override
  void initState() {
    super.initState();
    final e = widget.existingEvent;
    _titleController = TextEditingController(text: e?.title ?? '');
    _descController = TextEditingController(text: e?.description ?? '');
    _locationController = TextEditingController(text: e?.location ?? '');
    _priceController = TextEditingController(
        text: e?.price != null ? e!.price.toStringAsFixed(0) : '');
    _selectedDate = e?.dateTime;
    _selectedCategory = e?.category ?? 'Tech';
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _locationController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: Theme.of(ctx).colorScheme,
        ),
        child: child!,
      ),
    );

    if (picked != null) {
      final pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_selectedDate ?? DateTime.now()),
      );
      if (mounted) {
        setState(() {
          _selectedDate = DateTime(
            picked.year,
            picked.month,
            picked.day,
            pickedTime?.hour ?? 9,
            pickedTime?.minute ?? 0,
          );
        });
      }
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a date and time')),
      );
      return;
    }

    final event = Event(
      id: widget.existingEvent?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      location: _locationController.text.trim(),
      dateTime: _selectedDate!,
      imageUrl: widget.existingEvent?.imageUrl ??
          'https://images.unsplash.com/photo-1523580494863-6f3031224c94?w=800',
      organizerName: 'Alex Johnson',
      category: _selectedCategory,
      price: double.tryParse(_priceController.text) ?? 0,
      isFeatured: widget.existingEvent?.isFeatured ?? false,
      attendeeCount: widget.existingEvent?.attendeeCount ?? 0,
      maxAttendees: widget.existingEvent?.maxAttendees ?? 100,
    );

    widget.onSubmit(event);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isEditing = widget.existingEvent != null;

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.spaceMD),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image placeholder
            Container(
              height: 160,
              width: double.infinity,
              decoration: BoxDecoration(
                color:
                    isDark ? const Color(0xFF1E1C2E) : const Color(0xFFEEECFF),
                borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                border: Border.all(
                  color: theme.colorScheme.primary.withOpacity(0.2),
                  style: BorderStyle.solid,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 40,
                    color: theme.colorScheme.primary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add Event Image',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap to upload (UI only)',
                    style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            CustomTextField(
              label: 'Event Title',
              hint: 'e.g. Tech Summit 2025',
              controller: _titleController,
              prefixIcon: Icons.title_rounded,
              validator: (val) => (val == null || val.trim().isEmpty)
                  ? 'Title is required'
                  : null,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Description',
              hint: 'Tell people about your event...',
              controller: _descController,
              maxLines: 4,
              prefixIcon: Icons.description_outlined,
              validator: (val) => (val == null || val.trim().isEmpty)
                  ? 'Description is required'
                  : null,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Location',
              hint: 'e.g. San Francisco, CA',
              controller: _locationController,
              prefixIcon: Icons.location_on_outlined,
              validator: (val) => (val == null || val.trim().isEmpty)
                  ? 'Location is required'
                  : null,
            ),
            const SizedBox(height: 20),
            // Date picker
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Date & Time', style: theme.textTheme.labelLarge),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: _pickDate,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E1C2E) : Colors.white,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMD),
                      border: Border.all(
                        color: isDark
                            ? const Color(0xFF3A3760)
                            : const Color(0xFFE0DEFF),
                        width: 1.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.calendar_month_outlined,
                            size: 20, color: theme.colorScheme.primary),
                        const SizedBox(width: 10),
                        Text(
                          _selectedDate == null
                              ? 'Select date and time'
                              : DateFormat('EEE, MMM d, y · h:mm a')
                                  .format(_selectedDate!),
                          style: _selectedDate == null
                              ? theme.textTheme.bodyMedium?.copyWith(
                                  color: const Color(0xFFAAAAAA),
                                )
                              : theme.textTheme.bodyLarge,
                        ),
                        const Spacer(),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: theme.colorScheme.onSurfaceVariant
                              .withOpacity(0.4),
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Category
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Category', style: theme.textTheme.labelLarge),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppConstants.categories
                      .where((c) => c != 'All')
                      .map((cat) {
                    final isSelected = _selectedCategory == cat;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = cat),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? theme.colorScheme.primary
                              : (isDark
                                  ? const Color(0xFF1E1C2E)
                                  : Colors.white),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            color: isSelected
                                ? theme.colorScheme.primary
                                : (isDark
                                    ? const Color(0xFF3A3760)
                                    : const Color(0xFFE0DEFF)),
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          cat,
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : theme.colorScheme.onSurfaceVariant,
                            fontSize: 13,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Ticket Price (USD)',
              hint: '0 for free',
              controller: _priceController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              prefixIcon: Icons.attach_money_rounded,
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              label: isEditing ? 'Save Changes' : 'Create Event',
              onPressed: _submit,
              icon: isEditing
                  ? Icons.save_rounded
                  : Icons.add_circle_outline_rounded,
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
