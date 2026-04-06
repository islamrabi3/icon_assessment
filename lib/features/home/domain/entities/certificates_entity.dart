class CertificationsResponse {
  final bool status;
  final String message;
  final CertificationsData data;

  CertificationsResponse({
    required this.status,
    required this.message,
    required this.data,
  });
}

class CertificationsData {
  final MainSection main;
  final List<Certification> certifications;

  CertificationsData({required this.main, required this.certifications});
}

class MainSection {
  final String title;
  final String banner;
  final String qualityAndSafetyDesc;
  final String globalMissionTitle;
  final String qualityAndSafetyDescMobileTop;
  final String qualityAndSafetyDescMobileBottom;
  final String mobileOwnersTitle;
  final List<String> mobileOwnersList;

  MainSection({
    required this.title,
    required this.banner,
    required this.qualityAndSafetyDesc,
    required this.globalMissionTitle,
    required this.qualityAndSafetyDescMobileTop,
    required this.qualityAndSafetyDescMobileBottom,
    required this.mobileOwnersTitle,
    required this.mobileOwnersList,
  });
}

class Certification {
  final int id;
  final String title;
  final String subTitle;
  final String desc;
  final String image;
  final String mobileImage;

  Certification({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.desc,
    required this.image,
    required this.mobileImage,
  });
}
