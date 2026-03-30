import 'package:flutter/material.dart';

class PersonalFormPage extends StatefulWidget {
  const PersonalFormPage({super.key});

  @override
  State<PersonalFormPage> createState() => _PersonalFormPageState();
}

class _PersonalFormPageState extends State<PersonalFormPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();

  String gender = 'Nam';
  String maritalStatus = 'Kết hôn';
  double income = 15;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FORM TTCN - MSSV: 6451071008'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),

      // FAB giống hình
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.save),
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Lưu thành công")),
            );
          }
        },
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // HỌ TÊN
              const Text("Họ và tên"),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: "Nhập tên của bạn",
                  border: UnderlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.isEmpty ? "Không được để trống" : null,
              ),

              const SizedBox(height: 16),

              // TUỔI
              const Text("Tuổi"),
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Nhập tuổi của bạn",
                  border: UnderlineInputBorder(),
                ),
                validator: (v) {
                  final age = int.tryParse(v ?? '');
                  if (age == null || age <= 0) {
                    return "Tuổi phải > 0";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              // GIỚI TÍNH
              const Text("Giới tính"),
              DropdownButtonFormField<String>(
                value: gender,
                decoration: const InputDecoration(
                  border: UnderlineInputBorder(),
                ),
                items: ['Nam', 'Nữ', 'Khác']
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    gender = value!;
                  });
                },
              ),

              const SizedBox(height: 16),

              // HÔN NHÂN
              const Text("Tình trạng hôn nhân"),

              RadioListTile(
                value: 'Độc thân',
                groupValue: maritalStatus,
                title: const Text("Độc thân"),
                activeColor: Colors.teal,
                onChanged: (v) {
                  setState(() => maritalStatus = v!);
                },
              ),

              RadioListTile(
                value: 'Kết hôn',
                groupValue: maritalStatus,
                title: const Text("Kết hôn"),
                activeColor: Colors.teal,
                onChanged: (v) {
                  setState(() => maritalStatus = v!);
                },
              ),

              RadioListTile(
                value: 'Ly hôn',
                groupValue: maritalStatus,
                title: const Text("Ly hôn"),
                activeColor: Colors.teal,
                onChanged: (v) {
                  setState(() => maritalStatus = v!);
                },
              ),

              const SizedBox(height: 16),

              // SLIDER
              const Text("Mức thu nhập"),

              Center(
                child: Text(
                  "Mức: ${income.toStringAsFixed(0)} tr VND",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),

              Slider(
                value: income,
                min: 0,
                max: 30,
                divisions: 3,
                activeColor: Colors.teal,
                onChanged: (value) {
                  setState(() {
                    income = value;
                  });
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("0 tr VND"),
                  Text("10 tr VND"),
                  Text("20 tr VND"),
                  Text("30 tr VND"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}