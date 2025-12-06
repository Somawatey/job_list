import 'package:assignment/models/job_list_response.dart';
import 'package:assignment/models/job_model.dart';
import 'package:assignment/models/job_reference_model.dart';
import 'package:assignment/services/job_service.dart';
import 'package:assignment/ui/provider/asyncvalue.dart';
import 'package:flutter/material.dart';

class JobProvider extends ChangeNotifier {
  final JobService service;
  JobProvider({required this.service});

  AsyncValue<JobListResponse> _jobListState = AsyncValue.empty();
  AsyncValue<JobListResponse> get jobListState => _jobListState;

  List<Job> _allJobs = [];
  List<Job> _filteredJobs = [];
  List<Job> get filteredJobs => _filteredJobs;

  // Store provinces and work types from loaded jobs
  List<String> _availableProvinces = [];
  List<TypeWork> _availableWorkTypes = [];

  // Getters for available filters
  List<String> get availableProvinces => _availableProvinces;
  List<TypeWork> get availableWorkTypes => _availableWorkTypes;

  // Filter states
  List<String> _selectedLocations = [];
  List<String> _selectedWorkTypes = [];
  List<String> _selectedExperiences = [];

// Getters for selected filters
  List<String> get selectedLocations => _selectedLocations;
  List<String> get selectedWorkTypes => _selectedWorkTypes;
  List<String> get selectedExperiences => _selectedExperiences;

  int get activeFilterCount =>
      _selectedLocations.length +
      _selectedWorkTypes.length +
      _selectedExperiences.length;

  Future<void> loadJobs({
    String? search,
    String? languageCode = 'KH',
    int? limit = 50,
  }) async {
    _jobListState = AsyncValue.loading();
    notifyListeners();

    try {
      final jobListResponse = await service.getJobList(
        search: search,
        languageCode: languageCode,
        limit: limit,
      );

      _jobListState = AsyncValue.success(jobListResponse);
      _allJobs = jobListResponse.results;

      // Extract unique provinces and work types
      _extractProvinces();
      _extractWorkTypes();

      applyFilters();
      notifyListeners();
    } catch (e) {
      _jobListState = AsyncValue.error(e);
      notifyListeners();
    }
  }

  void _extractProvinces() {
    final provincesSet = <String>{};

    for (var job in _allJobs) {
      if (job.province != null && job.province!.isNotEmpty) {
        provincesSet.add(job.province!);
      }
    }

    _availableProvinces = provincesSet.toList();
    _availableProvinces.sort();
  }

  void _extractWorkTypes() {
    final workTypesMap = <int, TypeWork>{};

    for (var job in _allJobs) {
      if (job.jbTypeWork != null && job.jbTypeWork!.id != null) {
        workTypesMap[job.jbTypeWork!.id!] = job.jbTypeWork!;
      }
    }

    _availableWorkTypes = workTypesMap.values.toList();
    _availableWorkTypes.sort((a, b) => (a.name ?? '').compareTo(b.name ?? ''));
  }

// Apply filters to the job list
  void applyFilters() {
    List<Job> filtered = List.from(_allJobs);

    // Apply location filter - updated to use exact province match
    if (_selectedLocations.isNotEmpty) {
      filtered =
          filtered.where((job) {
            return _selectedLocations.contains(job.province);
          }).toList();
    }

    // Apply job type filter - updated to use work type ID
    if (_selectedWorkTypes.isNotEmpty) {
      filtered =
          filtered.where((job) {
            return _selectedWorkTypes.any((selectedId) {
              return job.jbTypeWork?.id.toString() == selectedId;
            });
          }).toList();
    }

    // Apply experience filter
    if (_selectedExperiences.isNotEmpty) {
      filtered =
          filtered.where((job) {
            final experience = job.experienceLevel?.toLowerCase() ?? '';
            final expYears = job.experience?.toLowerCase() ?? '';

            return _selectedExperiences.any((selected) {
              switch (selected) {
                case 'entry':
                  return experience.contains('entry') ||
                      expYears.contains('0') ||
                      expYears.contains('1 year');
                case 'junior':
                  return experience.contains('junior') ||
                      expYears.contains('1-2') ||
                      expYears.contains('2 year');
                case 'mid':
                  return experience.contains('mid') ||
                      expYears.contains('3-5') ||
                      expYears.contains('3') ||
                      expYears.contains('4') ||
                      expYears.contains('5');
                case 'senior':
                  return experience.contains('senior') ||
                      expYears.contains('5+') ||
                      expYears.contains('6') ||
                      expYears.contains('7');
                case 'expert':
                  return experience.contains('expert') ||
                      experience.contains('lead');
                default:
                  return false;
              }
            });
          }).toList();
    }

    _filteredJobs = filtered;
    notifyListeners();
  }

  void setLocationFilter(List<String> locations) {
    _selectedLocations = locations;
    applyFilters();
  }

  void setWorkTypeFilter(List<String> workTypes) {
    _selectedWorkTypes = workTypes;
    applyFilters();
  }

  void setExperienceFilter(List<String> experiences) {
    _selectedExperiences = experiences;
    applyFilters();
  }

  // Track bookmarked job IDs
  final Set<int> _bookmarkedJobs = {};
  Set<int> get bookmarkedJobs => _bookmarkedJobs;
  
  bool isBookmarked(int? jobId) {
    if (jobId == null) return false;
    return _bookmarkedJobs.contains(jobId);
  }
  
  void toggleBookmark(int? jobId) {
    if (jobId == null) return;
    
    if (_bookmarkedJobs.contains(jobId)) {
      _bookmarkedJobs.remove(jobId);
    } else {
      _bookmarkedJobs.add(jobId);
    }
    notifyListeners();
  }

  void clearAllFilters() {
    _selectedLocations.clear();
    _selectedWorkTypes.clear();
    _selectedExperiences.clear();
    applyFilters();
  }
}
