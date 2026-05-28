import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/spacing.dart';
import '../viewmodel/internship_provider.dart';
import '../components/cards/internship_card.dart';
import '../components/common/loading_widget.dart';

class InternshipsScreen extends ConsumerStatefulWidget {
  const InternshipsScreen({super.key});

  @override
  ConsumerState<InternshipsScreen> createState() => _InternshipsScreenState();
}

class _InternshipsScreenState extends ConsumerState<InternshipsScreen> {
  late TextEditingController _searchController;
  bool _isSearchFocused = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final activeFilter = ref.watch(activeFilterProvider);
    final filteredInternships = ref.watch(filteredInternshipsProvider);
    final trendingInternships = ref.watch(trendingInternshipsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Explore',
          style: AppTextStyles.display.copyWith(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.black),
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find your dream opportunity',
                    style: AppTextStyles.bodyLarge.copyWith(color: AppColors.muted),
                  ).animate().fadeIn().slideY(begin: 0.1),
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Premium Search Bar
                  Row(
                    children: [
                      Expanded(
                        child: Focus(
                          onFocusChange: (focus) => setState(() => _isSearchFocused = focus),
                          child: AnimatedContainer(
                            duration: 200.ms,
                            decoration: BoxDecoration(
                              color: _isSearchFocused ? Colors.white : AppColors.surface,
                              borderRadius: BorderRadius.circular(AppBorderRadius.xl),
                              border: Border.all(
                                color: _isSearchFocused ? AppColors.accent : AppColors.border,
                                width: _isSearchFocused ? 2 : 1.5,
                              ),
                              boxShadow: _isSearchFocused
                                  ? [BoxShadow(color: AppColors.accent.withOpacity(0.1), blurRadius: 15, offset: const Offset(0, 5))]
                                  : [],
                            ),
                            child: TextField(
                              controller: _searchController,
                              onChanged: (value) => ref.read(searchQueryProvider.notifier).state = value,
                              decoration: InputDecoration(
                                hintText: 'Search internships...',
                                prefixIcon: Icon(Icons.search_rounded, color: _isSearchFocused ? AppColors.accent : AppColors.muted),
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Container(
                        height: 56, width: 56,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(colors: AppColors.primaryGradient),
                          borderRadius: BorderRadius.circular(AppBorderRadius.xl),
                          boxShadow: [
                            BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 4))
                          ],
                        ),
                        child: const Icon(Icons.tune_rounded, color: Colors.white),
                      ),
                    ],
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
                  
                  const SizedBox(height: AppSpacing.xl),
                  
                  // Filter Pills
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    child: Row(
                      children: ['All', 'Featured', 'Trending', 'Remote'].map((filter) {
                        final isSelected = activeFilter == filter.toLowerCase();
                        return Padding(
                          padding: const EdgeInsets.only(right: AppSpacing.md),
                          child: GestureDetector(
                            onTap: () {
                              ref.read(activeFilterProvider.notifier).state = filter.toLowerCase();
                              ref.read(searchQueryProvider.notifier).state = '';
                              _searchController.clear();
                            },
                            child: AnimatedContainer(
                              duration: 300.ms,
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                gradient: isSelected ? const LinearGradient(colors: AppColors.accentGradient) : null,
                                color: isSelected ? null : Colors.white,
                                borderRadius: BorderRadius.circular(AppBorderRadius.full),
                                border: Border.all(color: isSelected ? Colors.transparent : AppColors.border, width: 1.5),
                                boxShadow: isSelected 
                                  ? [BoxShadow(color: AppColors.accent.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))]
                                  : [],
                              ),
                              child: Text(
                                filter,
                                style: AppTextStyles.label.copyWith(
                                  color: isSelected ? Colors.white : AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ).animate().fadeIn(delay: 200.ms),
                  
                  const SizedBox(height: AppSpacing.xl2),
                ],
              ),
            ),
          ),
          
          if (activeFilter == 'all') ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: Row(
                  children: [
                    const Icon(Icons.local_fire_department_rounded, color: AppColors.warning, size: 24),
                    const SizedBox(width: AppSpacing.sm),
                    Text('Trending Now', style: AppTextStyles.heading.copyWith(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.black)),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: trendingInternships.when(
                data: (internships) => Container(
                  height: 260,
                  margin: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    itemCount: internships.length,
                    itemBuilder: (context, index) {
                      final i = internships[index];
                      return Container(
                        width: 280,
                        margin: const EdgeInsets.only(right: AppSpacing.lg),
                        padding: const EdgeInsets.all(AppSpacing.xl),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: AppColors.primaryGradient,
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(AppBorderRadius.xl2),
                          boxShadow: [
                            BoxShadow(color: AppColors.primary.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10))
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
                                  child: Text(i.logo, style: const TextStyle(fontSize: 24)),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(8)),
                                  child: Text('${i.matchPercentage}% Match', style: AppTextStyles.caption.copyWith(color: Colors.white, fontWeight: FontWeight.w900)),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Text(i.position, style: AppTextStyles.subheading.copyWith(color: Colors.white, fontWeight: FontWeight.w800)),
                            const SizedBox(height: 4),
                            Text(i.company, style: AppTextStyles.body.copyWith(color: Colors.white.withOpacity(0.7))),
                            const Spacer(),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.location_on_rounded, color: AppColors.accent, size: 14),
                                    const SizedBox(width: 4),
                                    Text(i.location, style: AppTextStyles.caption.copyWith(color: Colors.white.withOpacity(0.7))),
                                  ],
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                                  child: Text('View', style: AppTextStyles.label.copyWith(color: AppColors.primary, fontWeight: FontWeight.w800)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ).animate().scale(delay: (index * 100).ms, duration: 400.ms, curve: Curves.easeOutBack);
                    },
                  ),
                ),
                loading: () => const SizedBox(height: 260, child: LoadingWidget()),
                error: (err, _) => Text('Error: $err'),
              ),
            ),
          ],
          
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, AppSpacing.lg),
              child: Text(
                activeFilter == 'all' ? 'Recommended for you' : 'Filtered Results',
                style: AppTextStyles.heading.copyWith(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.black),
              ),
            ),
          ),
          
          filteredInternships.when(
            data: (internships) {
              if (internships.isEmpty) {
                return const SliverFillRemaining(child: Center(child: Text('No internships found')));
              }
              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final i = internships[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                        child: InternshipCard(
                          logo: i.logo,
                          company: i.company,
                          position: i.position,
                          location: i.location,
                          salary: i.salary,
                          skills: i.skills,
                          matchPercentage: i.matchPercentage,
                          onApply: () => setState(() => i.applied = true),
                          onBookmark: () => setState(() => i.saved = !i.saved),
                          isBookmarked: i.saved,
                        ).animate().fadeIn(delay: (index * 50).ms).slideY(begin: 0.1),
                      );
                    },
                    childCount: internships.length,
                  ),
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(child: LoadingWidget()),
            error: (err, _) => SliverToBoxAdapter(child: Text('Error: $err')),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}
