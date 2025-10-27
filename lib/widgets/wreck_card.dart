import 'package:flutter/material.dart';
import '../models/wreck.dart';
import 'package:intl/intl.dart';

class WreckCard extends StatelessWidget {
  final Wreck wreck;
  final VoidCallback onTap;

  const WreckCard({super.key, required this.wreck, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: CircleAvatar(
          backgroundImage: wreck.imageUrl != null
              ? NetworkImage(wreck.imageUrl!)
              : const AssetImage('assets/placeholder.png') as ImageProvider,
        ),
        title: Text(wreck.name),
        subtitle: Text(
          '${wreck.location}\nพบเมื่อ ${DateFormat('yyyy-MM-dd').format(wreck.discoveredDate)}',
        ),
        isThreeLine: true,
        onTap: onTap,
      ),
    );
  }
}
