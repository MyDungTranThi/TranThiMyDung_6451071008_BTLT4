import 'package:flutter/material.dart';

class AdvancedRegisterPage extends StatefulWidget {
  const AdvancedRegisterPage({super.key});

  @override
  State<AdvancedRegisterPage> createState() =>
      _AdvancedRegisterPageState();
}

class _AdvancedRegisterPageState
    extends State<AdvancedRegisterPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confirmController = TextEditingController();

  bool obscurePass = true;
  bool obscureConfirm = true;

  String passwordError = '';
  String confirmError = '';

  // ===== VALIDATE PASSWORD =====
  void validatePassword(String value) {
    if (value.length < 6) {
      passwordError = "Hơi yếu, hãy thêm ký tự đặc biệt";
    } else {
      passwordError = '';
    }

    validateConfirm(confirmController.text);
    setState(() {});
  }

  // ===== VALIDATE CONFIRM =====
  void validateConfirm(String value) {
    if (value != passController.text) {
      confirmError = "Mật khẩu xác nhận chưa khớp";
    } else {
      confirmError = '';
    }
    setState(() {});
  }

  bool get isValid =>
      passwordError.isEmpty &&
      confirmError.isEmpty &&
      passController.text.isNotEmpty &&
      confirmController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
            "ĐK Nâng cao - MSSV: 6451071008"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Đăng ký Tài khoản",
              style:
                  TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // NAME
            buildUnderlineField("Họ tên", nameController),

            const SizedBox(height: 16),

            // EMAIL
            buildUnderlineField("Email", emailController),

            const SizedBox(height: 16),

            // PASSWORD
            buildPasswordField(
              label: "Mật khẩu",
              controller: passController,
              obscure: obscurePass,
              toggle: () {
                setState(() => obscurePass = !obscurePass);
              },
              onChanged: validatePassword,
              errorText: passwordError,
            ),

            const SizedBox(height: 16),

            // CONFIRM
            buildPasswordField(
              label: "Xác nhận mật khẩu",
              controller: confirmController,
              obscure: obscureConfirm,
              toggle: () {
                setState(() => obscureConfirm = !obscureConfirm);
              },
              onChanged: validateConfirm,
              errorText: confirmError,
              errorColor: Colors.red,
            ),

            const SizedBox(height: 20),

            // BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: isValid
                      ? Colors.teal
                      : Colors.teal.withOpacity(0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: isValid
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Đăng ký thành công"),
                          ),
                        );
                      }
                    : null,
                child: const Text("Đăng ký"),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ===== TEXT FIELD =====
  Widget buildUnderlineField(
      String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const UnderlineInputBorder(),
      ),
    );
  }

  // ===== PASSWORD FIELD =====
  Widget buildPasswordField({
    required String label,
    required TextEditingController controller,
    required bool obscure,
    required VoidCallback toggle,
    required Function(String) onChanged,
    required String errorText,
    Color errorColor = Colors.orange,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: obscure,
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            border: const UnderlineInputBorder(),
            suffixIcon: IconButton(
              icon: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: errorText.isNotEmpty
                    ? Colors.red
                    : Colors.grey,
              ),
              onPressed: toggle,
            ),
          ),
        ),
        if (errorText.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              errorText,
              style: TextStyle(color: errorColor),
            ),
          ),
      ],
    );
  }
}