class User {
  final int? id;
  final String? userCode;
  final String? fullname;
  final String? phoneNumber;
  final String? email;
  final String? profileImage;
  final String? address;
  final String? dob;
  final int? hcDoctorRef;
  final String? coverImg;
  final bool? online;

  User({
    this.id,
    this.userCode,
    this.fullname,
    this.phoneNumber,
    this.email,
    this.profileImage,
    this.address,
    this.dob,
    this.hcDoctorRef,
    this.coverImg,
    this.online,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      userCode: json['user_code'],
      fullname: json['fullname'],
      phoneNumber: json['phone_number'],
      email: json['email'],
      profileImage: json['profile_image'],
      address: json['address'],
      dob: json['dob'],
      hcDoctorRef: json['hc_doctor_ref'],
      coverImg: json['cover_img'],
      online: json['online'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_code': userCode,
      'fullname': fullname,
      'phone_number': phoneNumber,
      'email': email,
      'profile_image': profileImage,
      'address': address,
      'dob': dob,
      'hc_doctor_ref': hcDoctorRef,
      'cover_img': coverImg,
      'online': online,
    };
  }
}