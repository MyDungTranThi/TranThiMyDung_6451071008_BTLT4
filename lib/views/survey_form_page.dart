import 'package:flutter/material.dart';

class SurveyFormPage extends StatefulWidget {
  const SurveyFormPage({super.key});

  @override
  State<SurveyFormPage> createState() => _SurveyFormPageState();
}

class _SurveyFormPageState extends State<SurveyFormPage> {
  Map<String, bool> hobbies = {
    "Phim ảnh (Movies)": false,
    "Thể thao (Sports)": false,
    "Âm nhạc (Music)": false,
    "Du lịch (Travel)": false,
  };

  String satisfaction = "Hài lòng";
  final noteController = TextEditingController();

  bool showError = false;

  bool get isValid => hobbies.values.any((e) => e);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Survey - MSSV: 6451071008"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            // CARD
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "SỞ THÍCH (INTERESTS)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    ...hobbies.keys.map((key) {
                      return CheckboxListTile(
                        value: hobbies[key],
                        activeColor: Colors.blue,
                        title: Text(key),
                        secondary: getIcon(key),
                        onChanged: (v) {
                          setState(() {
                            hobbies[key] = v!;
                          });
                        },
                      );
                    }),

                    const SizedBox(height: 10),

                    const Text(
                      "MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    RadioListTile(
                      value: "Hài lòng",
                      groupValue: satisfaction,
                      title: const Text("Hài lòng (Satisfied)"),
                      secondary: const Icon(Icons.sentiment_satisfied),
                      onChanged: (v) {
                        setState(() => satisfaction = v!);
                      },
                    ),

                    RadioListTile(
                      value: "Bình thường",
                      groupValue: satisfaction,
                      title: const Text("Bình thường (Neutral)"),
                      secondary: const Icon(Icons.sentiment_neutral),
                      onChanged: (v) {
                        setState(() => satisfaction = v!);
                      },
                    ),

                    RadioListTile(
                      value: "Chưa hài lòng",
                      groupValue: satisfaction,
                      title: const Text("Chưa hài lòng (Unsatisfied)"),
                      secondary: const Icon(Icons.sentiment_dissatisfied),
                      onChanged: (v) {
                        setState(() => satisfaction = v!);
                      },
                    ),

                    // ERROR BOX giống hình
                    if (showError && !isValid)
                      Container(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.error, color: Colors.red),
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                "Bạn phải chọn ít nhất 1 sở thích",
                                style: TextStyle(color: Colors.red),
                              ),
                            )
                          ],
                        ),
                      ),

                    const SizedBox(height: 10),

                    const Text(
                      "GHI CHÚ THÊM (ADDITIONAL NOTES)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    TextField(
                      controller: noteController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: "Ghi chú thêm...",
                        border: OutlineInputBorder(),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          setState(() {
                            showError = true;
                          });

                          if (isValid) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Gửi khảo sát thành công"),
                              ),
                            );
                          }
                        },
                        child: const Text("Gửi Khảo Sát"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Icon getIcon(String key) {
    if (key.contains("Phim")) return const Icon(Icons.movie);
    if (key.contains("Thể")) return const Icon(Icons.sports_soccer);
    if (key.contains("Âm")) return const Icon(Icons.music_note);
    return const Icon(Icons.travel_explore);
  }
}