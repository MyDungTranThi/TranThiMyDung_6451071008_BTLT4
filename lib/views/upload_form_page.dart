import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class UploadFormPage extends StatefulWidget {
  const UploadFormPage({super.key});

  @override
  State<UploadFormPage> createState() => _UploadFormPageState();
}

class _UploadFormPageState extends State<UploadFormPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  PlatformFile? file;
  bool agree = false;
  bool showFileError = false;

  bool get isValid =>
      _formKey.currentState?.validate() == true &&
      file != null &&
      agree;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bài 5: Form upload hồ sơ - MSSV: 6451071008"),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: () => setState(() {}),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // ===== NAME =====
              buildInput(
                label: "Họ và tên",
                hint: "Full Name",
                controller: nameController,
                validator: (v) =>
                    v == null || v.isEmpty ? "Không được để trống" : null,
              ),

              const SizedBox(height: 16),

              // ===== EMAIL =====
              buildInput(
                label: "Email",
                hint: "Hint Email",
                controller: emailController,
                validator: (v) {
                  if (v == null || v.isEmpty) return "Không được để trống";
                  if (!v.contains("@")) return "Email không hợp lệ";
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // ===== FILE PICKER =====
              const Text("File Picker"),
              const Text("CV (định dạng: PDF, DOCX)"),

              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  border: Border.all(
                    color: showFileError && file == null
                        ? Colors.red
                        : Colors.grey.shade300,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    ElevatedButton(
                      onPressed: pickFile,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        foregroundColor: Colors.black,
                      ),
                      child: const Text("Chọn Tệp CV"),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        file?.name ?? "Chưa chọn file",
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const Icon(Icons.picture_as_pdf, color: Colors.red),
                  ],
                ),
              ),

              if (showFileError && file == null)
                const Padding(
                  padding: EdgeInsets.only(top: 5),
                  child: Text(
                    "Vui lòng upload CV của bạn!",
                    style: TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 16),

              // ===== CHECKBOX =====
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
                    child: Text("Tôi xác nhận thông tin là chính xác."),
                  )
                ],
              ),

              const SizedBox(height: 20),

              // ===== BUTTON =====
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isValid ? Colors.orange : Colors.orange.withOpacity(0.4),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  onPressed: isValid
                      ? () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Nộp hồ sơ thành công"),
                            ),
                          );
                        }
                      : () {
                          setState(() {
                            showFileError = true;
                          });
                        },
                  child: const Text("Nộp Hồ Sơ"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== INPUT STYLE (GIỐNG HÌNH) =====
  Widget buildInput({
    required String label,
    required String hint,
    required TextEditingController controller,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey[100],
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 14),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.teal),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }

  // ===== PICK FILE =====
  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx'],
    );

    if (result != null) {
      setState(() {
        file = result.files.first;
        showFileError = false;
      });
    }
  }
}