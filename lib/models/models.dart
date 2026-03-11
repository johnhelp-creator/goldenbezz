class Promotion {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final String discount;
  final String imagePath;

  const Promotion({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.discount,
    required this.imagePath,
  });
}

class PriceItem {
  final String label;
  final String duration;
  final double price;
  final String currency;
  final bool isPopular;

  const PriceItem({
    required this.label,
    required this.duration,
    required this.price,
    this.currency = '£',
    this.isPopular = false,
  });
}

class MenuItem {
  final String name;
  final double price;
  final String emoji;
  final String? imagePath;

  const MenuItem({
    required this.name,
    required this.price,
    required this.emoji,
    this.imagePath,
  });
}

class EventItem {
  final String id;
  final String title;
  final String date;
  final String time;
  final String imagePath;
  final String description;

  const EventItem({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.imagePath,
    required this.description,
  });
}

enum AchievementType {
  totalVisits,
  monthVisits,
  yearVisits,
  consecutiveDays,
  monthDays,
  manual,
}

class Achievement {
  final String id;
  final String title;
  final String icon;
  final AchievementType type;
  final int target;

  const Achievement({
    required this.id,
    required this.title,
    required this.icon,
    required this.type,
    required this.target,
  });
}

class Club {
  final String id;
  final String name;
  final String address;
  final String phone;
  final double lat;
  final double lng;

  const Club({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.lat,
    required this.lng,
  });
}

class GameGenre {
  final String name;
  final String emoji;
  final List<String> examples;
  final String playerCount;

  const GameGenre({
    required this.name,
    required this.emoji,
    required this.examples,
    this.playerCount = '',
  });
}
