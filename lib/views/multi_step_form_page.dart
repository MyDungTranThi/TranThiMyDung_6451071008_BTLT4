import 'package:flutter/material.dart';

class MultiStepFormPage extends StatefulWidget {
  const MultiStepFormPage({super.key});

  @override
  State<MultiStepFormPage> createState() => _MultiStepFormPageState();
}

class _MultiStepFormPageState extends State<MultiStepFormPage> {
  int step = 0;

  final _formKey = GlobalKey<FormState>();

  String name = "Nguyen Lan Huong";
  String email = "lanhuong.nguyen@example.com";
  String phone = "(+84) 912 345 678";
  String address = "";

  // VALIDATE
  String? required(String? v) =>
      v == null || v.isEmpty ? "Please enter a valid address." : null;

  String? emailVal(String? v) {
    if (v == null || v.isEmpty) return "Invalid email";
    if (!RegExp(r'\S+@\S+\.\S+').hasMatch(v)) return "Invalid email";
    return null;
  }

  // FIELD STYLE
  Widget field({
    required String label,
    required String initial,
    required Function(String) onChanged,
    required String? Function(String?) validator,
  }) {
    bool valid = initial.isNotEmpty && validator(initial) == null;

    return StatefulBuilder(
      builder: (context, setStateField) {
        String value = initial;
        String? error;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 5),
            TextFormField(
              initialValue: initial,
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                suffixIcon: valid
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : null,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: valid ? Colors.green : Colors.grey,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: valid ? Colors.green : Colors.blue,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.red),
                ),
                errorText: error,
              ),
              onChanged: (v) {
                value = v;
                onChanged(v);

                final result = validator(v);
                setStateField(() {
                  error = result;
                  valid = result == null && v.isNotEmpty;
                });
              },
              validator: validator,
            ),
            const SizedBox(height: 12),
          ],
        );
      },
    );
  }

  Widget stepHeader() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [1, 2, 3].map((i) {
            bool active = i - 1 == step;
            return Column(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor:
                      active ? Colors.blue : Colors.grey.shade300,
                  child: Text(
                    "$i",
                    style: TextStyle(
                      color: active ? Colors.white : Colors.black,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  ["Personal Info", "Preferences", "Confirmation"][i - 1],
                  style: const TextStyle(fontSize: 11),
                )
              ],
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        const Divider()
      ],
    );
  }

  Widget avatar() {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        const CircleAvatar(
          radius: 40,
          backgroundImage:
              NetworkImage("https://i.pravatar.cc/150?img=5"),
        ),
        Container(
          decoration: const BoxDecoration(
            color: Colors.blue,
            shape: BoxShape.circle,
          ),
          padding: const EdgeInsets.all(6),
          child: const Icon(Icons.edit, size: 16, color: Colors.white),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      // HEADER
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text("Complete - 6451071008"),
        actions: const [
          Padding(
            padding: EdgeInsets.all(12),
            child: Text("Cancel"),
          )
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            stepHeader(),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    if (step == 0) ...[
                      avatar(),
                      const SizedBox(height: 20),

                      field(
                        label: "Full Name",
                        initial: name,
                        validator: required,
                        onChanged: (v) => name = v,
                      ),
                      field(
                        label: "Email Address",
                        initial: email,
                        validator: emailVal,
                        onChanged: (v) => email = v,
                      ),
                      field(
                        label: "Phone Number",
                        initial: phone,
                        validator: required,
                        onChanged: (v) => phone = v,
                      ),
                      field(
                        label: "Current Address",
                        initial: address,
                        validator: required,
                        onChanged: (v) => address = v,
                      ),

                      // sub fields
                      Row(
                        children: [
                          Expanded(child: sub("City")),
                          const SizedBox(width: 5),
                          Expanded(child: sub("District")),
                          const SizedBox(width: 5),
                          Expanded(child: sub("Ward")),
                        ],
                      ),
                    ],

                    if (step == 1)
                      const Text("Preferences UI here..."),

                    if (step == 2)
                      const Text("Confirmation..."),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (step < 2) {
                                  setState(() => step++);
                                }
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            child: Text(
                              step == 0
                                  ? "Continue to Preferences"
                                  : "Continue",
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        TextButton(
                          onPressed: () {},
                          child: const Text("Save Draft"),
                        )
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget sub(String label) {
    return Column(
      children: [
        TextField(
          decoration: InputDecoration(
            hintText: label,
            filled: true,
            fillColor: Colors.white,
            errorText: "incomplete",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}