import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AdvancedFormPage extends StatefulWidget {
  const AdvancedFormPage({super.key});

  @override
  State<AdvancedFormPage> createState() => _AdvancedFormPageState();
}

class _AdvancedFormPageState extends State<AdvancedFormPage> {
  final _formKey = GlobalKey<FormState>();

  // controllers
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();

  // focus
  final nameFocus = FocusNode();
  final emailFocus = FocusNode();
  final phoneFocus = FocusNode();

  // state
  List<String> channels = [];
  String gender = "Male";
  String country = "Vietnam";
  double exp = 5;
  DateTime? dob;
  String fileName = "";
  List<String> skills = [];

  bool loading = false;

  // VALIDATE
  String? required(String? v) =>
      v == null || v.isEmpty ? "Required field" : null;

  String? emailVal(String? v) {
    if (v == null || v.isEmpty) return "Required field";
    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(v)) {
      return "Invalid email format";
    }
    return null;
  }

  // DATE PICKER
  Future pickDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
      initialDate: DateTime(2000),
    );

    if (picked != null) {
      setState(() => dob = picked);
    }
  }

  // SUBMIT
  Future submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => loading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Form submitted successfully (mock)")),
    );
  }

  void resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      channels.clear();
      gender = "Male";
      country = "Vietnam";
      exp = 5;
      dob = null;
      fileName = "";
      skills.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Adv Form - 6451071008")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // NAME
              TextFormField(
                controller: nameCtrl,
                focusNode: nameFocus,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: "Full Name"),
                validator: required,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(emailFocus),
              ),

              // EMAIL
              TextFormField(
                controller: emailCtrl,
                focusNode: emailFocus,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(labelText: "Email"),
                validator: emailVal,
                onFieldSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(phoneFocus),
              ),

              // PHONE
              TextFormField(
                controller: phoneCtrl,
                focusNode: phoneFocus,
                textInputAction: TextInputAction.done,
                decoration: const InputDecoration(labelText: "Phone Number"),
                validator: required,
              ),

              const SizedBox(height: 10),

              // CHECKBOX
              const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Preferred Communication Channels")),
              Wrap(
                children: ["Email", "Phone", "SMS"].map((e) {
                  return CheckboxListTile(
                    title: Text(e),
                    value: channels.contains(e),
                    onChanged: (v) {
                      setState(() {
                        v!
                            ? channels.add(e)
                            : channels.remove(e);
                      });
                    },
                  );
                }).toList(),
              ),

              // RADIO
              const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Gender")),
              Row(
                children: ["Male", "Female", "Other"].map((e) {
                  return Row(
                    children: [
                      Radio(
                        value: e,
                        groupValue: gender,
                        onChanged: (v) =>
                            setState(() => gender = v.toString()),
                      ),
                      Text(e)
                    ],
                  );
                }).toList(),
              ),

              // DROPDOWN
              DropdownButtonFormField(
                value: country,
                items: ["Vietnam", "USA", "Japan"]
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => country = v!),
                decoration: const InputDecoration(labelText: "Country"),
              ),

              const SizedBox(height: 10),

              // SLIDER
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Experience: ${exp.toInt()} years"),
              ),
              Slider(
                value: exp,
                min: 0,
                max: 10,
                divisions: 10,
                onChanged: (v) => setState(() => exp = v),
              ),

              // DATE PICKER
              ListTile(
                title: Text(
                  dob == null
                      ? "Select Date of Birth"
                      : DateFormat("dd/MM/yyyy").format(dob!),
                ),
                trailing: const Icon(Icons.calendar_today),
                onTap: pickDate,
              ),

              // FILE PICKER (mock)
              ListTile(
                title: Text(
                    fileName.isEmpty ? "Upload CV" : fileName),
                trailing: const Icon(Icons.upload_file),
                onTap: () {
                  setState(() {
                    fileName = "CV_mock.pdf";
                  });
                },
              ),

              // SKILLS
              const Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Skills")),
              Wrap(
                children: ["Python", "Dart", "PM"].map((e) {
                  return CheckboxListTile(
                    title: Text(e),
                    value: skills.contains(e),
                    onChanged: (v) {
                      setState(() {
                        v!
                            ? skills.add(e)
                            : skills.remove(e);
                      });
                    },
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              // BUTTONS
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: resetForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                      ),
                      child: const Text("Reset Form"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: loading ? null : submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                      child: loading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : const Text("Submit"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}