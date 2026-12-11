import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../core/snackbar.dart';
import '../data/food_data.dart';
import '../models/food_item.dart';
import '../widgets/category_chips.dart';
import '../widgets/food_card.dart';
import '../widgets/home_search_bar.dart';
import 'product_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  final _favourites = <String>{};

  String _category = FoodData.all;
  static const _homeTab = 0;
  static const _profileTab = 1;
  static const _favouritesTab = 4;

  int _tab = _homeTab;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleFavourite(String id) {
    setState(() {
      if (!_favourites.remove(id)) _favourites.add(id);
    });
  }

  void _comingSoon() => showAppSnackBar(context, 'Coming soon', isError: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: switch (_tab) {
          _homeTab => _buildMenu(context),
          _favouritesTab => _buildFavourites(context),
          _ => _buildComingSoon(context),
        },
      ),
      floatingActionButton: _AddButton(
        onPressed: () => setState(() => _tab = 2),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _BottomNav(
        currentIndex: _tab,
        onTap: (index) {
          if (index == _profileTab) {
            Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
            return;
          }
          setState(() => _tab = index);
        },
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    final items = FoodData.filter(
      category: _category,
      query: _searchController.text,
    );

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(child: _buildHeader(context)),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(19, 24, 19, 0),
          sliver: SliverToBoxAdapter(
            child: HomeSearchBar(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              onFilterTap: _comingSoon,
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 12),
            child: CategoryChips(
              categories: FoodData.categories,
              selected: _category,
              onSelected: (value) => setState(() => _category = value),
            ),
          ),
        ),
        _buildGrid(context, items, emptyText: 'No food found'),
      ],
    );
  }

  Widget _buildFavourites(BuildContext context) {
    final items = FoodData.items
        .where((item) => _favourites.contains(item.id))
        .toList();

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(19, 24, 19, 12),
          sliver: SliverToBoxAdapter(
            child: Text(
              'Favourites',
              style: GoogleFonts.roboto(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
          ),
        ),
        _buildGrid(
          context,
          items,
          emptyText:
              'No favourites yet.\nTap the ♡ on a burger to add it here.',
        ),
      ],
    );
  }

  Widget _buildGrid(
    BuildContext context,
    List<FoodItem> items, {
    required String emptyText,
  }) {
    if (items.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: Center(
          child: Text(
            emptyText,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: AppColors.textGrey),
          ),
        ),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(19, 12, 19, 24),
      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          mainAxisExtent: 225,
          crossAxisSpacing: 22,
          mainAxisSpacing: 22,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return FoodCard(
            item: item,
            isFavourite: _favourites.contains(item.id),
            onFavouriteTap: () => _toggleFavourite(item.id),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ProductScreen(item: item)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(19, 24, 19, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Foodgo', style: AppTheme.logo()),
                Text(
                  'Order your favourite food!',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.asset(
              'assets/img/Mask group.png',
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComingSoon(BuildContext context) {
    return Center(
      child: Text(
        'Coming soon',
        style: Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(color: AppColors.textGrey),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: AppColors.primary,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      height: 70,
      padding: EdgeInsets.zero,
      child: Row(
        children: [
          _item(0, Icons.home_outlined, Icons.home, 'Home'),
          _item(1, Icons.person_outline, Icons.person, 'Profile'),
          const SizedBox(width: 80),
          _item(3, Icons.chat_bubble_outline, Icons.chat_bubble, 'Messages'),
          _item(4, Icons.favorite_border, Icons.favorite, 'Favourites'),
        ],
      ),
    );
  }

  Widget _item(int index, IconData icon, IconData activeIcon, String label) {
    final selected = index == currentIndex;
    return Expanded(
      child: IconButton(
        tooltip: label,
        onPressed: () => onTap(index),
        icon: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(selected ? activeIcon : icon, color: Colors.white, size: 28),
            const SizedBox(height: 4),
            CircleAvatar(
              radius: 2.5,
              backgroundColor: selected ? Colors.white : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 66,
      child: FloatingActionButton(
        onPressed: onPressed,
        tooltip: 'Add',
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 6,
        shape: const CircleBorder(),
        child: const Icon(Icons.add_rounded, size: 36),
      ),
    );
  }
}
