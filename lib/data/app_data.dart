import '../models/models.dart';

class AppData {
  // ─── PROMOTIONS ───────────────────────────────────────────────────────────
  static const List<Promotion> promotions = [
    Promotion(
      id: 'night_battle',
      title: 'Night Battle',
      subtitle: '50% off from 00:00 to 06:00',
      description:
          'Own the night! Get 50% discount on all PC sessions between midnight and 6 AM. Perfect for night owls and hardcore gamers who prefer the quiet hours.',
      discount: '-50%',
      imagePath: 'assets/images/promos/promo1.png',
    ),
    Promotion(
      id: 'hour_assault',
      title: 'Hour Assault',
      subtitle: 'Buy 3 hours — get 1 hour FREE',
      description:
          'Load up your ammo! Purchase any 3-hour session and get an extra hour completely free. More play, same price.',
      discount: '+1h',
      imagePath: 'assets/images/promos/promo2.png',
    ),
    Promotion(
      id: 'birthday',
      title: 'Birthday Bash',
      subtitle: '50% off + 2 friends play FREE',
      description:
          'Celebrate your birthday in style! You get 50% off your session, and bring 2 friends who play completely free. Show your ID on the day.',
      discount: '-50%',
      imagePath: 'assets/images/promos/promo3.png',
    ),
    Promotion(
      id: 'refer_friend',
      title: 'Refer a Friend',
      subtitle: '1h free + 30 min bonus',
      description:
          'Bring a new gamer to GoldenBezz and earn 1 hour free for yourself, plus a 30-minute bonus for your friend on their first visit.',
      discount: '+1.5h',
      imagePath: 'assets/images/promos/promo4.png',
    ),
    Promotion(
      id: 'happy_hours',
      title: 'Happy Hours',
      subtitle: '30% off on weekdays 12:00–16:00',
      description:
          'Beat the rush! Enjoy a 30% discount every weekday between noon and 4 PM. Great for students and afternoon gamers.',
      discount: '-30%',
      imagePath: 'assets/images/promos/promo5.png',
    ),
  ];

  // ─── PRICES ───────────────────────────────────────────────────────────────
  static const List<PriceItem> prices = [
    PriceItem(label: '1 Hour', duration: '60 min', price: 10, isPopular: false),
    PriceItem(
        label: '3 Hours', duration: '180 min', price: 20, isPopular: true),
    PriceItem(
        label: '5 Hours', duration: '300 min', price: 35, isPopular: false),
    PriceItem(
        label: 'All Day',
        duration: 'Until closing',
        price: 60,
        isPopular: false),
    PriceItem(
        label: 'All Night',
        duration: '00:00–06:00',
        price: 50,
        isPopular: false),
    PriceItem(
        label: '1h PS5 Gaming', duration: '60 min', price: 5, isPopular: false),
  ];

