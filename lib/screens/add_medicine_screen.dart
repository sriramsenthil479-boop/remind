// screens/add_medicine_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/medicine_viewmodel.dart';
import '../models/medicine.dart';

class AddMedicineScreen extends StatefulWidget {
  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final nameCtrl = TextEditingController();
  final doseCtrl = TextEditingController();
  TimeOfDay? selectedTime;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Medicine')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Medicine Name')),
            TextField(controller: doseCtrl, decoration: const InputDecoration(labelText: 'Dose')),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                selectedTime = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                setState(() {});
              },
              child: Text(selectedTime == null
                  ? 'Pick Time'
                  : selectedTime!.format(context)),
            ),
            const Spacer(),
        ElevatedButton(
          onPressed: () async {
            try {
              debugPrint('Save pressed');

              if (nameCtrl.text.trim().isEmpty ||
                  doseCtrl.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Name and dose required')),
                );
                return;
              }

              if (selectedTime == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select time')),
                );
                return;
              }

              final now = DateTime.now();
              DateTime scheduledTime = DateTime(
                now.year,
                now.month,
                now.day,
                selectedTime!.hour,
                selectedTime!.minute,
              );

              if (scheduledTime.isBefore(now)) {
                scheduledTime = scheduledTime.add(const Duration(days: 1));
              }

              final medicine = Medicine(
                name: nameCtrl.text.trim(),
                dose: doseCtrl.text.trim(),
                time: scheduledTime,
              );

              debugPrint('Saving medicine: ${medicine.name}');

              await context.read<MedicineViewModel>().addMedicine(medicine);

              debugPrint('Medicine saved successfully');

              Navigator.pop(context);
            } catch (e, s) {
              debugPrint('SAVE ERROR: $e');
              debugPrint('$s');

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Error saving medicine')),
              );
            }
          },
          child: const Text('Save Medicine'),
        ),
          ],
        ),
      ),
    );
  }
}
