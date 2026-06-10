import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fitness App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: const Color(0xFFF5F5F5)),
      home: const FitnessHomeScreen(),
    );
  }
}

// ─────────────────────────────────────────────
// Main Screen
// ─────────────────────────────────────────────
class FitnessHomeScreen extends StatefulWidget {
  const FitnessHomeScreen({super.key});

  @override
  State<FitnessHomeScreen> createState() => _FitnessHomeScreenState();
}

class _FitnessHomeScreenState extends State<FitnessHomeScreen> {
  int _selectedCategory = 0;
  final List<String> _categories = ['Hydration', 'Score', 'Calorie'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Header ──
              _buildHeader(),
              const SizedBox(height: 14),

              // ── Search ──
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: _buildSearchBar(),
              ),
              const SizedBox(height: 20),

              // ── Browse Category ──
              _buildSectionHeader('Browse Category', 'See All'),
              const SizedBox(height: 10),
              _buildCategoryChips(),
              const SizedBox(height: 20),

              // ── Workouts ──
              _buildSectionHeader('Workouts', 'See All'),
              const SizedBox(height: 10),
              _buildWorkoutCard(),
              const SizedBox(height: 20),

              // ── Diet & Nutrition ──
              _buildSectionHeader('Diet & Nutrition', 'See All'),
              const SizedBox(height: 10),
              _buildDietCard(),
              const SizedBox(height: 20),

              // ── Activities ──
              _buildSectionHeader('Activities', 'See All'),
              const SizedBox(height: 10),
              _buildActivitiesRow(),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Header ───────────────────────────────
  Widget _buildHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFF3A3A3C),
            child: ClipOval(
              child: Container(
                width: 52,
                height: 52,
                color: const Color(0xFF4A4A4C),
                child: const Icon(
                  Icons.person,
                  color: Colors.white70,
                  size: 28,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Text info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Jun 16, 2024',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 11,
                  ),
                ),
                const Text(
                  'Hello, Eren',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _statBadge('331kcal'),
                    const SizedBox(width: 8),
                    _statBadge('Hungry'),
                  ],
                ),
              ],
            ),
          ),
          // Bookmark icon
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFF3A3A3C),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.bookmark_outline,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFF3A3A3C),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white70, fontSize: 11),
      ),
    );
  }

  // ─── Search Bar ───────────────────────────
  Widget _buildSearchBar() {
    return Container(
      height: 46,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1E),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          const Icon(Icons.search, color: Colors.white54, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Search our food database...',
              style: TextStyle(
                color: Colors.white.withOpacity(0.35),
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Section Header ───────────────────────
  Widget _buildSectionHeader(String title, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
            ),
          ),
          Text(
            action,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF888888),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Category Chips ───────────────────────
  Widget _buildCategoryChips() {
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final selected = _selectedCategory == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFFF6B2B) : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: selected
                        ? const Color(0xFFFF6B2B).withOpacity(0.3)
                        : Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  if (index == 0) ...[
                    Icon(
                      Icons.water_drop,
                      size: 14,
                      color: selected ? Colors.white : const Color(0xFF888888),
                    ),
                    const SizedBox(width: 5),
                  ],
                  if (index == 1) ...[
                    Icon(
                      Icons.star,
                      size: 14,
                      color: selected ? Colors.white : const Color(0xFF888888),
                    ),
                    const SizedBox(width: 5),
                  ],
                  if (index == 2) ...[
                    Icon(
                      Icons.local_fire_department,
                      size: 14,
                      color: selected ? Colors.white : const Color(0xFF888888),
                    ),
                    const SizedBox(width: 5),
                  ],
                  Text(
                    _categories[index],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : const Color(0xFF555555),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ─── Workout Card ─────────────────────────
  Widget _buildWorkoutCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 180,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: const Color(0xFF2A2A2E),
        ),
        child: Stack(
          children: [
            // Background gradient overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    const Color(0xFF1A1A1E),
                    const Color(0xFF2A2A2E).withOpacity(0.7),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            // Decorative orange circle (simulating the dumbbell image area)
            Positioned(
              right: -20,
              top: -10,
              child: Container(
                width: 180,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFF6B2B).withOpacity(0.15),
                ),
              ),
            ),
            Positioned(
              right: 10,
              top: 20,
              child: Container(
                width: 130,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFF6B2B).withOpacity(0.2),
                ),
                child: const Icon(
                  Icons.fitness_center,
                  color: Color(0xFFFF6B2B),
                  size: 60,
                ),
              ),
            ),
            // Stats row
            Positioned(
              top: 16,
              left: 16,
              child: Row(
                children: [
                  _workoutBadge('25min'),
                  const SizedBox(width: 8),
                  _workoutBadge('412kcal'),
                ],
              ),
            ),
            // Title & subtitle
            Positioned(
              bottom: 16,
              left: 16,
              right: 100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Upper Strength 2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '8 Series Workout',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            // Play button
            Positioned(
              bottom: 16,
              right: 16,
              child: Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF6B2B),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _workoutBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ─── Diet Card ────────────────────────────
  Widget _buildDietCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Nutrition stats
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _nutritionStat('25g', 'Protein'),
                const SizedBox(height: 12),
                _nutritionStat('1g', 'Fats'),
              ],
            ),
            const SizedBox(width: 20),
            // Dish name & details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Salad & Egg',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '548kcal  •  20min',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            // Food image placeholder
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: const Color(0xFFF0F0F0),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        gradient: RadialGradient(
                          colors: [Color(0xFFE8F5E9), Color(0xFFF5F5F5)],
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.egg_alt,
                      size: 36,
                      color: Color(0xFFAABB99),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _nutritionStat(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A1A1A),
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
        ),
      ],
    );
  }

  // ─── Activities Row ───────────────────────
  Widget _buildActivitiesRow() {
    final activities = [
      {'label': '1h', 'color': const Color(0xFFFF6B2B), 'angle': -0.15},
      {'label': '69h', 'color': const Color(0xFF4A90D9), 'angle': 0.05},
      {'label': '1h', 'color': const Color(0xFF1C1C1E), 'angle': 0.12},
      {'label': '7h', 'color': const Color(0xFF34C759), 'angle': -0.08},
    ];

    return SizedBox(
      height: 130,
      child: Stack(
        clipBehavior: Clip.none,
        children: List.generate(activities.length, (index) {
          final item = activities[index];
          return Positioned(
            left: 16.0 + index * 60,
            top: index.isOdd ? 20 : 0,
            child: Transform.rotate(
              angle: (item['angle'] as double),
              child: Container(
                width: 90,
                height: 110,
                decoration: BoxDecoration(
                  color: item['color'] as Color,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: (item['color'] as Color).withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    item['label'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
