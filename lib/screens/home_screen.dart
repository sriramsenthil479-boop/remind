// screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/medicine_viewmodel.dart';
import 'add_medicine_screen.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MedicineViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Medicine Reminder')),
      body: vm.medicines.isEmpty
          ? const Center(
        child: Text(
          'No medicines added yet',
          style: TextStyle(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: vm.medicines.length,
        itemBuilder: (_, i) {
          final med = vm.medicines[i];
          return ListTile(
            title: Text(med.name),
            subtitle: Text('${med.dose} • ${DateFormat.jm().format(med.time)}'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddMedicineScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
