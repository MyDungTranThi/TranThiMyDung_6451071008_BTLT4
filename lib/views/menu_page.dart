import 'package:flutter/material.dart';
import 'student_form_page.dart';
import 'personal_form_page.dart';
import 'survey_form_page.dart';
import 'booking_form_page.dart';
import 'upload_form_page.dart';
import 'advanced_register_page.dart';
import 'profile_form_page.dart';
import 'multi_step_form_page.dart';
import 'dynamic_form_page.dart';
import 'advanced_form_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Menu - MSSV: 6451071008'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildItem(context, 'Bài 1: Form đăng ký', Icons.person, const StudentFormPage()),
          buildItem(context, 'Bài 2: Form cá nhân', Icons.info, const PersonalFormPage()),
          buildItem(context, 'Bài 3: Khảo sát', Icons.check_box, const SurveyFormPage()),
          buildItem(context, 'Bài 4: Đặt lịch', Icons.calendar_today, const BookingFormPage()),
          buildItem(context, 'Bài 5: Upload hồ sơ', Icons.upload_file, const UploadFormPage()),
          buildItem(context, 'Bài 6: Đăng ký nâng cao', Icons.lock, const AdvancedRegisterPage()),
          buildItem(context, 'Bài 7: Profile', Icons.account_circle, const ProfileFormPage()),
          buildItem(context, 'Bài 8: Multi-step Form', Icons.list, const MultiStepFormPage()),
          buildItem(context, 'Bài 9: Dynamic Form', Icons.dynamic_feed, const DynamicFormPage()),
          buildItem(context, 'Bài 10: Advanced form page', Icons.dynamic_feed, const AdvancedFormPage()),
        ],
      ),
    );
  }

  Widget buildItem(BuildContext context, String title, IconData icon, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.teal,
              child: Icon(icon, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }
}