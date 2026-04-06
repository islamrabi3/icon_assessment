import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:icon_assessment/features/contracts/domain/entities/contract_details_entity.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/land_row_column.dart';
import 'package:icon_assessment/features/contracts/presentation/screens/components/person_row.dart';
import 'package:qr_flutter/qr_flutter.dart';

class ContractDataView extends StatelessWidget {
  const ContractDataView({super.key, required this.details});

  final ContractDetailsEntity? details;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        children: [
          // People section
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(color: Colors.white),
            child: Column(
              children: [
                PersonRow(
                  iconColor: AppColors.blueGreen,
                  sectionTitle: AppStrings.supplierData,
                  nameLabel: AppStrings.supplierName,
                  name: details!.farmerName,
                  phoneLabel: AppStrings.mobileNumber,
                  phone: details!.farmerMobile,
                  icon: Icons.person_outline,
                  isLast: false,
                ),
                PersonRow(
                  iconColor: AppColors.blueGreen.withAlpha(230),
                  sectionTitle: AppStrings.engineerData,
                  nameLabel: AppStrings.engineerName,
                  name: details!.agriculturalEngineerName,
                  phoneLabel: AppStrings.mobileNumber,
                  phone: details!.agriculturalEngineerMobile,
                  icon: Icons.engineering_outlined,
                  isLast: false,
                ),
                PersonRow(
                  iconColor: AppColors.blueGreen.withAlpha(190),
                  sectionTitle: AppStrings.representativeData,
                  nameLabel: AppStrings.representativeName,
                  name: details!.representativeName,
                  phoneLabel: AppStrings.mobileNumber,
                  phone: details!.representativeMobile,
                  icon: Icons.assignment_ind_outlined,
                  isLast: true,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Land data title
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text(
              AppStrings.landData,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),

          // Land data rows
          Container(
            decoration: BoxDecoration(color: Colors.white),
            child: LandRowColumn(details: details),
          ),

          const SizedBox(height: 24),

          // Bottom buttons
          if (context.watch<AuthCubit>().currentUser?.role == 'ROLE_ENGINEER')
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text(AppStrings.supplierActivationCode, textAlign: TextAlign.center),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (details?.farmerActivationKey != null) ...[
                                  SizedBox(
                                    height: 200,
                                    width: 200,
                                    child: QrImageView(
                                      data: details!.farmerActivationKey!,
                                      version: QrVersions.auto,
                                      size: 200.0,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    details!.farmerActivationKey!,
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ] else
                                  const Text(AppStrings.noActivationCodeAvailable),
                              ],
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text(AppStrings.close),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.qr_code_2, size: 18),
                      label: const Text(AppStrings.generateQrCode),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.map_outlined, size: 18),
                      label: const Text(AppStrings.selectLocation),
                    ),
                  ),
                ],
              ),
            ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
