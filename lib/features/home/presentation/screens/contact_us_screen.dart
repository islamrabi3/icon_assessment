import 'package:flutter/material.dart';
import 'package:icon_assessment/core/constant/app_strings.dart';
import 'package:icon_assessment/core/theme/app_colors.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  int _selectedTab = 0; // 0 for Contact Us, 1 for Sales

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          AppStrings.contactUs,
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontFamily: 'Alexandria',
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // Segmented Toggle
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9ECEF),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    _buildToggleItem('المبيعات', 1),
                    _buildToggleItem('تواصل معنا', 0),
                  ],
                ),
              ),
            ),

            // Form Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildTextField('الاسم'),
                  _buildTextField('اسم الشركة'),
                  _buildTextField('رقم الهاتف'),
                  _buildTextField('البريد الإلكتروني'),
                  _buildTextField('الرسالة', maxLines: 3),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: 160,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.blueGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'إرسال',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontFamily: 'Alexandria',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Info Cards Section
            _buildInfoCard(
              title: AppStrings.mainOffice,
              children: [
                _buildInfoRow(
                  Icons.location_on_outlined,
                  '5 شارع أنقرة، كايرو كومبلكس، مبنى 2، الدور 6، هليوبوليس، القاهرة، مصر.',
                ),
                _buildInfoRow(
                  Icons.phone_outlined,
                  '+20 2 267 857 90 / +20 2 267 857 91',
                ),
                _buildInfoRow(
                  Icons.email_outlined,
                  'info@sharkeyasugar.com\nsales@sharkeyasugar.com',
                  isEmail: true,
                ),
              ],
            ),

            const SizedBox(height: 16),

            _buildInfoCard(
              title: AppStrings.factory,
              children: [
                _buildInfoRow(
                  Icons.location_on_outlined,
                  'مدينة الصالحية الجديدة - المنطقة الصناعية الثانية - محافظة الشرقية',
                ),
                _buildInfoRow(
                  Icons.phone_outlined,
                  '+20 55 320 14 92 / +20 55 320 13 92',
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Main Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildLargeActionButton('أصبح مورّداً', () {}),
                  const SizedBox(height: 12),
                  _buildLargeActionButton('زور المصنع', () {}),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Social Media Footer
            const Text(
              'تابعنا على',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
                fontFamily: 'Alexandria',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialIcon(Icons.language_outlined),
                const SizedBox(width: 12),
                _buildSocialIcon(Icons.play_circle_outline),
                const SizedBox(width: 12),
                _buildSocialIcon(Icons.facebook_outlined),
                const SizedBox(width: 12),
                _buildSocialIcon(Icons.alternate_email),
              ],
            ),
            const SizedBox(height: 100), // Space for bottom nav
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem(String title, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedTab = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? AppColors.blueGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(25),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: FontWeight.bold,
              fontFamily: 'Alexandria',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          TextField(
            textAlign: TextAlign.right,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: label,
              hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
              contentPadding: const EdgeInsets.symmetric(vertical: 8),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.black12),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.blueGreen),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({required String title, required List<Widget> children}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.blueGreen,
              fontFamily: 'Alexandria',
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2,
            width: 40,
            decoration: BoxDecoration(
              color: AppColors.aztecGold,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text, {bool isEmail = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        textDirection: TextDirection.rtl,
        children: [
          Icon(icon, color: AppColors.blueGreen, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: Colors.black87,
                height: 1.5,
                fontFamily: 'Alexandria',
                decoration: isEmail ? TextDecoration.underline : null,
                decorationColor: isEmail ? Colors.blue : null,
              ),
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLargeActionButton(String title, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF023E28),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontFamily: 'Alexandria',
          ),
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.aztecGold.withAlpha(200),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: Colors.white, size: 24),
    );
  }
}
