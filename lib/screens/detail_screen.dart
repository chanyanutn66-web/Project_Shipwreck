import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/wreck.dart';
import '../services/wreck_service.dart';
import 'add_edit_screen.dart';

class DetailScreen extends StatelessWidget {
  final Wreck wreck;
  const DetailScreen({super.key, required this.wreck});

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<WreckService>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: Text(wreck.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditScreen(wreck: wreck),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              final confirm = await showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('ยืนยันการลบ'),
                  content: const Text('คุณแน่ใจหรือไม่ว่าต้องการลบซากเรือนี้?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text('ยกเลิก'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('ลบ'),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                service.deleteWreck(wreck.id);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            if (wreck.imageUrl != null)
              Image.network(wreck.imageUrl!, height: 220, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text('ชื่อ: ${wreck.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text('สถานที่: ${wreck.location}', style: const TextStyle(fontSize: 16)),
            Text('วันที่ค้นพบ: ${DateFormat('yyyy-MM-dd').format(wreck.discoveredDate)}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Text('รายละเอียด:\n${wreck.description}', style: const TextStyle(fontSize: 15)),
          ],
        ),
      ),
    );
  }
}
