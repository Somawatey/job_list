import 'dart:convert';
import '../models/job_list_response.dart';
import '../data/network/fetch_data.dart';
import '../data/network/api_endpoint.dart';

class JobService {
  Future<JobListResponse> getJobList({
    String? search,
    int? jbCompanyId,
    int? jbStatusRefId,
    int? jbTypeWorkRefId,
    int? jbExperienceLevelRefId,
    int? jbIndustryRefId,
    int? jbQualifyRefId,
    int? provinceRefId,
    String? salaryMin,
    String? salaryMax,
    String? languageCode = 'KH',
    int? limit = 10,
    int? offset = 0,
  }) async {
    try {
      final queryParams = <String, String>{
        'language_code': languageCode ?? 'KH',
        if (limit != null) 'limit': limit.toString(),
        if (offset != null) 'offset': offset.toString(),
        if (search != null && search.isNotEmpty) 'search': search,
        if (jbCompanyId != null) 'jb_company_id': jbCompanyId.toString(),
        if (jbStatusRefId != null)
          'jb_status_ref_id': jbStatusRefId.toString(),
        if (jbTypeWorkRefId != null)
          'jb_type_work_ref_id': jbTypeWorkRefId.toString(),
        if (jbExperienceLevelRefId != null)
          'jb_experience_level_ref_id': jbExperienceLevelRefId.toString(),
        if (jbIndustryRefId != null)
          'jb_industry_ref_id': jbIndustryRefId.toString(),
        if (jbQualifyRefId != null)
          'jb_qualify_ref_id': jbQualifyRefId.toString(),
        if (provinceRefId != null)
          'province_ref_id': provinceRefId.toString(),
        if (salaryMin != null) 'salary_min': salaryMin,
        if (salaryMax != null) 'salary_max': salaryMax,
      };

      final headers = <String, String>{
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

      print('🔍 [JobService] Fetching jobs with params: $queryParams');

      final response = await FetchData.getJobList(
        ApiEndpoint.jobList,
        queryParams,
        headers,
      );

      print('📥 [JobService] Response status: ${response.statusCode}');
      print('📄 [JobService] Response body: ${response.body}');

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);

        // Check if the response has a 'data' wrapper
        if (jsonData.containsKey('data')) {
          print('✅ [JobService] Parsing response with data wrapper');
          return JobListResponse.fromJson(jsonData['data']);
        } else {
          print('✅ [JobService] Parsing response directly');
          return JobListResponse.fromJson(jsonData);
        }
      } else {
        throw Exception(
            'Failed to load jobs. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ [JobService] Error fetching jobs: $e');
      throw Exception('Error fetching jobs: $e');
    }
  }

 
}