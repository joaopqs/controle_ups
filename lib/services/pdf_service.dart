import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/ups.dart';

/// Monta o relatório em PDF e entrega o arquivo (no navegador, é um download).
class PdfService {
  String _data(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/'
      '${d.month.toString().padLeft(2, '0')}/${d.year}';

  Future<void> exportar(List<Ups> lista) async {
    final doc = pw.Document();

    // MultiPage cria páginas novas quando o conteúdo não cabe em uma.
    doc.addPage(
      pw.MultiPage(
        build: (_) => [
          pw.Header(level: 0, text: 'Relatório de UPS'),
          pw.Text('Gerado em ${_data(DateTime.now())}. Total: ${lista.length}'),
          for (final ups in lista) ...[
            pw.Header(level: 1, text: '${ups.nome} (${ups.pop})'),
            pw.Text('Status: ${ups.status.rotulo}'),
            pw.SizedBox(height: 4),
            if (ups.manutencoes.isEmpty) pw.Text('Sem manutenções registradas.'),
            for (final m in ups.manutencoes)
              pw.Bullet(text: '${_data(m.data)}: ${m.descricao}'),
          ],
        ],
      ),
    );

    await Printing.sharePdf(
      bytes: await doc.save(),
      filename: 'relatorio_ups.pdf',
    );
  }
}
