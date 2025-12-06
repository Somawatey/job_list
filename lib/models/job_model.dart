import 'user_model.dart';
import 'address_model.dart';
import 'company_model.dart';
import 'job_reference_model.dart';

class JobFile {
  final int? id;
  final String? file;
  final int? jbCompany;
  final int? jbPost;

  JobFile({this.id, this.file, this.jbCompany, this.jbPost});

  factory JobFile.fromJson(Map<String, dynamic> json) {
    return JobFile(
      id: json['id'],
      file: json['file'],
      jbCompany: json['jb_company'],
      jbPost: json['jb_post'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'file': file,
      'jb_company': jbCompany,
      'jb_post': jbPost,
    };
  }
}

class Job {
  final int? id;
  final User? createdBy;
  final TypeWork? jbTypeWork;
  final ExperienceLevel? jbExperienceLevel;
  final Status? jbStatus;
  final String? jbTitle;
  final Industry? jbIndustry;
  final Qualify? jbQualify;
  final Address? address;
  final List<JobFile>? jbFiles;
  final List<CompanyHub>? jbCompanyHub;
  final int? applyRecordCount;
  final String? title;
  final String? description;
  final int? numPosition;
  final String? skills;
  final String? experience;
  final String? salaryMin;
  final String? salaryMax;
  final String? startDate;
  final String? endDate;
  final String? contactPerson;
  final String? otherBenefit;
  final String? recruitmentProcess;
  final String? createdAt;
  final bool? isRemove;
  final bool? isIndex;
  final String? indexSearch;
  final String? vectorColumn;
  final int? jbTypeWorkRef;
  final int? jbExperienceLevelRef;
  final int? jbStatusRef;
  final int? jbTitleRef;
  final int? jbIndustryRef;
  final int? jbQualifyRef;

