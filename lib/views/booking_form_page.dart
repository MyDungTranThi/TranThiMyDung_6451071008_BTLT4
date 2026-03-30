import 'package:flutter/material.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String service = 'Kiểm tra tổng quát';

  bool showDateError = false;

  bool get isDateValid {
    if (selectedDate == null) return false;
    return !selectedDate!.isBefore(
      DateTime.now().subtract(const Duration(days: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ĐẶT LỊCH - MSSV: 6451071008"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===== DATE =====
            const Text("Chọn ngày"),

            GestureDetector(
              onTap: pickDate,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: showDateError && !isDateValid
                        ? Colors.red
                        : Colors.grey,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedDate == null
                          ? "Select Date"
                          : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                    ),
                    const Icon(Icons.calendar_today, color: Colors.red),
                  ],
                ),
              ),
            ),

            if (showDateError && !isDateValid)
              const Padding(
                padding: EdgeInsets.only(top: 5),
                child: Row(
                  children: [
                    Icon(Icons.error, color: Colors.red, size: 16),
                    SizedBox(width: 5),
                    Text(
                      "Ngày không hợp lệ (trong quá khứ)",
                      style: TextStyle(color: Colors.red),
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 16),

            // ===== TIME =====
            const Text("Chọn giờ"),

            GestureDetector(
              onTap: pickTime,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      selectedTime == null
                          ? "Chọn giờ"
                          : selectedTime!.format(context),
                    ),
                    const Icon(Icons.access_time),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ===== SERVICE =====
            const Text("Chọn dịch vụ"),

            DropdownButtonFormField<String>(
              value: service,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: [
                'Kiểm tra tổng quát',
                'Dịch vụ 2',
                'Dịch vụ 3'
              ]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  service = value!;
                });
              },
            ),

            const SizedBox(height: 30),

            // ===== BUTTON =====
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    showDateError = true;
                  });

                  if (isDateValid) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Đặt lịch thành công"),
                      ),
                    );
                  }
                },
                child: const Text("Xác nhận Đặt lịch"),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ===== PICK DATE =====
  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  // ===== PICK TIME =====
  Future<void> pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }
}