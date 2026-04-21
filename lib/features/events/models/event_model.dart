class Event {
  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.dateTime,
    required this.imageUrl,
    required this.organizerName,
    required this.category,
    this.attendeeCount = 0,
    this.maxAttendees = 100,
    this.isFeatured = false,
    this.price = 0.0,
  });

  final String id;
  final String title;
  final String description;
  final String location;
  final DateTime dateTime;
  final String imageUrl;
  final String organizerName;
  final String category;
  final int attendeeCount;
  final int maxAttendees;
  final bool isFeatured;
  final double price;

  Event copyWith({
    String? id,
    String? title,
    String? description,
    String? location,
    DateTime? dateTime,
    String? imageUrl,
    String? organizerName,
    String? category,
    int? attendeeCount,
    int? maxAttendees,
    bool? isFeatured,
    double? price,
  }) {
    return Event(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      location: location ?? this.location,
      dateTime: dateTime ?? this.dateTime,
      imageUrl: imageUrl ?? this.imageUrl,
      organizerName: organizerName ?? this.organizerName,
      category: category ?? this.category,
      attendeeCount: attendeeCount ?? this.attendeeCount,
      maxAttendees: maxAttendees ?? this.maxAttendees,
      isFeatured: isFeatured ?? this.isFeatured,
      price: price ?? this.price,
    );
  }
}

class Applicant {
  const Applicant({
    required this.id,
    required this.name,
    required this.email,
    required this.status,
    required this.appliedAt,
    this.avatarUrl,
  });

  final String id;
  final String name;
  final String email;
  final String status;
  final DateTime appliedAt;
  final String? avatarUrl;
}

class MockData {
  MockData._();

  static final List<Event> events = [
    Event(
      id: '1',
      title: 'Global Tech Summit 2025',
      description:
          'Join the world\'s leading technology innovators at the Global Tech Summit 2025. This two-day event brings together industry pioneers, startup founders, and thought leaders to explore the latest advancements in AI, blockchain, quantum computing, and sustainable tech. Featuring over 50 keynote speakers, workshops, and exclusive networking sessions, this is the must-attend event for anyone shaping the future of technology.\n\nTopics include: AI Ethics, Web3 Fundamentals, Cloud Architecture at Scale, Developer Experience 2.0, and much more. All levels welcome — from curious beginners to seasoned CTOs.',
      location: 'San Francisco, CA',
      dateTime: DateTime(2025, 8, 15, 9, 0),
      imageUrl:
          'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=800',
      organizerName: 'TechWorld Inc.',
      category: 'Tech',
      attendeeCount: 842,
      maxAttendees: 1000,
      isFeatured: true,
      price: 299,
    ),
    Event(
      id: '2',
      title: 'Jazz Under the Stars',
      description:
          'An enchanting evening of live jazz music performed by world-class musicians under the open sky. Bring your blankets, your loved ones, and let the music move you. This outdoor concert series celebrates jazz heritage with a modern twist — classic standards reimagined alongside original compositions.\n\nFood trucks and artisan vendors will be on-site. All proceeds support local music education programs. This is a family-friendly event with a dedicated kids\' music zone.',
      location: 'Central Park, New York',
      dateTime: DateTime(2025, 7, 20, 19, 30),
      imageUrl:
          'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=800',
      organizerName: 'NYC Music Foundation',
      category: 'Music',
      attendeeCount: 320,
      maxAttendees: 500,
      isFeatured: true,
      price: 0,
    ),
    Event(
      id: '3',
      title: 'Urban Marathon 2025',
      description:
          'Lace up your shoes and hit the iconic city streets in the most celebrated urban marathon of the year. Whether you\'re a seasoned runner or a first-timer, the Urban Marathon 2025 offers routes for all fitness levels — from a 5K fun run to the full 42K challenge.\n\nProfessional pacers, hydration stations, and a spectacular finish line celebration await. All registered participants receive an exclusive race kit with a finisher\'s medal, moisture-wicking shirt, and post-race recovery pack.',
      location: 'Chicago, IL',
      dateTime: DateTime(2025, 9, 7, 6, 0),
      imageUrl:
          'https://images.unsplash.com/photo-1452626038306-9aae5e071dd3?w=800',
      organizerName: 'RunCity Events',
      category: 'Sports',
      attendeeCount: 1200,
      maxAttendees: 2000,
      isFeatured: false,
      price: 85,
    ),
    Event(
      id: '4',
      title: 'Modern Art Collective Exhibition',
      description:
          'Step into a world where boundaries dissolve and creativity reigns supreme. The Modern Art Collective Exhibition presents works from over 30 emerging and established artists across painting, sculpture, digital art, and immersive installations.\n\nJoin us for the opening night gala on August 3rd — a champagne reception with the artists, followed by guided tours. The exhibition runs for six weeks with rotating featured pieces and live performance art every weekend.',
      location: 'Los Angeles, CA',
      dateTime: DateTime(2025, 8, 3, 18, 0),
      imageUrl:
          'https://images.unsplash.com/photo-1531058020387-3be344556be6?w=800',
      organizerName: 'Art Collective LA',
      category: 'Art',
      attendeeCount: 180,
      maxAttendees: 300,
      isFeatured: true,
      price: 25,
    ),
    Event(
      id: '5',
      title: 'Street Food Festival',
      description:
          'A culinary adventure like no other! The Street Food Festival brings together over 100 vendors from 30+ countries, offering an unparalleled taste journey through the world\'s most beloved street cuisines.\n\nFrom smoky Korean BBQ to Argentinian empanadas, from Thai mango sticky rice to Nigerian jollof — your palate will travel the globe in a single afternoon. Cooking demonstrations, spice workshops, and a competitive chili cook-off round out this flavorful weekend.',
      location: 'Houston, TX',
      dateTime: DateTime(2025, 8, 22, 11, 0),
      imageUrl:
          'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800',
      organizerName: 'Flavor Fest Group',
      category: 'Food',
      attendeeCount: 650,
      maxAttendees: 800,
      isFeatured: false,
      price: 15,
    ),
    Event(
      id: '6',
      title: 'Startup Founders Bootcamp',
      description:
          'An intensive 3-day bootcamp designed specifically for early-stage founders. Learn from investors who have backed billion-dollar companies, founders who have navigated the toughest challenges, and operators who have scaled teams globally.\n\nCover topics including: product-market fit validation, pitch deck mastery, fundraising strategy, team building, and legal foundations. Includes one-on-one mentoring sessions and a Demo Day pitch competition with 50K in prizes.',
      location: 'Austin, TX',
      dateTime: DateTime(2025, 9, 12, 8, 30),
      imageUrl:
          'https://images.unsplash.com/photo-1559136555-9303baea8ebd?w=800',
      organizerName: 'Venture Lab',
      category: 'Business',
      attendeeCount: 95,
      maxAttendees: 120,
      isFeatured: false,
      price: 499,
    ),
    Event(
      id: '7',
      title: 'Mindfulness & Wellness Retreat',
      description:
          'Reconnect with yourself at this transformative weekend wellness retreat. Set in the serene landscapes of the Catskill Mountains, this retreat offers a carefully curated program of yoga, meditation, breathwork, and nature immersion therapy.\n\nAll meals are plant-based and prepared by certified nutritionists. Accommodations include private cabins and shared eco-lodges. Limited to 40 participants to ensure an intimate and deeply personal experience. Open to all experience levels.',
      location: 'Catskill, New York',
      dateTime: DateTime(2025, 10, 3, 14, 0),
      imageUrl:
          'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=800',
      organizerName: 'Zenith Retreats',
      category: 'Health',
      attendeeCount: 28,
      maxAttendees: 40,
      isFeatured: false,
      price: 650,
    ),
    Event(
      id: '8',
      title: 'AI & Machine Learning Workshop',
      description:
          'A hands-on, project-based workshop designed for developers looking to build real AI applications. Over two intensive days, you\'ll move from theory to production — building and deploying three complete ML models.\n\nTopics covered: supervised and unsupervised learning, neural networks with PyTorch, large language model fine-tuning, RAG pipelines, model evaluation and monitoring. Prerequisites: Python proficiency and basic statistics knowledge. Laptops required. All cloud compute credits provided.',
      location: 'San Francisco, CA',
      dateTime: DateTime(2025, 8, 28, 9, 0),
      imageUrl:
          'https://images.unsplash.com/photo-1677442135703-1787eea5ce01?w=800',
      organizerName: 'DeepLearn Academy',
      category: 'Education',
      attendeeCount: 44,
      maxAttendees: 50,
      isFeatured: true,
      price: 399,
    ),
  ];