  Job({
    this.id,
    this.createdBy,
    this.jbTypeWork,
    this.jbExperienceLevel,
    this.jbStatus,
    this.jbTitle,
    this.jbIndustry,
    this.jbQualify,
    this.address,
    this.jbFiles,
    this.jbCompanyHub,
    this.applyRecordCount,
    this.title,
    this.description,
    this.numPosition,
    this.skills,
    this.experience,
    this.salaryMin,
    this.salaryMax,
    this.startDate,
    this.endDate,
    this.contactPerson,
    this.otherBenefit,
    this.recruitmentProcess,
    this.createdAt,
    this.isRemove,
    this.isIndex,
    this.indexSearch,
    this.vectorColumn,
    this.jbTypeWorkRef,
    this.jbExperienceLevelRef,
    this.jbStatusRef,
    this.jbTitleRef,
    this.jbIndustryRef,
    this.jbQualifyRef,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'],
      createdBy: json['created_by'] != null
          ? User.fromJson(json['created_by'])
          : null,
      jbTypeWork: json['jb_type_work'] != null
          ? TypeWork.fromJson(json['jb_type_work'])
          : null,
      jbExperienceLevel: json['jb_experience_level'] != null
          ? ExperienceLevel.fromJson(json['jb_experience_level'])
          : null,
      jbStatus: json['jb_status'] != null
          ? Status.fromJson(json['jb_status'])
          : null,
      jbTitle: json['jb_title'],
      jbIndustry: json['jb_industry'] != null
          ? Industry.fromJson(json['jb_industry'])
          : null,
      jbQualify: json['jb_qualify'] != null
          ? Qualify.fromJson(json['jb_qualify'])
          : null,
      address: json['address'] != null
          ? Address.fromJson(json['address'])
          : null,
      jbFiles: json['jb_files'] != null
          ? (json['jb_files'] as List)
              .map((i) => JobFile.fromJson(i))
              .toList()
          : null,
      jbCompanyHub: json['jb_company_hub'] != null
          ? (json['jb_company_hub'] as List)
              .map((i) => CompanyHub.fromJson(i))
              .toList()
          : null,
      applyRecordCount: json['apply_record_count'],
      title: json['title'],
      description: json['description'],
      numPosition: json['num_position'],
      skills: json['skills'],
      experience: json['experience'],
      salaryMin: json['salary_min'],
      salaryMax: json['salary_max'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      contactPerson: json['contact_person'],
      otherBenefit: json['other_benefit'],
      recruitmentProcess: json['recruitment_process'],
      createdAt: json['created_at'],
      isRemove: json['is_remove'],
      isIndex: json['is_index'],
      indexSearch: json['index_search'],
      vectorColumn: json['vector_column'],
      jbTypeWorkRef: json['jb_type_work_ref'],
      jbExperienceLevelRef: json['jb_experience_level_ref'],
      jbStatusRef: json['jb_status_ref'],
      jbTitleRef: json['jb_title_ref'],
      jbIndustryRef: json['jb_industry_ref'],
      jbQualifyRef: json['jb_qualify_ref'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_by': createdBy?.toJson(),
      'jb_type_work': jbTypeWork?.toJson(),
      'jb_experience_level': jbExperienceLevel?.toJson(),
      'jb_status': jbStatus?.toJson(),
      'jb_title': jbTitle,
      'jb_industry': jbIndustry?.toJson(),
      'jb_qualify': jbQualify?.toJson(),
      'address': address?.toJson(),
      'jb_files': jbFiles?.map((e) => e.toJson()).toList(),
      'jb_company_hub': jbCompanyHub?.map((e) => e.toJson()).toList(),
      'apply_record_count': applyRecordCount,
      'title': title,
      'description': description,
      'num_position': numPosition,
      'skills': skills,
      'experience': experience,
      'salary_min': salaryMin,
      'salary_max': salaryMax,
      'start_date': startDate,
      'end_date': endDate,
      'contact_person': contactPerson,
      'other_benefit': otherBenefit,
      'recruitment_process': recruitmentProcess,
      'created_at': createdAt,
      'is_remove': isRemove,
      'is_index': isIndex,
      'index_search': indexSearch,
      'vector_column': vectorColumn,
      'jb_type_work_ref': jbTypeWorkRef,
      'jb_experience_level_ref': jbExperienceLevelRef,
      'jb_status_ref': jbStatusRef,
      'jb_title_ref': jbTitleRef,
      'jb_industry_ref': jbIndustryRef,
      'jb_qualify_ref': jbQualifyRef,
    };
  }

  // Helper getters
  String? get companyName => jbCompanyHub?.isNotEmpty == true
      ? jbCompanyHub!.first.jbCompany?.name
      : null;

  String? get companyLogo => jbCompanyHub?.isNotEmpty == true
      ? jbCompanyHub!.first.jbCompany?.logo
      : null;

  String? get companySpecialize => jbCompanyHub?.isNotEmpty == true
      ? jbCompanyHub!.first.jbCompany?.specialize
      : null;

  String? get province => address?.province?.name;
  String? get district => address?.district?.name;
  String? get jobType => jbTypeWork?.name;
  String? get experienceLevel => jbExperienceLevel?.name;
  String? get industry => jbIndustry?.name;

  String? get postedDate {
    if (createdAt == null) return null;
    try {
      final date = DateTime.parse(createdAt!);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays > 0) {
        return '${difference.inDays} សប្តាហ៍មុន';
      } else if (difference.inHours > 0) {
        return '${difference.inHours} ម៉ោងមុន';
      } else {
        return 'ថ្មីៗនេះ';
      }
    } catch (e) {
      return null;
    }
  }

  String get salaryRange {
    if (salaryMin != null && salaryMax != null) {
      return '\$$salaryMin - \$$salaryMax';
    } else if (salaryMin != null) {
      return 'From \$$salaryMin';
    } else if (salaryMax != null) {
      return 'Up to \$$salaryMax';
    }
    return 'Negotiable';
  }
}