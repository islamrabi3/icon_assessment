class HomeEntity {
  final bool status;
  final String message;
  final HomeData data;

  const HomeEntity({
    required this.status,
    required this.message,
    required this.data,
  });
}

// ---------------- DATA ----------------

class HomeData {
  final BannersEntity banners;
  final List<NewsEntity> news;

  const HomeData({required this.banners, required this.news});
}

// ---------------- BANNERS ----------------

class BannersEntity {
  final MainBannerEntity main;
  final List<SlideEntity> slides;
  final List<LogoEntity> logos;

  const BannersEntity({
    required this.main,
    required this.slides,
    required this.logos,
  });
}

class MainBannerEntity {
  final String title;
  final String desc;
  final String callToActionText;
  final String callToActionLink;

  const MainBannerEntity({
    required this.title,
    required this.desc,
    required this.callToActionText,
    required this.callToActionLink,
  });
}

class SlideEntity {
  final String image;

  const SlideEntity({required this.image});
}

class LogoEntity {
  final String image;
  final String mobileLogo;

  const LogoEntity({required this.image, required this.mobileLogo});
}

// ---------------- NEWS ----------------

class NewsEntity {
  final int id;
  final String title;
  final String date;
  final String image;
  final String banner;
  final String desc;
  final int sortOrder;
  final String details;

  const NewsEntity({
    required this.id,
    required this.title,
    required this.date,
    required this.image,
    required this.banner,
    required this.desc,
    required this.sortOrder,
    required this.details,
  });
}
