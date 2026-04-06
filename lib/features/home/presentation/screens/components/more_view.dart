import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:icon_assessment/core/constant/app_assets.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';
import 'package:icon_assessment/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:icon_assessment/routes/app_routes.dart';

class MoreView extends StatelessWidget {
  const MoreView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LogoutSuccess) {
          context.go(RoutesNames.login);
        } else if (state is LogoutError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Logo section with a soft card background
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(10),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Hero(
                    tag: 'app_logo',
                    child: Image.asset(
                      AppAssets.moreViewLogo,
                      height: 80,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                _buildSectionTitle(AppStrings.companyInfo),
                _buildItemsGroup([
                  _MenuItemData(
                    title: AppStrings.aboutCompany,
                    icon: Icons.business_rounded,
                    onTap: () {},
                  ),
                  _MenuItemData(
                    title: AppStrings.ourProducts,
                    icon: Icons.inventory_2_rounded,
                    onTap: () {},
                  ),
                  _MenuItemData(
                    title: AppStrings.certificates,
                    icon: Icons.verified_rounded,
                    onTap: () {},
                  ),
                ]),

                const SizedBox(height: 24),
                _buildSectionTitle(AppStrings.policiesAndNews),
                _buildItemsGroup([
                  _MenuItemData(
                    title: AppStrings.sustainability,
                    icon: Icons.eco_rounded,
                    onTap: () {},
                  ),
                  _MenuItemData(
                    title: AppStrings.codeOfConduct,
                    icon: Icons.library_books_rounded,
                    onTap: () {},
                  ),
                  _MenuItemData(
                    title: AppStrings.news,
                    icon: Icons.newspaper_rounded,
                    onTap: () {},
                  ),
                ]),

                const SizedBox(height: 24),
                _buildSectionTitle(AppStrings.accountAndSettings),
                _buildItemsGroup([
                  _MenuItemData(
                    title: AppStrings.contractsData,
                    icon: Icons.assignment_rounded,
                    onTap: () {
                      context.pushNamed(RoutesNames.contractsScreen);
                    },
                  ),
                  _MenuItemData(
                    title: AppStrings.language,
                    icon: Icons.translate_rounded,
                    isToggle: true,
                    onTap: () {},
                  ),
                ]),

                const SizedBox(height: 40),

                // Logout Button
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _showLogoutDialog(context),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red.withAlpha(50)),
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.red.withAlpha(10),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.logout_rounded,
                            color: Colors.redAccent,
                            size: 22,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'تسجيل الخروج',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.redAccent,
                              fontFamily: 'Alexandria',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 32),
                // Footer
                Column(
                  children: [
                    Opacity(
                      opacity: 0.5,
                      child: Image.asset(
                        AppAssets.homeHeaderLogo,
                        height: 24,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'الإصدار 1.0.0',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontFamily: 'Alexandria',
                      ),
                    ),
                  ],
                ),
                // Space for bottom nav
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(right: 8, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black.withAlpha(150),
          fontFamily: 'Alexandria',
        ),
      ),
    );
  }

  Widget _buildItemsGroup(List<_MenuItemData> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Column(
            children: [
              _buildListTile(item),
              if (index != items.length - 1)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Divider(
                    height: 1,
                    thickness: 0.5,
                    color: Colors.grey.withAlpha(40),
                  ),
                ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildListTile(_MenuItemData item) {
    return ListTile(
      onTap: item.onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        item.title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
          fontFamily: 'Alexandria',
        ),
        textAlign: TextAlign.right,
      ),
      trailing: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.blueGreen.withAlpha(20),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(item.icon, color: AppColors.blueGreen, size: 20),
      ),
      leading: item.isToggle
          ? _buildLanguageToggle()
          : Icon(
              Icons.chevron_left_rounded,
              color: Colors.grey.withAlpha(150),
              size: 24,
            ),
    );
  }

  Widget _buildLanguageToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F3F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'EN',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          SizedBox(width: 8),
          Text(
            'عربي',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.blueGreen,
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'تسجيل الخروج',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Alexandria',
            fontWeight: FontWeight.bold,
          ),
        ),
        content: const Text(
          'هل أنت متأكد أنك تريد تسجيل الخروج من حسابك؟',
          textAlign: TextAlign.center,
          style: TextStyle(fontFamily: 'Alexandria'),
        ),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'إلغاء',
                    style: TextStyle(
                      color: Colors.grey,
                      fontFamily: 'Alexandria',
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BlocBuilder<AuthCubit, AuthState>(
                  builder: (context, state) {
                    return ElevatedButton(
                      onPressed: state is LogoutLoading
                          ? null
                          : () {
                              context.read<AuthCubit>().logout();
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: state is LogoutLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'خروج',
                              style: TextStyle(
                                fontFamily: 'Alexandria',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuItemData {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final bool isToggle;

  _MenuItemData({
    required this.title,
    required this.icon,
    required this.onTap,
    this.isToggle = false,
  });
}
