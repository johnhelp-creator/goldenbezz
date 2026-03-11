import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../data/app_data.dart';
import '../../models/models.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: AppData.menuItems.keys.length,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios,
                color: AppColors.gold, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
          centerTitle: true,
          title: const Text(
            'MENU',
            style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 1.5),
          ),
          bottom: TabBar(
            isScrollable: true,
            indicatorColor: AppColors.gold,
            labelColor: AppColors.gold,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorWeight: 3,
            tabs: AppData.menuItems.keys
                .map((k) => Tab(text: k.toUpperCase()))
                .toList(),
          ),
        ),
        body: TabBarView(
          children: AppData.menuItems.keys.map((category) {
            final items = AppData.menuItems[category]!;
            return _AnimatedMenuGrid(items: items, key: ValueKey(category));
          }).toList(),
        ),
      ),
    );
  }
}

class _AnimatedMenuGrid extends StatefulWidget {
  final List<MenuItem> items;
  const _AnimatedMenuGrid({super.key, required this.items});

  @override
  State<_AnimatedMenuGrid> createState() => _AnimatedMenuGridState();
}

class _AnimatedMenuGridState extends State<_AnimatedMenuGrid>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.82,
      ),
      itemCount: widget.items.length,
      itemBuilder: (context, i) {
        final delay = i * 0.15;
        final begin = delay.clamp(0.0, 0.7);
        final end = (begin + 0.3).clamp(0.0, 1.0);
        final animation = CurvedAnimation(
          parent: _ctrl,
          curve: Interval(begin, end, curve: Curves.easeOutCubic),
        );
        return AnimatedBuilder(
          animation: animation,
          builder: (_, child) => Transform.translate(
            offset: Offset(0, 30 * (1 - animation.value)),
            child: Opacity(
              opacity: animation.value,
              child: child,
            ),
          ),
          child: _MenuGridCard(item: widget.items[i]),
        );
      },
    );
  }
}

class _MenuGridCard extends StatelessWidget {
  final MenuItem item;
  const _MenuGridCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image area
          Expanded(
            child: ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(15)),
              child: item.imagePath != null
                  ? Image.asset(
                      item.imagePath!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.cardDark,
                        child: Center(
                          child: Text(item.emoji,
                              style: const TextStyle(fontSize: 36)),
                        ),
                      ),
                    )
                  : Container(
                      color: AppColors.cardDark,
                      child: Center(
                        child: Text(item.emoji,
                            style: const TextStyle(fontSize: 36)),
                      ),
                    ),
            ),
          ),
          // Info area
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '£${item.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.gold,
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
