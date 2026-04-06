import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_sizes.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/core/widgets/back_arrow_widget.dart';
import 'package:icon_assessment/di.dart';
import 'package:icon_assessment/features/shipping/presentation/cubit/shipping_cubit.dart';
import 'package:icon_assessment/features/shipping/presentation/screens/components/shipping_section.dart';
import 'package:icon_assessment/features/shipping/presentation/screens/components/shipping_detail_field.dart';
import 'package:icon_assessment/features/shipping/presentation/screens/components/digit_box_widget.dart';

class ShippingDetailsScreen extends StatelessWidget {
  final int id;
  const ShippingDetailsScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ShippingCubit>()..getShippingCardDetails(id),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: const BackArrowWidget(),
          title: Text(
            AppStrings.shippingDetails,
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w600,
              fontSize: AppSizes.titleFontSize,
            ),
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<ShippingCubit, ShippingState>(
            builder: (context, state) {
              if (state is ShippingCardDetailsLoading) {
                return const Center(child: CupertinoActivityIndicator());
              } else if (state is ShippingCardDetailsFailure) {
                return Center(
                  child: Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                );
              } else if (state is ShippingCardDetailsSuccess) {
                final card = state.card;
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSizes.paddingL,
                    vertical: AppSizes.paddingXL,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Text(
                          AppStrings.supplyDate,
                          style: const TextStyle(
                            color: AppColors.aztecGold,
                            fontSize: AppSizes.bodyFontSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSizes.paddingS),
                      Center(
                        child: Text(
                          card.supplyDate ?? '',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: AppSizes.smallFontSize,
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSizes.paddingL),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          DigitBoxWidget(
                            label: AppStrings.cardSerial,
                            value: card.cardCode ?? '',
                          ),
                          DigitBoxWidget(
                            label: AppStrings.contractNumber,
                            value: card.contractCode ?? '',
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.paddingXXL),
                      ShippingSection(
                        title: AppStrings.farmerDetails,
                        children: [
                          ShippingDetailField(
                            label: AppStrings.farmerName,
                            value: card.farmerName ?? '',
                          ),
                          ShippingDetailField(
                            label: AppStrings.engineerName,
                            value: card.agriculturalEngineerName ?? '',
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.paddingXXL),
                      ShippingSection(
                        title: AppStrings.transportDetails,
                        children: [
                          ShippingDetailField(
                            label: AppStrings.vehicleType,
                            value: card.vehicleType ?? '---',
                          ),
                          ShippingDetailField(
                            label: AppStrings.plateNumber,
                            value: card.vehicleNumber ?? '---',
                          ),
                          ShippingDetailField(
                            label: AppStrings.driverName,
                            value: card.driverName ?? '---',
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.paddingXXL),
                      ShippingSection(
                        title: AppStrings.weightQualityDetails,
                        children: [
                          ShippingDetailField(
                            label: AppStrings.grossWeight,
                            value: card.standWeight?.toString() ?? '---',
                          ),
                          ShippingDetailField(
                            label: AppStrings.emptyWeight,
                            value: card.emptyWeight?.toString() ?? '---',
                          ),
                          ShippingDetailField(
                            label: AppStrings.netBeetWeight,
                            value: card.netWeight?.toString() ?? '---',
                          ),
                          ShippingDetailField(
                            label: AppStrings.impurityPercentage,
                            value: card.impurityPercentage?.toString() ?? '---',
                          ),
                          ShippingDetailField(
                            label: AppStrings.sugarPercentage,
                            value: card.sugarPercentage?.toString() ?? '---',
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSizes.paddingXXL * 1.5),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.paddingL),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.blueGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: AppSizes.paddingL),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSizes.radiusS),
                ),
              ),
              child: Text(
                AppStrings.annexationMinutes,
                style: TextStyle(
                  fontSize: AppSizes.bodyFontSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
