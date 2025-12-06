import 'package:assignment/ui/screens/job_list/widget/job_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/job_provider.dart';
import 'widget/job_filter_dialog.dart';
import 'widget/filter_chip.dart';
import 'widget/job_search_bar.dart'; 

class JobListingScreen extends StatefulWidget {
  const JobListingScreen({super.key});

  @override
  State<JobListingScreen> createState() => _JobListingScreenState();
}

class _JobListingScreenState extends State<JobListingScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<JobProvider>().loadJobs();
    });
  }

  Future<void> _loadJobs() async {
    await context.read<JobProvider>().loadJobs(
      search: _searchController.text.isEmpty ? null : _searchController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6B00),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => {},
        ),
        title: const Text(
          'ការងារ',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            color: const Color(0xFFFF6B00),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              children: [
                // Search Bar - Now using the component
                JobSearchBar(
                  controller: _searchController,
                  onSearch: _loadJobs,
                ),
                const SizedBox(height: 12),

                // Filter Buttons
                Consumer<JobProvider>(
                  builder: (context, provider, child) {
                    return Row(
                      children: [
                        Expanded(
                          child: JobFilterChip(
                            icon: Icons.location_on_outlined,
                            label: 'ទីតាំង',
                            isActive: provider.selectedLocations.isNotEmpty,
                            onTap: () => _showFilterDialog('location'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: JobFilterChip(
                            icon: Icons.business_center,
                            label: 'ប្រភេទការងារ',
                            isActive: provider.selectedWorkTypes.isNotEmpty,
                            onTap: () => _showFilterDialog('workType'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: JobFilterChip(
                            icon: Icons.trending_up_outlined,
                            label: 'បទពិសោធន៍',
                            isActive: provider.selectedExperiences.isNotEmpty,
                            onTap: () => _showFilterDialog('experience'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: () => _showFilterDialog('all'),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            child: const Icon(
                              Icons.tune,
                              size: 20,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                // Active filters indicator
                Consumer<JobProvider>(
                  builder: (context, provider, child) {
                    if (provider.activeFilterCount == 0) {
                      return const SizedBox.shrink();
                    }

                    return Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.filter_list,
                                  color: Colors.white,
                                  size: 16,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  '${provider.activeFilterCount} filters • ${provider.filteredJobs.length} jobs',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // Job List
          Expanded(
            child: Consumer<JobProvider>(
              builder: (context, provider, child) {
                return provider.jobListState.when(
                  empty: () => const Center(child: Text('No data')),
                  loading:
                      () => const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFFF6B00),
                        ),
                      ),
                  error:
                      (error) => Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Error loading jobs',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                              ),
                              child: Text(
                                error.toString(),
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              onPressed: _loadJobs,
                              icon: const Icon(Icons.refresh, size: 20),
                              label: const Text('Retry'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF6B00),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  success: (data) {
                    final displayJobs =
                        provider.activeFilterCount > 0
                            ? provider.filteredJobs
                            : data.results;

                    if (displayJobs.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.work_outline,
                              size: 64,
                              color: Colors.grey[400],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Job not found',
                              style: TextStyle(
                                color: Colors.grey[700],
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            if (provider.activeFilterCount > 0)
                              TextButton(
                                onPressed: () => provider.clearAllFilters(),
                                child: const Text(
                                  'Clear filters',
                                  style: TextStyle(color: Color(0xFFFF6B00)),
                                ),
                              ),
                          ],
                        ),
                      );
                    }

                    return RefreshIndicator(
                      onRefresh: _loadJobs,
                      color: const Color(0xFFFF6B00),
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: displayJobs.length,
                        itemBuilder: (context, index) {
                          final job = displayJobs[index];
                          return JobCard(
                            job: job,
                            onTap: () {},
                            onBookmark: () {
                              provider.toggleBookmark(job.id);
                              _showBookmarkSnackbar(
                                provider.isBookmarked(job.id),
                              );
                            },
                            isBookmarked: provider.isBookmarked(job.id),
                          );
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(String filterType) async {
    final provider = context.read<JobProvider>();

    // Prepare filter data based on type
    final filterData = _getFilterData(filterType, provider);

    // Show dialog (UI)
    final result = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => JobFilterDialog(
            title: filterData.title,
            options: filterData.options,
            selectedValues: filterData.selectedValues,
            multiSelect: filterType != 'all',
          ),
    );

    // Send result to provider (State Management)
    if (result != null && mounted) {
      _applyFilter(filterType, result, provider);
    }
  }

  // Helper method to get filter configuration
  _FilterData _getFilterData(String filterType, JobProvider provider) {
    switch (filterType) {
      case 'location':
        return _FilterData(
          title: 'ជ្រើសរើសទីតាំង',
          selectedValues: provider.selectedLocations,
          options:
              provider.availableProvinces.isEmpty
                  ? [
                    FilterOption(
                      label: 'គ្មានទីតាំង',
                      value: 'none',
                      icon: Icons.info_outline,
                    ),
                  ]
                  : provider.availableProvinces
                      .map(
                        (province) => FilterOption(
                          label: province,
                          value: province,
                        ),
                      )
                      .toList(),
        );

      case 'workType':
        return _FilterData(
          title: 'ជ្រើសរើសប្រភេទការងារ',
          selectedValues: provider.selectedWorkTypes,
          options:
              provider.availableWorkTypes.isEmpty
                  ? [
                    FilterOption(
                      label: 'គ្មានប្រភេទការងារ',
                      value: 'none',
                      icon: Icons.info_outline,
                    ),
                  ]
                  : provider.availableWorkTypes
                      .map(
                        (workType) => FilterOption(
                          label: workType.name ?? 'Unknown',
                          value: workType.id.toString(),
                          icon: Icons.work_outline,
                        ),
                      )
                      .toList(),
        );

      case 'experience':
        return _FilterData(
          title: 'កម្រិតបទពិសោធន៍',
          selectedValues: provider.selectedExperiences,
          options: [
            FilterOption(
              label: 'Entry Level',
              value: 'entry',
              icon: Icons.person,
            ),
            FilterOption(
              label: 'Junior (1-2 years)',
              value: 'junior',
              icon: Icons.person_outline,
            ),
            FilterOption(
              label: 'Mid-level (3-5 years)',
              value: 'mid',
              icon: Icons.people_outline,
            ),
            FilterOption(
              label: 'Senior (5+ years)',
              value: 'senior',
              icon: Icons.people,
            ),
            FilterOption(
              label: 'Expert/Lead',
              value: 'expert',
              icon: Icons.workspace_premium,
            ),
          ],
        );

      case 'all':
      default:
        return _FilterData(
          title: 'តម្រងទាំងអស់',
          selectedValues: [],
          options: [
            FilterOption(
              label: 'ទីតាំងកន្លែង',
              value: 'location',
              icon: Icons.location_on,
            ),
            FilterOption(
              label: 'ជ្រើសរើសប្រភេទការងារ',
              value: 'workType',
              icon: Icons.business_center,
            ),
            FilterOption(
              label: 'កម្រិតបទពិសោធន៍',
              value: 'experience',
              icon: Icons.work_history,
            ),
          ],
        );
    }
  }

  // Helper method to apply filter result
  void _applyFilter(
    String filterType,
    List<String> result,
    JobProvider provider,
  ) {
    switch (filterType) {
      case 'location':
        provider.setLocationFilter(result);
        break;
      case 'workType':
        provider.setWorkTypeFilter(result);
        break;
      case 'experience':
        provider.setExperienceFilter(result);
        break;
      case 'all':
        if (result.isNotEmpty) {
          _showFilterDialog(result.first);
        }
        break;
    }
  }

  void _showBookmarkSnackbar(bool isBookmarked) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isBookmarked ? 'Job bookmarked!' : 'Bookmark removed!'),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xFFFF6B00),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

class _FilterData {
  final String title;
  final List<String> selectedValues;
  final List<FilterOption> options;

  _FilterData({
    required this.title,
    required this.selectedValues,
    required this.options,
  });
}
