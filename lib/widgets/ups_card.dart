import 'package:flutter/material.dart';

import '../models/ups.dart';
import 'status_badge.dart';

class UpsCard extends StatelessWidget {
  final Ups ups;
  final VoidCallback? onTap;
  const UpsCard({super.key, required this.ups, this.onTap});

  @override
  Widget build(BuildContext context) {
    final texto = Theme.of(context).textTheme;
    final n = ups.manutencoes.length;
    final apoio = Theme.of(context).colorScheme.onSurfaceVariant;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: ups.status.cor.withAlpha(36),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.battery_charging_full, color: ups.status.cor),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ups.nome,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: texto.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      n == 0 ? ups.pop : '${ups.pop} · $n manutenç${n == 1 ? 'ão' : 'ões'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: texto.bodyMedium?.copyWith(color: apoio),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              StatusBadge(status: ups.status),
            ],
          ),
        ),
      ),
    );
  }
}
