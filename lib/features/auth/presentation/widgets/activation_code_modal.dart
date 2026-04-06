import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ActivationCodeModal extends StatelessWidget {
  const ActivationCodeModal({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        children: [
          AppBar(
            title: const Text(AppStrings.scanActivationCode),
            leading: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Expanded(
            child: Builder(
              builder: (context) {
                bool isScanned = false;
                return MobileScanner(
                  onDetect: (capture) {
                    if (isScanned) return;
                    final List<Barcode> barcodes = capture.barcodes;
                    if (barcodes.isNotEmpty) {
                      final String? code = barcodes.first.rawValue;
                      if (code != null) {
                        isScanned = true;
                        Navigator.pop(context);
                        context.read<AuthCubit>().verifyActivationKey(code);
                      }
                    }
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
