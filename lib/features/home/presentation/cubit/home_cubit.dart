import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';
import 'package:icon_assessment/core/usecase/base_usecase.dart';
import 'package:icon_assessment/features/home/domain/entities/certificates_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/customer_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/home_entity.dart';
import 'package:icon_assessment/features/home/domain/entities/products_entity.dart';
import 'package:icon_assessment/features/home/domain/usecases/get_certificates_usecase.dart';
import 'package:icon_assessment/features/home/domain/usecases/get_customers_usecase.dart';
import 'package:icon_assessment/features/home/domain/usecases/get_product_usecase.dart';
import 'package:icon_assessment/features/home/domain/usecases/home_usecases.dart';
import 'package:icon_assessment/features/home/presentation/screens/components/more_view.dart';
import 'package:icon_assessment/features/home/presentation/screens/contact_us_screen.dart';
import 'package:icon_assessment/features/home/presentation/screens/home_screen.dart';
import 'package:icon_assessment/features/home/presentation/screens/product_screen.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required this.homeUseCase,
    required this.getCertificatesUsecase,
    required this.getCustomersUsecase,
    required this.getProductUsecase,
  }) : super(HomeInitial());

  final HomeUseCase homeUseCase;
  final GetCertificatesUsecase getCertificatesUsecase;
  final GetCustomersUsecase getCustomersUsecase;
  final GetProductUsecase getProductUsecase;

  List<Widget> screens = [
    const HomeScreen(),
    const ProductScreen(),
    const ContactUsScreen(),
    const MoreView(),
  ];

  int currentIndex = 0;

  void changeIndex(int index) {
    currentIndex = index;

    emit(HomeChangeIndexState());
  }

  HomeEntity? homeEntity;
  Future<void> getHomeData() async {
    emit(HomeLoadingState());
    final result = await homeUseCase(NoParams());
    result.fold(
      ifLeft: (failure) => emit(HomeErrorState(error: failure.message)),
      ifRight: (homeEntity) {
        this.homeEntity = homeEntity;
        emit(HomeSuccessState());
      },
    );
  }

  CertificationsResponse? certificationsResponse;
  Future<void> getCertifications() async {
    emit(HomeLoadingState());
    final result = await getCertificatesUsecase(NoParams());
    result.fold(
      ifLeft: (failure) => emit(HomeErrorState(error: failure.message)),
      ifRight: (certificationsResponse) {
        debugPrint(certificationsResponse.data.main.title);
        this.certificationsResponse = certificationsResponse;
        emit(HomeSuccessState());
      },
    );
  }

  CustomersResponse? customersResponse;
  Future<void> getCustomers() async {
    emit(HomeLoadingState());
    final result = await getCustomersUsecase(NoParams());
    result.fold(
      ifLeft: (failure) => emit(HomeErrorState(error: failure.message)),
      ifRight: (customersResponse) {
        this.customersResponse = customersResponse;
        emit(HomeSuccessState());
      },
    );
  }

  ProductsResponse? productsResponse;
  Future<void> getProducts() async {
    emit(HomeLoadingState());
    final result = await getProductUsecase(NoParams());
    result.fold(
      ifLeft: (failure) => emit(HomeErrorState(error: failure.message)),
      ifRight: (productsResponse) {
        this.productsResponse = productsResponse;
        emit(HomeSuccessState());
      },
    );
  }
}
