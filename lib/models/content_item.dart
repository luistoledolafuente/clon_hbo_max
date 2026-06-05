class ContentItem {
  final String category;
  final String title;
  final String imageUrl;
  final String? badge;

  ContentItem({
    required this.category,
    required this.title,
    required this.imageUrl,
    this.badge,
  });
}

class Plan {
  final String name;
  final String monthlyPrice;
  final String totalPrice;
  final String devices;
  final String resolution;
  final String? downloads;
  final String? audio;
  final bool isPopular;

  Plan({
    required this.name,
    required this.monthlyPrice,
    required this.totalPrice,
    required this.devices,
    required this.resolution,
    this.downloads,
    this.audio,
    this.isPopular = false,
  });
}

class FaqItem {
  final String question;
  final String answer;

  FaqItem({required this.question, required this.answer});
}