  // ─── MENU ─────────────────────────────────────────────────────────────────
  static const Map<String, List<MenuItem>> menuItems = {
    'Drinks': [
      MenuItem(
          name: 'Coca-Cola',
          price: 2.5,
          emoji: '🥤',
          imagePath: 'assets/images/menu/cola.jpg'),
      MenuItem(
          name: 'Pepsi',
          price: 2.5,
          emoji: '🥤',
          imagePath: 'assets/images/menu/pepsi.jpg'),
      MenuItem(
          name: 'Still Water',
          price: 1.5,
          emoji: '💧',
          imagePath: 'assets/images/menu/water.jpg'),
      MenuItem(
          name: 'Orange Juice',
          price: 3.0,
          emoji: '🍊',
          imagePath: 'assets/images/menu/orange_juice.jpg'),
    ],
    'Energy': [
      MenuItem(
          name: 'Red Bull',
          price: 3.5,
          emoji: '🔴',
          imagePath: 'assets/images/menu/red_bull.jpg'),
      MenuItem(
          name: 'Monster Energy',
          price: 3.5,
          emoji: '🟢',
          imagePath: 'assets/images/menu/monster.jpg'),
      MenuItem(
          name: 'Reign Storm',
          price: 4.0,
          emoji: '⚡',
          imagePath: 'assets/images/menu/reign.jpg'),
      MenuItem(
          name: 'Celsius Energy',
          price: 3.5,
          emoji: '🌊',
          imagePath: 'assets/images/menu/celsius.jpg'),
    ],
    'Tea': [
      MenuItem(
          name: 'Green Tea',
          price: 2.0,
          emoji: '🍵',
          imagePath: 'assets/images/menu/green_tea.jpg'),
      MenuItem(
          name: 'Black Tea',
          price: 2.0,
          emoji: '🫖',
          imagePath: 'assets/images/menu/tea.jpg'),
      MenuItem(
          name: 'Mint Tea',
          price: 2.5,
          emoji: '🌿',
          imagePath: 'assets/images/menu/mint_tea.jpg'),
      MenuItem(
          name: 'Lemon Tea',
          price: 2.5,
          emoji: '🍋',
          imagePath: 'assets/images/menu/lemon_tea.jpg'),
    ],
    'Sweets': [
      MenuItem(
          name: 'Chocolate Bar',
          price: 1.5,
          emoji: '🍫',
          imagePath: 'assets/images/menu/chocolate.jpg'),
      MenuItem(
          name: 'Gummy Bears',
          price: 2.0,
          emoji: '🐻',
          imagePath: 'assets/images/menu/gummy_bears.jpg'),
      MenuItem(
          name: 'Chips (Lays)',
          price: 2.0,
          emoji: '🍟',
          imagePath: 'assets/images/menu/chips.jpg'),
      MenuItem(
          name: 'Popcorn',
          price: 2.5,
          emoji: '🍿',
          imagePath: 'assets/images/menu/popcorn.jpg'),
    ],
  };

  // ─── EVENTS ───────────────────────────────────────────────────────────────
  static const List<EventItem> events = [
    EventItem(
      id: 'skyrim_tournament',
      title: 'Elder Scrolls V: Skyrim Tournament',
      date: '05.03.2026',
      time: '15:00',
      imagePath: 'assets/images/events/event1.png',
      description:
          'The legendary Skyrim Tournament is back! Compete in speed runs, challenge dungeons, and showcase your skills. Prizes for top 3 finishers.',
    ),
    EventItem(
      id: 'dragon_age_origins',
      title: 'Dragon Age: Origins Tournament',
      date: '15.03.2026',
      time: '12:00',
      imagePath: 'assets/images/events/event2.png',
      description:
          'Prove your tactical mastery in Dragon Age: Origins. Build the ultimate party, defeat the Archdemon, and claim the championship title.',
    ),
    EventItem(
      id: 'fifa25',
      title: 'FIFA 25 Championship',
      date: '22.03.2026',
      time: '14:00',
      imagePath: 'assets/images/events/event3.png',
      description:
          'The biggest football gaming event of the year! Single elimination bracket, 32 players, with £200 prize pool for the winner.',
    ),
    EventItem(
      id: 'cs2_cup',
      title: 'CS2 Cup',
      date: '10.04.2026',
      time: '18:00',
      imagePath: 'assets/images/events/event4.png',
      description:
          'The ultimate Counter-Strike 2 team competition. 5v5 format, competitive maps, and serious bragging rights. Register your squad now.',
    ),
  ];