  static List<Event> get featuredEvents =>
      events.where((e) => e.isFeatured).toList();

  static List<Event> get organizerEvents => events.sublist(0, 4);

  static final List<Applicant> applicants = [
    Applicant(
      id: 'a1',
      name: 'Sophia Reynolds',
      email: 'sophia.reynolds@email.com',
      status: 'Approved',
      appliedAt: DateTime(2025, 7, 10),
      avatarUrl: 'https://i.pravatar.cc/150?img=5',
    ),
    Applicant(
      id: 'a2',
      name: 'Marcus Chen',
      email: 'marcus.chen@email.com',
      status: 'Pending',
      appliedAt: DateTime(2025, 7, 11),
      avatarUrl: 'https://i.pravatar.cc/150?img=11',
    ),
    Applicant(
      id: 'a3',
      name: 'Amara Okafor',
      email: 'amara.okafor@email.com',
      status: 'Approved',
      appliedAt: DateTime(2025, 7, 12),
      avatarUrl: 'https://i.pravatar.cc/150?img=23',
    ),
    Applicant(
      id: 'a4',
      name: 'James Whitfield',
      email: 'j.whitfield@email.com',
      status: 'Rejected',
      appliedAt: DateTime(2025, 7, 13),
      avatarUrl: 'https://i.pravatar.cc/150?img=33',
    ),
    Applicant(
      id: 'a5',
      name: 'Leila Ahmadi',
      email: 'leila.ahmadi@email.com',
      status: 'Pending',
      appliedAt: DateTime(2025, 7, 14),
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
    ),
    Applicant(
      id: 'a6',
      name: 'Carlos Mendez',
      email: 'carlos.mendez@email.com',
      status: 'Approved',
      appliedAt: DateTime(2025, 7, 15),
      avatarUrl: 'https://i.pravatar.cc/150?img=57',
    ),
    Applicant(
      id: 'a7',
      name: 'Nina Patel',
      email: 'nina.patel@email.com',
      status: 'Pending',
      appliedAt: DateTime(2025, 7, 16),
      avatarUrl: 'https://i.pravatar.cc/150?img=16',
    ),
  ];
}
