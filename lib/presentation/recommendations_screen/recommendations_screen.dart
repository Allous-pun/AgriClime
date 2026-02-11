import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/category_filter_chip_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/recommendation_card_widget.dart';
import './widgets/seasonal_calendar_widget.dart';

/// Recommendations Screen - Climate-smart farming advice with personalized content
/// Accessible via tab bar navigation with search, filters, and interactive calendar
class RecommendationsScreen extends StatefulWidget {
  const RecommendationsScreen({Key? key}) : super(key: key);

  @override
  State<RecommendationsScreen> createState() => _RecommendationsScreenState();
}

class _RecommendationsScreenState extends State<RecommendationsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  bool _showCalendar = false;
  List<Map<String, dynamic>> _savedRecommendations = [];

  // Mock recommendations data
  final List<Map<String, dynamic>> _allRecommendations = [
    {
      "id": 1,
      "title": "Optimal Maize Planting Window",
      "description":
          "Current soil moisture levels are ideal for maize planting. Begin land preparation and seed selection for maximum germination rates.",
      "category": "Planting",
      "timeline": "Next 7-14 days",
      "difficulty": "Easy",
      "isUrgent": true,
      "cropType": "Maize",
      "season": "Rainy",
      "implementationTime": "Short-term",
      "resources": ["Seeds", "Fertilizer", "Planting tools"],
      "expectedOutcome": "85-90% germination rate with proper spacing",
      "steps": [
        "Test soil moisture - should be 60-70% field capacity",
        "Clear land and create furrows 75cm apart",
        "Apply basal fertilizer (DAP) at 50kg per acre",
        "Plant 2-3 seeds per hole at 25cm spacing",
        "Cover lightly with soil and mulch if available",
      ],
    },
    {
      "id": 2,
      "title": "Drought-Resistant Crop Selection",
      "description":
          "Weather forecasts indicate below-average rainfall. Consider switching to drought-tolerant varieties like sorghum or millet for this season.",
      "category": "Crop Selection",
      "timeline": "Before next planting season",
      "difficulty": "Medium",
      "isUrgent": false,
      "cropType": "Multiple",
      "season": "Dry",
      "implementationTime": "Medium-term",
      "resources": ["Drought-resistant seeds", "Soil amendments"],
      "expectedOutcome": "30-40% better yield under water stress conditions",
      "steps": [
        "Assess historical rainfall patterns for your area",
        "Source certified drought-resistant seed varieties",
        "Prepare land with organic matter to improve water retention",
        "Plan for supplementary irrigation if possible",
        "Monitor crop water stress indicators regularly",
      ],
    },
    {
      "id": 3,
      "title": "Precision Irrigation Scheduling",
      "description":
          "Optimize water usage with targeted irrigation during critical growth stages. Current evapotranspiration rates suggest irrigation every 5-7 days.",
      "category": "Irrigation",
      "timeline": "Ongoing - Weekly schedule",
      "difficulty": "Medium",
      "isUrgent": false,
      "cropType": "All",
      "season": "All",
      "implementationTime": "Ongoing",
      "resources": ["Irrigation system", "Water source", "Moisture meter"],
      "expectedOutcome": "20-30% water savings with maintained yields",
      "steps": [
        "Check soil moisture at root depth (15-20cm)",
        "Irrigate when moisture drops below 50% field capacity",
        "Apply 25-30mm water per irrigation event",
        "Irrigate early morning or late evening to reduce evaporation",
        "Adjust schedule based on rainfall and crop stage",
      ],
    },
    {
      "id": 4,
      "title": "Fall Armyworm Early Detection",
      "description":
          "Increased pest pressure detected in neighboring farms. Implement scouting protocols and prepare integrated pest management strategies.",
      "category": "Pest Management",
      "timeline": "Immediate action required",
      "difficulty": "Hard",
      "isUrgent": true,
      "cropType": "Maize",
      "season": "All",
      "implementationTime": "Immediate",
      "resources": ["Biopesticides", "Pheromone traps", "Protective equipment"],
      "expectedOutcome": "Reduce crop damage by 60-80% with early intervention",
      "steps": [
        "Scout fields twice weekly for egg masses and larvae",
        "Install pheromone traps at 4-5 per acre",
        "Apply biological control agents (Bt or NPV) at first sign",
        "Use chemical control only if infestation exceeds 20% plants",
        "Practice crop rotation and remove crop residues after harvest",
      ],
    },
    {
      "id": 5,
      "title": "Pre-Season Soil Preparation",
      "description":
          "Enhance soil fertility through organic matter incorporation and pH adjustment. Soil tests indicate low nitrogen and phosphorus levels.",
      "category": "Soil Preparation",
      "timeline": "4-6 weeks before planting",
      "difficulty": "Easy",
      "isUrgent": false,
      "cropType": "All",
      "season": "Pre-season",
      "implementationTime": "Short-term",
      "resources": ["Compost", "Lime", "Testing kit"],
      "expectedOutcome": "Improved soil structure and 15-25% yield increase",
      "steps": [
        "Conduct soil test for pH, N, P, K levels",
        "Apply lime if pH below 5.5 (2-3 tons per acre)",
        "Incorporate compost or manure (5-10 tons per acre)",
        "Deep plow to 20-25cm depth for better root penetration",
        "Allow 2-3 weeks for organic matter decomposition",
      ],
    },
    {
      "id": 6,
      "title": "Intercropping for Soil Health",
      "description":
          "Combine legumes with cereals to improve nitrogen fixation and reduce fertilizer costs. Recommended combinations: maize-beans or sorghum-cowpeas.",
      "category": "Crop Selection",
      "timeline": "Current planting season",
      "difficulty": "Medium",
      "isUrgent": false,
      "cropType": "Multiple",
      "season": "All",
      "implementationTime": "Medium-term",
      "resources": ["Multiple seed types", "Spacing guides"],
      "expectedOutcome": "30-50kg nitrogen per acre from biological fixation",
      "steps": [
        "Select compatible crop combinations based on growth habits",
        "Plant cereals first in rows 90cm apart",
        "Plant legumes between cereal rows after 2-3 weeks",
        "Maintain proper spacing to avoid competition",
        "Harvest legumes first, then cereals at maturity",
      ],
    },
    {
      "id": 7,
      "title": "Rainwater Harvesting Setup",
      "description":
          "Prepare for upcoming rainy season by installing simple rainwater collection systems. Captured water can supplement irrigation during dry spells.",
      "category": "Irrigation",
      "timeline": "Before rainy season starts",
      "difficulty": "Hard",
      "isUrgent": false,
      "cropType": "All",
      "season": "Pre-rainy",
      "implementationTime": "Long-term",
      "resources": ["Storage tanks", "Gutters", "Pipes", "Labor"],
      "expectedOutcome": "Collect 50-100 liters per square meter of roof area",
      "steps": [
        "Identify suitable collection surfaces (roofs, paved areas)",
        "Install gutters and downpipes to direct water flow",
        "Set up storage tanks (minimum 5000 liters capacity)",
        "Add filtration system to remove debris",
        "Connect to drip irrigation for efficient distribution",
      ],
    },
    {
      "id": 8,
      "title": "Post-Harvest Loss Reduction",
      "description":
          "Implement proper drying and storage techniques to minimize grain losses. Current humidity levels require immediate action for harvested crops.",
      "category": "Planting",
      "timeline": "Immediately after harvest",
      "difficulty": "Easy",
      "isUrgent": true,
      "cropType": "All",
      "season": "Post-harvest",
      "implementationTime": "Immediate",
      "resources": ["Drying mats", "Storage bags", "Moisture meter"],
      "expectedOutcome": "Reduce post-harvest losses from 30% to under 10%",
      "steps": [
        "Dry grains to 12-13% moisture content before storage",
        "Use raised platforms or mats for sun drying",
        "Store in airtight containers or hermetic bags",
        "Add natural pest deterrents (neem leaves, ash)",
        "Inspect stored grain monthly for pest damage",
      ],
    },
  ];

  // Mock farming activities for calendar
  final Map<DateTime, List<String>> _farmingActivities = {
    DateTime.now().add(Duration(days: 3)): [
      'Plant maize seeds',
      'Apply basal fertilizer',
    ],
    DateTime.now().add(Duration(days: 7)): ['First weeding', 'Check for pests'],
    DateTime.now().add(Duration(days: 14)): [
      'Top dressing fertilizer',
      'Irrigation check',
    ],
    DateTime.now().add(Duration(days: 21)): [
      'Pest scouting',
      'Thinning if needed',
    ],
    DateTime.now().add(Duration(days: 28)): [
      'Second weeding',
      'Disease monitoring',
    ],
    DateTime.now().add(Duration(days: 35)): [
      'Irrigation scheduling',
      'Nutrient assessment',
    ],
  };

  List<Map<String, dynamic>> get _filteredRecommendations {
    List<Map<String, dynamic>> filtered = _allRecommendations;

    // Apply search filter
    if (_searchController.text.isNotEmpty) {
      final searchTerm = _searchController.text.toLowerCase();
      filtered = filtered.where((rec) {
        final title = (rec['title'] as String).toLowerCase();
        final description = (rec['description'] as String).toLowerCase();
        final category = (rec['category'] as String).toLowerCase();
        return title.contains(searchTerm) ||
            description.contains(searchTerm) ||
            category.contains(searchTerm);
      }).toList();
    }

    // Apply category filter
    if (_selectedFilter != 'All') {
      if (_selectedFilter == 'Saved') {
        filtered = _savedRecommendations;
      } else if (_selectedFilter == 'Urgent') {
        filtered = filtered.where((rec) => rec['isUrgent'] == true).toList();
      } else {
        filtered = filtered
            .where((rec) => rec['category'] == _selectedFilter)
            .toList();
      }
    }

    // Sort by urgency
    filtered.sort((a, b) {
      final aUrgent = a['isUrgent'] as bool? ?? false;
      final bUrgent = b['isUrgent'] as bool? ?? false;
      if (aUrgent && !bUrgent) return -1;
      if (!aUrgent && bUrgent) return 1;
      return 0;
    });

    return filtered;
  }

  void _saveRecommendation(Map<String, dynamic> recommendation) {
    setState(() {
      if (!_savedRecommendations.any((r) => r['id'] == recommendation['id'])) {
        _savedRecommendations.add(recommendation);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Recommendation saved to favorites'),
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    });
  }

  void _dismissRecommendation(Map<String, dynamic> recommendation) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Recommendation dismissed'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _shareRecommendation(Map<String, dynamic> recommendation) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Share functionality - Opens system share sheet'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showRecommendationDetails(Map<String, dynamic> recommendation) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildDetailSheet(recommendation),
    );
  }

  Widget _buildDetailSheet(Map<String, dynamic> recommendation) {
    final theme = Theme.of(context);
    final steps = (recommendation['steps'] as List?)?.cast<String>() ?? [];
    final resources =
        (recommendation['resources'] as List?)?.cast<String>() ?? [];

    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle bar
              Container(
                margin: EdgeInsets.only(top: 1.h),
                width: 12.w,
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.4,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: EdgeInsets.all(6.w),
                  children: [
                    // Title
                    Text(
                      recommendation['title'] as String,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    // Category and difficulty
                    Row(
                      children: [
                        Chip(
                          label: Text(recommendation['category'] as String),
                          backgroundColor: theme.colorScheme.primary.withValues(
                            alpha: 0.2,
                          ),
                          labelStyle: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 2.w),
                        Chip(
                          label: Text(recommendation['difficulty'] as String),
                          backgroundColor: theme.colorScheme.secondary
                              .withValues(alpha: 0.2),
                          labelStyle: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 2.h),
                    // Description
                    Text(
                      recommendation['description'] as String,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 3.h),
                    // Timeline
                    _buildInfoSection(
                      theme,
                      'Implementation Timeline',
                      recommendation['timeline'] as String,
                      Icons.schedule,
                    ),
                    SizedBox(height: 2.h),
                    // Expected outcome
                    _buildInfoSection(
                      theme,
                      'Expected Outcome',
                      recommendation['expectedOutcome'] as String,
                      Icons.trending_up,
                    ),
                    SizedBox(height: 3.h),
                    // Required resources
                    Text(
                      'Required Resources',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    ...resources
                        .map(
                          (resource) => Padding(
                            padding: EdgeInsets.only(bottom: 1.h),
                            child: Row(
                              children: [
                                CustomIconWidget(
                                  iconName: 'check_circle',
                                  color: theme.colorScheme.tertiary,
                                  size: 20,
                                ),
                                SizedBox(width: 2.w),
                                Expanded(
                                  child: Text(
                                    resource,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: theme.colorScheme.onSurface,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                    SizedBox(height: 3.h),
                    // Step-by-step instructions
                    Text(
                      'Step-by-Step Instructions',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 1.h),
                    ...steps.asMap().entries.map((entry) {
                      final index = entry.key;
                      final step = entry.value;
                      return Padding(
                        padding: EdgeInsets.only(bottom: 2.h),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 8.w,
                              height: 8.w,
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '${index + 1}',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: theme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 3.w),
                            Expanded(
                              child: Text(
                                step,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    SizedBox(height: 2.h),
                    // Action buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                _shareRecommendation(recommendation),
                            icon: CustomIconWidget(
                              iconName: 'share',
                              color: theme.colorScheme.primary,
                              size: 20,
                            ),
                            label: Text('Share'),
                          ),
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              _saveRecommendation(recommendation);
                              Navigator.pop(context);
                            },
                            icon: CustomIconWidget(
                              iconName: 'bookmark',
                              color: theme.colorScheme.onPrimary,
                              size: 20,
                            ),
                            label: Text('Save'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoSection(
    ThemeData theme,
    String title,
    String content,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomIconWidget(
            iconName: icon.codePoint.toRadixString(16),
            color: theme.colorScheme.primary,
            size: 24,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: theme.colorScheme.primary,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  content,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredRecommendations = _filteredRecommendations;

    return Column(
      children: [
        // Custom AppBar content
        Container(
          padding: EdgeInsets.fromLTRB(4.w, 6.h, 4.w, 2.h),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            boxShadow: [
              BoxShadow(
                color: theme.shadowColor.withValues(alpha: 0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and calendar toggle
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recommendations',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: CustomIconWidget(
                      iconName: _showCalendar
                          ? 'calendar_today'
                          : 'calendar_month',
                      color: theme.colorScheme.primary,
                      size: 24,
                    ),
                    onPressed: () {
                      setState(() {
                        _showCalendar = !_showCalendar;
                      });
                    },
                    tooltip: _showCalendar ? 'Hide calendar' : 'Show calendar',
                  ),
                ],
              ),
              SizedBox(height: 2.h),
              // Search bar
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search farming topics...',
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(3.w),
                    child: CustomIconWidget(
                      iconName: 'search',
                      color: theme.colorScheme.onSurfaceVariant,
                      size: 24,
                    ),
                  ),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: CustomIconWidget(
                            iconName: 'clear',
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 20,
                          ),
                          onPressed: () {
                            setState(() {
                              _searchController.clear();
                            });
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: theme.colorScheme.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: theme.colorScheme.outline),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: theme.colorScheme.outline),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: theme.colorScheme.primary,
                      width: 2,
                    ),
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 1.5.h,
                  ),
                ),
                onChanged: (value) {
                  setState(() {});
                },
              ),
              SizedBox(height: 2.h),
              // Filter chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    CategoryFilterChipWidget(
                      label: 'All',
                      isSelected: _selectedFilter == 'All',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'All';
                        });
                      },
                    ),
                    CategoryFilterChipWidget(
                      label: 'Urgent',
                      isSelected: _selectedFilter == 'Urgent',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Urgent';
                        });
                      },
                      icon: Icons.warning,
                    ),
                    CategoryFilterChipWidget(
                      label: 'Saved',
                      isSelected: _selectedFilter == 'Saved',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Saved';
                        });
                      },
                      icon: Icons.bookmark,
                    ),
                    CategoryFilterChipWidget(
                      label: 'Planting',
                      isSelected: _selectedFilter == 'Planting',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Planting';
                        });
                      },
                      icon: Icons.eco,
                    ),
                    CategoryFilterChipWidget(
                      label: 'Irrigation',
                      isSelected: _selectedFilter == 'Irrigation',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Irrigation';
                        });
                      },
                      icon: Icons.water_drop,
                    ),
                    CategoryFilterChipWidget(
                      label: 'Pest Management',
                      isSelected: _selectedFilter == 'Pest Management',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Pest Management';
                        });
                      },
                      icon: Icons.bug_report,
                    ),
                    CategoryFilterChipWidget(
                      label: 'Soil Preparation',
                      isSelected: _selectedFilter == 'Soil Preparation',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Soil Preparation';
                        });
                      },
                      icon: Icons.landscape,
                    ),
                    CategoryFilterChipWidget(
                      label: 'Crop Selection',
                      isSelected: _selectedFilter == 'Crop Selection',
                      onTap: () {
                        setState(() {
                          _selectedFilter = 'Crop Selection';
                        });
                      },
                      icon: Icons.grass,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Content area
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(Duration(seconds: 1));
              setState(() {});
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Recommendations updated'),
                  duration: Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: _showCalendar
                ? ListView(
                    children: [
                      SeasonalCalendarWidget(
                        farmingActivities: _farmingActivities,
                      ),
                      SizedBox(height: 2.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Text(
                          'Recent Recommendations',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: theme.colorScheme.onSurface,
                          ),
                        ),
                      ),
                      SizedBox(height: 1.h),
                      ...filteredRecommendations.take(3).map((rec) {
                        return Slidable(
                          key: ValueKey(rec['id']),
                          endActionPane: ActionPane(
                            motion: ScrollMotion(),
                            children: [
                              SlidableAction(
                                onPressed: (context) =>
                                    _saveRecommendation(rec),
                                backgroundColor: theme.colorScheme.tertiary,
                                foregroundColor: theme.colorScheme.onPrimary,
                                icon: Icons.bookmark,
                                label: 'Save',
                              ),
                              SlidableAction(
                                onPressed: (context) =>
                                    _dismissRecommendation(rec),
                                backgroundColor: theme.colorScheme.error,
                                foregroundColor: theme.colorScheme.onError,
                                icon: Icons.delete,
                                label: 'Dismiss',
                              ),
                            ],
                          ),
                          child: RecommendationCardWidget(
                            recommendation: rec,
                            onTap: () => _showRecommendationDetails(rec),
                            onSave: () => _saveRecommendation(rec),
                            onDismiss: () => _dismissRecommendation(rec),
                          ),
                        );
                      }).toList(),
                    ],
                  )
                : filteredRecommendations.isEmpty
                ? EmptyStateWidget(
                    message: _searchController.text.isNotEmpty
                        ? 'No recommendations found for "${_searchController.text}"'
                        : 'No recommendations available',
                    actionLabel: 'Clear Filters',
                    onActionPressed: () {
                      setState(() {
                        _searchController.clear();
                        _selectedFilter = 'All';
                      });
                    },
                  )
                : ListView.builder(
                    padding: EdgeInsets.only(top: 1.h, bottom: 2.h),
                    itemCount: filteredRecommendations.length,
                    itemBuilder: (context, index) {
                      final recommendation = filteredRecommendations[index];
                      return Slidable(
                        key: ValueKey(recommendation['id']),
                        endActionPane: ActionPane(
                          motion: ScrollMotion(),
                          children: [
                            SlidableAction(
                              onPressed: (context) =>
                                  _saveRecommendation(recommendation),
                              backgroundColor: theme.colorScheme.tertiary,
                              foregroundColor: theme.colorScheme.onPrimary,
                              icon: Icons.bookmark,
                              label: 'Save',
                            ),
                            SlidableAction(
                              onPressed: (context) =>
                                  _dismissRecommendation(recommendation),
                              backgroundColor: theme.colorScheme.error,
                              foregroundColor: theme.colorScheme.onError,
                              icon: Icons.delete,
                              label: 'Dismiss',
                            ),
                          ],
                        ),
                        child: RecommendationCardWidget(
                          recommendation: recommendation,
                          onTap: () =>
                              _showRecommendationDetails(recommendation),
                          onSave: () => _saveRecommendation(recommendation),
                          onDismiss: () =>
                              _dismissRecommendation(recommendation),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
