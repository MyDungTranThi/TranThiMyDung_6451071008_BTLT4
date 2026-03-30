import 'package:flutter/material.dart';

class StudentFormPage extends StatefulWidget {
  const StudentFormPage({super.key});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();

  bool agree = true;
  bool obscure = true;

  // VALIDATE
  String? validateRequired(String? v, String field) {
    if (v == null || v.isEmpty) return "$field không được để trống";
    return null;
  }

  String? validateEmail(String? v) {
    if (v == null || v.isEmpty) return "Email không được để trống";
    if (!v.contains("@")) return "Email không hợp lệ";
    return null;
  }

  bool get isValid =>
      _formKey.currentState?.validate() == true && agree;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Đăng Ký - MSSV: 6451071008"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: () => setState(() {}),
          child: Column(
            children: [

              // ===== LOGIN TEXT =====
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Đã có tài khoản? Đăng nhập",
                  style: TextStyle(color: Colors.blue[700]),
                ),
              ),

              const SizedBox(height: 10),

              const CircleAvatar(
                radius: 40,
                child: Icon(Icons.person, size: 40),
              ),

              const SizedBox(height: 8),
              const Text("Account Circle"),

              const SizedBox(height: 20),

              // NAME
              buildField(
                controller: nameController,
                label: "Họ và tên",
                validator: (v) => validateRequired(v, "Họ tên"),
              ),

              const SizedBox(height: 16),

              // EMAIL
              buildField(
                controller: emailController,
                label: "Email",
                validator: validateEmail,
              ),

              const SizedBox(height: 16),

              // PASSWORD
              buildField(
                controller: passController,
                label: "Mật khẩu",
                obscure: obscure,
                validator: (v) => validateRequired(v, "Mật khẩu"),
                suffix: IconButton(
                  icon: Icon(
                    obscure
                        ? Icons.visibility_off
                        : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      obscure = !obscure;
                    });
                  },
                ),
              ),

              const SizedBox(height: 10),

              // CHECKBOX
              Row(
                children: [
                  Checkbox(
                    value: agree,
                    activeColor: Colors.teal,
                    onChanged: (v) {
                      setState(() {
                        agree = v!;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                      "Tôi đồng ý với các Điều khoản & Chính sách",
                    ),
                  )
                ],
              ),

              const SizedBox(height: 20),

              // BUTTON
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isValid
                        ? Colors.orange
                        : Colors.orange.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: isValid ? () {} : null,
                  child: const Text("Đăng Ký"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== FIELD UI =====
  Widget buildField({
    required TextEditingController controller,
    required String label,
    required String? Function(String?) validator,
    bool obscure = false,
    Widget? suffix,
  }) {
    final isValid =
        controller.text.isNotEmpty && validator(controller.text) == null;

    Color borderColor = Colors.grey;

    if (controller.text.isNotEmpty) {
      borderColor = isValid ? Colors.green : Colors.red;
    }

    return TextFormField(
      controller: controller,
      obscureText: obscure,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor, width: 2),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),

        suffixIcon: isValid
            ? const Icon(Icons.check_circle, color: Colors.green)
            : suffix,
      ),
    );
  }
}