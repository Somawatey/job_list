// Province Models
class ProvinceRef {
  final int? id;
  final String? code;

  ProvinceRef({this.id, this.code});

  factory ProvinceRef.fromJson(Map<String, dynamic> json) {
    return ProvinceRef(id: json['id'], code: json['code']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'code': code};
}

class Province {
  final int? id;
  final ProvinceRef? provinceRef;
  final String? name;
  final String? languageCode;

  Province({this.id, this.provinceRef, this.name, this.languageCode});

  factory Province.fromJson(Map<String, dynamic> json) {
    return Province(
      id: json['id'],
      provinceRef: json['province_ref'] != null
          ? ProvinceRef.fromJson(json['province_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'province_ref': provinceRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// District Models
class DistrictRef {
  final int? id;
  final String? code;
  final int? provinceRef;

  DistrictRef({this.id, this.code, this.provinceRef});

  factory DistrictRef.fromJson(Map<String, dynamic> json) {
    return DistrictRef(
      id: json['id'],
      code: json['code'],
      provinceRef: json['province_ref'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'code': code, 'province_ref': provinceRef};
  }
}

class District {
  final int? id;
  final DistrictRef? districtRef;
  final String? name;
  final String? languageCode;

  District({this.id, this.districtRef, this.name, this.languageCode});

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      id: json['id'],
      districtRef: json['district_ref'] != null
          ? DistrictRef.fromJson(json['district_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'district_ref': districtRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// Commune Models
class CommuneRef {
  final int? id;
  final String? code;
  final int? districtRef;

  CommuneRef({this.id, this.code, this.districtRef});

  factory CommuneRef.fromJson(Map<String, dynamic> json) {
    return CommuneRef(
      id: json['id'],
      code: json['code'],
      districtRef: json['district_ref'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'code': code, 'district_ref': districtRef};
  }
}

class Commune {
  final int? id;
  final CommuneRef? communeRef;
  final String? name;
  final String? languageCode;

  Commune({this.id, this.communeRef, this.name, this.languageCode});

  factory Commune.fromJson(Map<String, dynamic> json) {
    return Commune(
      id: json['id'],
      communeRef: json['commune_ref'] != null
          ? CommuneRef.fromJson(json['commune_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'commune_ref': communeRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// Village Models
class VillageRef {
  final int? id;
  final String? code;
  final int? communeRef;

  VillageRef({this.id, this.code, this.communeRef});

  factory VillageRef.fromJson(Map<String, dynamic> json) {
    return VillageRef(
      id: json['id'],
      code: json['code'],
      communeRef: json['commune_ref'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'code': code, 'commune_ref': communeRef};
  }
}

class Village {
  final int? id;
  final VillageRef? villageRef;
  final String? name;
  final String? languageCode;

  Village({this.id, this.villageRef, this.name, this.languageCode});

  factory Village.fromJson(Map<String, dynamic> json) {
    return Village(
      id: json['id'],
      villageRef: json['village_ref'] != null
          ? VillageRef.fromJson(json['village_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'village_ref': villageRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// Main Address Model
class Address {
  final int? id;
  final Province? province;
  final District? district;
  final Commune? commune;
  final Village? village;
  final String? houseNumber;
  final String? streetNumber;
  final String? postCode;
  final String? provinceStr;
  final String? districtStr;
  final int? provinceRef;
  final int? districtRef;
  final int? communeRef;
  final int? villageRef;

  Address({
    this.id,
    this.province,
    this.district,
    this.commune,
    this.village,
    this.houseNumber,
    this.streetNumber,
    this.postCode,
    this.provinceStr,
    this.districtStr,
    this.provinceRef,
    this.districtRef,
    this.communeRef,
    this.villageRef,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'],
      province: json['province'] != null
          ? Province.fromJson(json['province'])
          : null,
      district: json['district'] != null
          ? District.fromJson(json['district'])
          : null,
      commune: json['commune'] != null
          ? Commune.fromJson(json['commune'])
          : null,
      village: json['village'] != null
          ? Village.fromJson(json['village'])
          : null,
      houseNumber: json['house_number'],
      streetNumber: json['street_number'],
      postCode: json['post_code'],
      provinceStr: json['province_str'],
      districtStr: json['district_str'],
      provinceRef: json['province_ref'],
      districtRef: json['district_ref'],
      communeRef: json['commune_ref'],
      villageRef: json['village_ref'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'province': province?.toJson(),
      'district': district?.toJson(),
      'commune': commune?.toJson(),
      'village': village?.toJson(),
      'house_number': houseNumber,
      'street_number': streetNumber,
      'post_code': postCode,
      'province_str': provinceStr,
      'district_str': districtStr,
      'province_ref': provinceRef,
      'district_ref': districtRef,
      'commune_ref': communeRef,
      'village_ref': villageRef,
    };
  }

  String get fullAddress {
    List<String> parts = [];
    if (houseNumber != null) parts.add('House: $houseNumber');
    if (streetNumber != null) parts.add('Street: $streetNumber');
    if (village?.name != null) parts.add(village!.name!);
    if (commune?.name != null) parts.add(commune!.name!);
    if (district?.name != null) parts.add(district!.name!);
    if (province?.name != null) parts.add(province!.name!);
    return parts.join(', ');
  }
}