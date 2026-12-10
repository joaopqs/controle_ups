import 'package:flutter/material.dart';

import '../models/ups.dart';
import 'status_badge.dart';

class UpsCard extends StatelessWidget {
  final Ups ups;
  final VoidCallback? onTap;
  const UpsCard({super.key, required this.ups, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.battery_charging_full),
        title: Text(ups.nome),
        subtitle: Text(ups.pop),
        trailing: StatusBadge(status: ups.status),
        onTap: onTap,
      ),
    );
  }
}
