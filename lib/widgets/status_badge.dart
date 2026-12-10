import 'package:flutter/material.dart';

import '../models/ups.dart';

class StatusBadge extends StatelessWidget {
  final StatusUps status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final cor = switch (status) {
      StatusUps.operando => Colors.green.shade800,
      StatusUps.atencao => Colors.orange.shade900,
      StatusUps.defeito => Colors.red.shade800,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: cor),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(status.rotulo, style: TextStyle(color: cor, fontSize: 12)),
    );
  }
}
