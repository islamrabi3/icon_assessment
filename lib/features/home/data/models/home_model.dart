import 'package:icon_assessment/features/home/domain/entities/home_entity.dart';

class HomeModel extends HomeEntity {
  const HomeModel({
    required super.status,
    required super.message,
    required super.data,
  });

  factory HomeModel.fromJson(Map<String, dynamic> json) {
    return HomeModel(
      status: json['status'],
      message: json['message'],
      data: HomeDataModel.fromJson(json['data']),
    );
  }
}

class HomeDataModel extends HomeData {
  const HomeDataModel({required super.banners, required super.news});

  factory HomeDataModel.fromJson(Map<String, dynamic> json) {
    return HomeDataModel(
      banners: BannersModel.fromJson(json['banners']),
      news: List<NewsModel>.from(json['news'].map((x) => NewsModel.fromJson(x))),
    );
  }
}

class BannersModel extends BannersEntity {
  const BannersModel({
    required super.main,
    required super.slides,
    required super.logos,
  });

  factory BannersModel.fromJson(Map<String, dynamic> json) {
    return BannersModel(
      main: MainBannerModel.fromJson(json['main']),
      slides: List<SlideModel>.from(json['slides'].map((x) => SlideModel.fromJson(x))),
      logos: List<LogoModel>.from(json['logos'].map((x) => LogoModel.fromJson(x))),
    );
  }
}

class MainBannerModel extends MainBannerEntity {
  const MainBannerModel({
    required super.title,
    required super.desc,
    required super.callToActionText,
    required super.callToActionLink,
  });

  factory MainBannerModel.fromJson(Map<String, dynamic> json) {
    return MainBannerModel(
      title: json['title'],
      desc: json['desc'],
      callToActionText: json['call_to_action_text'],
      callToActionLink: json['call_to_action_link'],
    );
  }
}

class SlideModel extends SlideEntity {
  const SlideModel({required super.image});

  factory SlideModel.fromJson(Map<String, dynamic> json) {
    return SlideModel(image: json['image']);
  }
}

class LogoModel extends LogoEntity {
  const LogoModel({required super.image, required super.mobileLogo});

  factory LogoModel.fromJson(Map<String, dynamic> json) {
    return LogoModel(
      image: json['image'],
      mobileLogo: json['mobile_logo'],
    );
  }
}

class NewsModel extends NewsEntity {
  const NewsModel({
    required super.id,
    required super.title,
    required super.date,
    required super.image,
    required super.banner,
    required super.desc,
    required super.sortOrder,
    required super.details,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      id: json['id'],
      title: json['title'],
      date: json['date'],
      image: json['image'],
      banner: json['banner'],
      desc: json['desc'],
      sortOrder: json['sort_order'],
      details: json['details'],
    );
  }
}
