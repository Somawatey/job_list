// Type Work Models
class TypeWorkRef {
  final int? id;
  final String? code;

  TypeWorkRef({this.id, this.code});

  factory TypeWorkRef.fromJson(Map<String, dynamic> json) {
    return TypeWorkRef(id: json['id'], code: json['code']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'code': code};
}

class TypeWork {
  final int? id;
  final TypeWorkRef? jbTypeWorkRef;
  final String? name;
  final String? languageCode;

  TypeWork({this.id, this.jbTypeWorkRef, this.name, this.languageCode});

  factory TypeWork.fromJson(Map<String, dynamic> json) {
    return TypeWork(
      id: json['id'],
      jbTypeWorkRef: json['jb_type_work_ref'] != null
          ? TypeWorkRef.fromJson(json['jb_type_work_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jb_type_work_ref': jbTypeWorkRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// Experience Level Models
class ExperienceLevelRef {
  final int? id;
  final String? code;

  ExperienceLevelRef({this.id, this.code});

  factory ExperienceLevelRef.fromJson(Map<String, dynamic> json) {
    return ExperienceLevelRef(id: json['id'], code: json['code']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'code': code};
}

class ExperienceLevel {
  final int? id;
  final ExperienceLevelRef? jbExperienceLevelRef;
  final String? name;
  final String? languageCode;

  ExperienceLevel({
    this.id,
    this.jbExperienceLevelRef,
    this.name,
    this.languageCode,
  });

  factory ExperienceLevel.fromJson(Map<String, dynamic> json) {
    return ExperienceLevel(
      id: json['id'],
      jbExperienceLevelRef: json['jb_experience_level_ref'] != null
          ? ExperienceLevelRef.fromJson(json['jb_experience_level_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jb_experience_level_ref': jbExperienceLevelRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// Status Models
class StatusRef {
  final int? id;
  final String? code;

  StatusRef({this.id, this.code});

  factory StatusRef.fromJson(Map<String, dynamic> json) {
    return StatusRef(id: json['id'], code: json['code']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'code': code};
}

class Status {
  final int? id;
  final StatusRef? jbStatusRef;
  final String? name;
  final String? languageCode;

  Status({this.id, this.jbStatusRef, this.name, this.languageCode});

  factory Status.fromJson(Map<String, dynamic> json) {
    return Status(
      id: json['id'],
      jbStatusRef: json['jb_status_ref'] != null
          ? StatusRef.fromJson(json['jb_status_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jb_status_ref': jbStatusRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// Industry Models
class IndustryRef {
  final int? id;
  final String? code;

  IndustryRef({this.id, this.code});

  factory IndustryRef.fromJson(Map<String, dynamic> json) {
    return IndustryRef(id: json['id'], code: json['code']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'code': code};
}

class Industry {
  final int? id;
  final IndustryRef? jbIndustryRef;
  final String? name;
  final String? languageCode;

  Industry({this.id, this.jbIndustryRef, this.name, this.languageCode});

  factory Industry.fromJson(Map<String, dynamic> json) {
    return Industry(
      id: json['id'],
      jbIndustryRef: json['jb_industry_ref'] != null
          ? IndustryRef.fromJson(json['jb_industry_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jb_industry_ref': jbIndustryRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}

// Qualify Models
class QualifyRef {
  final int? id;
  final String? code;

  QualifyRef({this.id, this.code});

  factory QualifyRef.fromJson(Map<String, dynamic> json) {
    return QualifyRef(id: json['id'], code: json['code']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'code': code};
}

class Qualify {
  final int? id;
  final QualifyRef? jbQualifyRef;
  final String? name;
  final String? languageCode;

  Qualify({this.id, this.jbQualifyRef, this.name, this.languageCode});

  factory Qualify.fromJson(Map<String, dynamic> json) {
    return Qualify(
      id: json['id'],
      jbQualifyRef: json['jb_qualify_ref'] != null
          ? QualifyRef.fromJson(json['jb_qualify_ref'])
          : null,
      name: json['name'],
      languageCode: json['language_code'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'jb_qualify_ref': jbQualifyRef?.toJson(),
      'name': name,
      'language_code': languageCode,
    };
  }
}