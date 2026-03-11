import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../theme/app_theme.dart';
import '../../widgets/top_bar.dart';
import '../../data/app_data.dart';
import '../../models/models.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  Club? _selectedClub;

  Future<void> _openMaps(Club club) async {
    // geo: URI opens Google Maps / any navigation app natively on Android
    final geoUri = Uri.parse(
        'geo:${club.lat},${club.lng}?q=${club.lat},${club.lng}(${Uri.encodeComponent(club.name)})');
    if (await canLaunchUrl(geoUri)) {
      await launchUrl(geoUri, mode: LaunchMode.externalApplication);
      return;
    }
    // Fallback: Google Maps website (iOS / desktop)
    final webUrl = Uri.parse(
        'https://www.google.com/maps/dir/?api=1&destination=${club.lat},${club.lng}');
    if (await canLaunchUrl(webUrl)) {
      await launchUrl(webUrl, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _openAllClubs() async {
    final url = Uri.parse(
        'https://www.google.com/maps/search/GoldenBezz+Gaming+Club+London');
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final clubs = AppData.clubs;

    // Compute centre as average of all club coords
    final avgLat = clubs.map((c) => c.lat).reduce((a, b) => a + b) / clubs.length;
    final avgLng = clubs.map((c) => c.lng).reduce((a, b) => a + b) / clubs.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const TopBar(title: 'GoldenBezz', showBack: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Description + map card
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    // Text section
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'GoldenBezz is a high-end computer gaming club designed for true players.\n'
                        'Top-tier PCs, immersive atmosphere, tournaments, night battles, and exclusive rewards — '
                        'everything you need to level up your game.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                          height: 1.6,
                        ),
                      ),
                    ),
                    // Map fills remaining space
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(18),
                          bottomRight: Radius.circular(18),
                        ),
                        child: Stack(
                          children: [
                            ColorFiltered(
                              colorFilter: const ColorFilter.matrix([
                                0.2126, 0.7152, 0.0722, 0, 0,
                                0.2126, 0.7152, 0.0722, 0, 0,
                                0.2126, 0.7152, 0.0722, 0, 0,
                                0,      0,      0,      1, 0,
                              ]),
                              child: FlutterMap(
                                options: MapOptions(
                                  initialCenter: LatLng(avgLat, avgLng),
                                  initialZoom: 12,
                                  interactionOptions: const InteractionOptions(
                                    flags: InteractiveFlag.none,
                                  ),
                                  onTap: (_, __) =>
                                      setState(() => _selectedClub = null),
                                ),
                                children: [
                                  TileLayer(
                                    urlTemplate:
                                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                    userAgentPackageName: 'com.goldenbezz.app',
                                  ),
                                  MarkerLayer(
                                    markers: clubs.map((club) {
                                      final isSelected =
                                          _selectedClub?.id == club.id;
                                      return Marker(
                                        point: LatLng(club.lat, club.lng),
                                        width: 40,
                                        height: 48,
                                        child: GestureDetector(
                                          onTap: () => setState(
                                              () => _selectedClub = club),
                                          child: Column(
                                            children: [
                                              Container(
                                                width: 28,
                                                height: 28,
                                                decoration: BoxDecoration(
                                                  color: isSelected
                                                      ? AppColors.gold
                                                      : AppColors.card,
                                                  shape: BoxShape.circle,
                                                  border: Border.all(
                                                      color: AppColors.gold,
                                                      width: 2),
                                                ),
                                                child: Icon(
                                                  Icons.videogame_asset,
                                                  size: 14,
                                                  color: isSelected
                                                      ? AppColors.background
                                                      : AppColors.gold,
                                                ),
                                              ),
                                              // pin tail
                                              Container(
                                                width: 2,
                                                height: 10,
                                                color: AppColors.gold,
                                              ),
                                            ],
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                            ),
                            // Club info popup
                            if (_selectedClub != null)
                              Positioned(
                                bottom: 12,
                                left: 12,
                                right: 12,
                                child: _ClubInfoCard(
                                  club: _selectedClub!,
                                  onNavigate: () =>
                                      _openMaps(_selectedClub!),
                                  onClose: () =>
                                      setState(() => _selectedClub = null),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Open all clubs in Maps button
            SizedBox(
              width: double.infinity,
              height: 54,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEFC45A), Color(0xFFD4A017)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold.withOpacity(0.45),
                      blurRadius: 16,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    onTap: _openAllClubs,
                    borderRadius: BorderRadius.circular(14),
                    splashColor: Colors.white.withOpacity(0.1),
                    child: const Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Find all clubs on map',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.background),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.location_on,
                              size: 20, color: AppColors.background),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _ClubInfoCard extends StatelessWidget {
  final Club club;
  final VoidCallback onNavigate;
  final VoidCallback onClose;

  const _ClubInfoCard({
    required this.club,
    required this.onNavigate,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gold.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: AppColors.gold, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  club.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  club.address,
                  style: const TextStyle(
                      fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onNavigate,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Navigate',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppColors.background,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: onClose,
            child: const Icon(Icons.close,
                size: 18, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
