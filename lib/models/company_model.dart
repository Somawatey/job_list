import 'user_model.dart';

class Company {
  final int? id;
  final User? createdBy;
  final String? name;
  final String? logo;
  final String? description;
  final String? email;
  final String? phone;
  final String? website;
  final String? specialize;
  final String? createdAt;
  final bool? isRemove;
  final bool? isIndex;
  final String? indexSearch;
  final String? vectorColumn;
  final int? jbCompanyTypeRef;

  Company({
    this.id,
    this.createdBy,
    this.name,
    this.logo,
    this.description,
    this.email,
    this.phone,
    this.website,
    this.specialize,
    this.createdAt,
    this.isRemove,
    this.isIndex,
    this.indexSearch,
    this.vectorColumn,
    this.jbCompanyTypeRef,
  });
   static String _cleanPath(String path) {
    String cleanedPath = path;
    if (cleanedPath.startsWith('/static/media/')) {
      cleanedPath = cleanedPath.replaceFirst('/static/media/', '');
    }
    if (!cleanedPath.startsWith('http://') &&
        !cleanedPath.startsWith('https://')) {
      cleanedPath = 'https://$cleanedPath';
    }
    return cleanedPath;
  }

  String? get logoUrl {
    if (logo == null || logo!.isEmpty) return null;
    if (logo!.startsWith('http://') || logo!.startsWith('https://')) {
      return logo;
    }
    return _cleanPath(logo!);
  }

  factory Company.fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'],
      createdBy: json['created_by'] != null
          ? User.fromJson(json['created_by'])
          : null,
      name: json['name'],
      logo: json['logo'],
      description: json['description'],
      email: json['email'],
      phone: json['phone'],
      website: json['website'],
      specialize: json['specialize'],
      createdAt: json['created_at'],
      isRemove: json['is_remove'],
      isIndex: json['is_index'],
      indexSearch: json['index_search'],
      vectorColumn: json['vector_column'],
      jbCompanyTypeRef: json['jb_company_type_ref'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_by': createdBy?.toJson(),
      'name': name,
      'logo': logo,
      'description': description,
      'email': email,
      'phone': phone,
      'website': website,
      'specialize': specialize,
      'created_at': createdAt,
      'is_remove': isRemove,
      'is_index': isIndex,
      'index_search': indexSearch,
      'vector_column': vectorColumn,
      'jb_company_type_ref': jbCompanyTypeRef,
    };
  }
}

class CompanyHub {
  final int? id;
  final Company? jbCompany;
  final int? jbPost;
  final int? ecomShopChanel;
  final int? hcHospitalRef;
  final int? trsHotel;
  final int? jbCompanyTypeRef;

  CompanyHub({
    this.id,
    this.jbCompany,
    this.jbPost,
    this.ecomShopChanel,
    this.hcHospitalRef,
    this.trsHotel,
    this.jbCompanyTypeRef,
  });

  factory CompanyHub.fromJson(Map<String, dynamic> json) {
    return CompanyHub(
      id: json['id'],
      jbCompany: json['jb_company'] != null
          ? Company.fromJson(json['jb_company'])
          : null,
      jbPost: json['jb_post'],
      ecomShopChanel: json['ecom_shop_chanel'],
      hcHospitalRef: json['hc_hospital_ref'],
      trsHotel: json['trs_hotel'],
      jbCompanyTypeRef: json['jb_company_type_ref'],
    );
  }
 

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jb_company': jbCompany?.toJson(),
      'jb_post': jbPost,
      'ecom_shop_chanel': ecomShopChanel,
      'hc_hospital_ref': hcHospitalRef,
      'trs_hotel': trsHotel,
      'jb_company_type_ref': jbCompanyTypeRef,
    };
  }
}