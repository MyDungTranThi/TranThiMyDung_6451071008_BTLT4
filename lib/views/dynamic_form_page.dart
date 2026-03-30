import 'package:flutter/material.dart';

class DynamicFormPage extends StatefulWidget {
  const DynamicFormPage({super.key});

  @override
  State<DynamicFormPage> createState() => _DynamicFormPageState();
}

class _DynamicFormPageState extends State<DynamicFormPage> {
  final List<TextEditingController> controllers = [];
  final List<String?> errors = [];

  @override
  void initState() {
    super.initState();
    addField(); 
  }

  void addField() {
    setState(() {
      controllers.add(TextEditingController());
      errors.add(null);
    });
  }

  void removeField(int index) {
    setState(() {
      controllers.removeAt(index);
      errors.removeAt(index);
    });
  }

  String? validatePhone(String value) {
    if (value.isEmpty) return "Số điện thoại không hợp lệ";
    if (value.length < 10) return "Phải có ít nhất 10 chữ số";
    return null;
  }

  void validateAll() {
    bool allValid = true;

    for (int i = 0; i < controllers.length; i++) {
      final error = validatePhone(controllers[i].text);

      setState(() {
        errors[i] = error;
      });

      if (error != null) allValid = false;
    }

    if (allValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Submit thành công!")),
      );
    }
  }

  Widget phoneCard(int index) {
    final isValid = errors[index] == null &&
        controllers[index].text.isNotEmpty;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Icon(Icons.phone, color: Colors.grey),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Số điện thoại ${index + 1}",
                      style: const TextStyle(fontSize: 12)),

                  TextField(
                    controller: controllers[index],
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: "Nhập số điện thoại",
                      errorText: errors[index],
                      border: InputBorder.none,
                    ),
                    onChanged: (v) {
                      final err = validatePhone(v);
                      setState(() {
                        errors[index] = err;
                      });
                    },
                  ),

                  Text(
                    errors[index] == null &&
                            controllers[index].text.isNotEmpty
                        ? "Valid"
                        : "",
                    style: const TextStyle(
                        color: Colors.green, fontSize: 12),
                  )
                ],
              ),
            ),

            // ICON VALID
            if (controllers[index].text.isNotEmpty)
              Icon(
                isValid ? Icons.check_circle : Icons.error,
                color: isValid ? Colors.green : Colors.red,
              ),

            const SizedBox(width: 8),

            // DELETE
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => removeField(index),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],

      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Thêm SDT - 6451071008"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Thông tin liên hệ",
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 10),

            // LIST DYNAMIC
            Expanded(
              child: ListView.builder(
                itemCount: controllers.length,
                itemBuilder: (context, index) {
                  return phoneCard(index);
                },
              ),
            ),

            const SizedBox(height: 10),

            // ADD BUTTON
            ElevatedButton.icon(
              onPressed: addField,
              icon: const Icon(Icons.add),
              label: const Text("Thêm số điện thoại"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                minimumSize: const Size(double.infinity, 50),
              ),
            ),

            const SizedBox(height: 10),

            // SUBMIT
            ElevatedButton(
              onPressed: validateAll,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal.shade700,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Submit Tất Cả"),
            ),
          ],
        ),
      ),
    );
  }
}