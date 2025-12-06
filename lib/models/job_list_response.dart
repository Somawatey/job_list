import 'job_model.dart';

class JobListResponse {
  final String? next;
  final String? previous;
  final int? count;
  final List<Job> results;

  JobListResponse({
    this.next,
    this.previous,
    this.count,
    required this.results,
  });

  factory JobListResponse.fromJson(Map<String, dynamic> json) {
    return JobListResponse(
      next: json['next'],
      previous: json['previous'],
      count: json['count'],
      results: (json['results'] as List)
          .map((i) => Job.fromJson(i))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'next': next,
      'previous': previous,
      'count': count,
      'results': results.map((e) => e.toJson()).toList(),
    };
  }

  bool get hasNext => next != null;
  bool get hasPrevious => previous != null;
}