  // ─── ACHIEVEMENTS ─────────────────────────────────────────────────────────
  static const List<Achievement> achievements = [
    Achievement(
        id: '6',
        title: 'First visit',
        icon: '👋',
        type: AchievementType.totalVisits,
        target: 1),
    Achievement(
        id: '8',
        title: 'Visit 5 times',
        icon: '⭐',
        type: AchievementType.totalVisits,
        target: 5),
    Achievement(
        id: '9',
        title: 'Visit 10 times',
        icon: '💫',
        type: AchievementType.totalVisits,
        target: 10),
    Achievement(
        id: '10',
        title: 'Visit 20 times',
        icon: '💎',
        type: AchievementType.totalVisits,
        target: 20),
    Achievement(
        id: '1',
        title: 'Come to the club 5 days in a row',
        icon: '🔥',
        type: AchievementType.consecutiveDays,
        target: 5),
    Achievement(
        id: '2',
        title: 'Visit the club 10 times this month',
        icon: '📅',
        type: AchievementType.monthVisits,
        target: 10),
    Achievement(
        id: '3',
        title: 'Visit every day for a month (30 days)',
        icon: '🏆',
        type: AchievementType.monthDays,
        target: 30),
    Achievement(
        id: '11',
        title: 'Visit 100 times in a year',
        icon: '👑',
        type: AchievementType.yearVisits,
        target: 100),
    Achievement(
        id: '4',
        title: 'Buy 3 night passes per week',
        icon: '🌙',
        type: AchievementType.manual,
        target: 3),
    Achievement(
        id: '5',
        title: 'Come 3 times on weekdays before 18:00',
        icon: '⏰',
        type: AchievementType.manual,
        target: 3),
    Achievement(
        id: '7',
        title: 'First tournament visit',
        icon: '🎮',
        type: AchievementType.manual,
        target: 1),
  ];

  // ─── CLUBS ────────────────────────────────────────────────────────────────
  static const List<Club> clubs = [
    Club(
      id: '1',
      name: 'GoldenBezz — Oxford Street',
      address: '123 Oxford Street, London, W1D 2HG',
      phone: '+44 20 7946 0101',
      lat: 51.5152,
      lng: -0.1418,
    ),
    Club(
      id: '2',
      name: 'GoldenBezz — Canary Wharf',
      address: '45 Bank Street, London, E14 5NR',
      phone: '+44 20 7946 0202',
      lat: 51.5054,
      lng: -0.0235,
    ),
    Club(
      id: '3',
      name: 'GoldenBezz — Shoreditch',
      address: '87 Brick Lane, London, E1 6QL',
      phone: '+44 20 7946 0303',
      lat: 51.5225,
      lng: -0.0718,
    ),
  ];

  // ─── GAMES ────────────────────────────────────────────────────────────────
  static const List<GameGenre> gameGenres = [
    GameGenre(
        name: 'Shooter',
        emoji: '🎯',
        playerCount: '25 million monthly active players',
        examples: ['CS2', 'Valorant', 'Call of Duty', 'Battlefield']),
    GameGenre(
        name: 'MMO RPG',
        emoji: '⚔️',
        playerCount: '115 million monthly active players',
        examples: [
          'World of Warcraft',
          'Final Fantasy XIV',
          'Elder Scrolls Online'
        ]),
    GameGenre(
        name: 'Survivor',
        emoji: '🧟',
        playerCount: '140 million monthly active players',
        examples: ['DayZ', 'Rust', 'Project Zomboid', 'Escape from Tarkov']),
    GameGenre(
        name: 'Battle Royale',
        emoji: '💥',
        playerCount: '350 million registered players worldwide',
        examples: ['Fortnite', 'PUBG', 'Apex Legends', 'Warzone']),
    GameGenre(
        name: 'Sports',
        emoji: '⚽',
        playerCount: '30 million monthly active players',
        examples: ['FIFA 25', 'NBA 2K25', 'eFootball', 'F1 24']),
    GameGenre(
        name: 'Racing',
        emoji: '🏎️',
        playerCount: '20 million monthly active players',
        examples: ['Forza Horizon 5', 'Gran Turismo 7', 'Need for Speed']),
    GameGenre(
        name: 'Fighting',
        emoji: '🥊',
        playerCount: '15 million monthly active players',
        examples: ['Street Fighter 6', 'Mortal Kombat 1', 'Tekken 8']),
  ];
}
