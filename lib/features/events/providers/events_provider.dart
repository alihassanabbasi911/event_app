import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/event_model.dart';
import '../../../core/constants/app_constants.dart';

// Theme provider
final themeProvider = StateNotifierProvider<ThemeNotifier, bool>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<bool> {
  ThemeNotifier() : super(false);
  void toggle() => state = !state;
}

// User role provider
final isOrganizerProvider = StateProvider<bool>((ref) => false);

// Events provider
final eventsProvider = StateNotifierProvider<EventsNotifier, List<Event>>((ref) {
  return EventsNotifier();
});

class EventsNotifier extends StateNotifier<List<Event>> {
  EventsNotifier() : super(MockData.events);

  void addEvent(Event event) {
    state = [event, ...state];
  }

  void updateEvent(Event updated) {
    state = state.map((e) => e.id == updated.id ? updated : e).toList();
  }

  void deleteEvent(String id) {
    state = state.where((e) => e.id != id).toList();
  }
}

// Selected category provider
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

// Search query provider
final searchQueryProvider = StateProvider<String>((ref) => '');

// Search location provider
final searchLocationProvider = StateProvider<String>((ref) => 'All Locations');

// Filtered events provider
final filteredEventsProvider = Provider<List<Event>>((ref) {
  final events = ref.watch(eventsProvider);
  final category = ref.watch(selectedCategoryProvider);
  final query = ref.watch(searchQueryProvider);

  return events.where((event) {
    final matchesCategory = category == 'All' || event.category == category;
    final matchesQuery = query.isEmpty ||
        event.title.toLowerCase().contains(query.toLowerCase()) ||
        event.description.toLowerCase().contains(query.toLowerCase()) ||
        event.location.toLowerCase().contains(query.toLowerCase()) ||
        event.organizerName.toLowerCase().contains(query.toLowerCase());
    return matchesCategory && matchesQuery;
  }).toList();
});

// Search results provider (separate from home filtering)
final searchResultsProvider = Provider<List<Event>>((ref) {
  final events = ref.watch(eventsProvider);
  final query = ref.watch(searchQueryProvider);
  final category = ref.watch(selectedCategoryProvider);
  final location = ref.watch(searchLocationProvider);

  return events.where((event) {
    final matchesQuery = query.isEmpty ||
        event.title.toLowerCase().contains(query.toLowerCase()) ||
        event.location.toLowerCase().contains(query.toLowerCase()) ||
        event.organizerName.toLowerCase().contains(query.toLowerCase());
    final matchesCategory = category == 'All' || event.category == category;
    final matchesLocation = location == 'All Locations' ||
        event.location.toLowerCase().contains(location.toLowerCase());
    return matchesQuery && matchesCategory && matchesLocation;
  }).toList();
});

// Home category filtered events (for home screen)
final homeCategoryEventsProvider = Provider<List<Event>>((ref) {
  final events = ref.watch(eventsProvider);
  final category = ref.watch(homeCategoryProvider);

  if (category == 'All') return events;
  return events.where((e) => e.category == category).toList();
});

final homeCategoryProvider = StateProvider<String>((ref) => 'All');

// Organizer events (subset for dashboard)
final organizerEventsProvider = Provider<List<Event>>((ref) {
  final events = ref.watch(eventsProvider);
  return events.take(4).toList();
});

// Applicants provider
final applicantsProvider = Provider<List<Applicant>>((ref) => MockData.applicants);

// Registered events provider (for user profile)
final registeredEventsProvider = StateNotifierProvider<RegisteredEventsNotifier, Set<String>>(
    (ref) => RegisteredEventsNotifier());

class RegisteredEventsNotifier extends StateNotifier<Set<String>> {
  RegisteredEventsNotifier() : super({});

  void register(String eventId) {
    state = {...state, eventId};
  }

  void unregister(String eventId) {
    state = state.where((id) => id != eventId).toSet();
  }

  bool isRegistered(String eventId) => state.contains(eventId);
}

// Organizer dashboard tab provider
final organizerTabProvider = StateProvider<int>((ref) => 0);

// Form state for create/edit event
class EventFormState {
  const EventFormState({
    this.title = '',
    this.description = '',
    this.location = '',
    this.category = 'Tech',
    this.dateTime,
    this.price = 0.0,
  });

  final String title;
  final String description;
  final String location;
  final String category;
  final DateTime? dateTime;
  final double price;

  EventFormState copyWith({
    String? title,
    String? description,
    String? location,
    String? category,
    DateTime? dateTime,
    double? price,
  }) {
    return EventFormState(
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      category: category ?? this.category,
      dateTime: dateTime ?? this.dateTime,
      price: price ?? this.price,
    );
  }
}

final eventFormProvider = StateNotifierProvider<EventFormNotifier, EventFormState>((ref) {
  return EventFormNotifier();
});

class EventFormNotifier extends StateNotifier<EventFormState> {
  EventFormNotifier() : super(const EventFormState());

  void loadEvent(Event event) {
    state = EventFormState(
      title: event.title,
      description: event.description,
      location: event.location,
      category: event.category,
      dateTime: event.dateTime,
      price: event.price,
    );
  }

  void reset() {
    state = const EventFormState();
  }

  void update({
    String? title,
    String? description,
    String? location,
    String? category,
    DateTime? dateTime,
    double? price,
  }) {
    state = state.copyWith(
      title: title,
      description: description,
      location: location,
      category: category,
      dateTime: dateTime,
      price: price,
    );
  }
}
