import 'package:icon_assessment/features/home/domain/entities/certificates_entity.dart';

class CertificationsModel extends CertificationsResponse {
  CertificationsModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory CertificationsModel.fromJson(Map<String, dynamic> json) {
    return CertificationsModel(
      status: json['status'],
      message: json['message'],
      data: CertificationsDataModel.fromJson(json['data']),
    );
  }
}

class CertificationsDataModel extends CertificationsData {
  CertificationsDataModel({
    required super.main,
    required super.certifications,
  });

  factory CertificationsDataModel.fromJson(Map<String, dynamic> json) {
    return CertificationsDataModel(
      main: MainSectionModel.fromJson(json['main']),
      certifications: List<CertificationModel>.from(
        json['certifications'].map((x) => CertificationModel.fromJson(x)),
      ),
    );
  }
}

class MainSectionModel extends MainSection {
  MainSectionModel({
    required super.title,
    required super.banner,
    required super.qualityAndSafetyDesc,
    required super.globalMissionTitle,
    required super.qualityAndSafetyDescMobileTop,
    required super.qualityAndSafetyDescMobileBottom,
    required super.mobileOwnersTitle,
    required super.mobileOwnersList,
  });

  factory MainSectionModel.fromJson(Map<String, dynamic> json) {
    return MainSectionModel(
      title: json['title'],
      banner: json['banner'],
      qualityAndSafetyDesc: json['quality_and_safety_desc'],
      globalMissionTitle: json['global_mission_title'],
      qualityAndSafetyDescMobileTop: json['quality_and_safety_desc_mobile_top'],
      qualityAndSafetyDescMobileBottom: json['quality_and_safety_desc_mobile_bottom'],
      mobileOwnersTitle: json['mobile_owners_title'],
      mobileOwnersList: List<String>.from(json['mobile_owners_list']),
    );
  }
}

class CertificationModel extends Certification {
  CertificationModel({
    required super.id,
    required super.title,
    required super.subTitle,
    required super.desc,
    required super.image,
    required super.mobileImage,
  });

  factory CertificationModel.fromJson(Map<String, dynamic> json) {
    return CertificationModel(
      id: json['id'],
      title: json['title'],
      subTitle: json['sub_title'],
      desc: json['desc'],
      image: json['image'],
      mobileImage: json['mobile_image'],
    );
  }
}
