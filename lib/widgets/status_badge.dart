import 'package:flutter/material.dart';

import '../models/ups.dart';

/// Cor e ícone de cada status, usados em mais de um widget.
extension StatusUpsVisual on StatusUps {
  Color get cor => switch (this) {
        StatusUps.operando => const Color(0xFF2E9E57),
        StatusUps.atencao => const Color(0xFFF59E0B),
        StatusUps.defeito => const Color(0xFFDC2626),
      };

  IconData get icone => switch (this) {
        StatusUps.operando => Icons.check_circle,
        StatusUps.atencao => Icons.warning_amber_rounded,
        StatusUps.defeito => Icons.error,
      };
}

class StatusBadge extends StatelessWidget {
  final StatusUps status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context).colorScheme;
    // Mistura com a cor do texto para manter contraste no claro e no escuro.
    final texto = Color.lerp(status.cor, tema.onSurface, 0.4)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: status.cor.withAlpha(36),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(status.icone, size: 14, color: status.cor),
          const SizedBox(width: 5),
          Text(
            status.rotulo,
            style: TextStyle(color: texto, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
