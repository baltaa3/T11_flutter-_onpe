import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../theme/onpe_colors.dart';

/// Detalle de participación según electores en el extranjero o territorio nacional.
class ParticipacionAmbitoScreen extends StatelessWidget {
  const ParticipacionAmbitoScreen({super.key, required this.extranjero});

  final bool extranjero;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('ELECCIONES GENERALES 2016'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
        child: extranjero ? const _ContenidoExtranjero() : const _ContenidoNacional(),
      ),
    );
  }
}

class _ContenidoExtranjero extends StatelessWidget {
  const _ContenidoExtranjero();

  @override
  Widget build(BuildContext context) {
    const participacion = 44.0;
    const ausentismo = 56.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.print_outlined, color: OnpeColors.navy, size: 22),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'SEGUNDA ELECCIÓN PRESIDENCIAL 2016: PARTICIPACIÓN CIUDADANA',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'ACTAS CONTABILIZADAS',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: OnpeColors.brownMuted,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'ÁMBITO'),
          value: 'Extranjero',
          items: const [
            DropdownMenuItem(value: 'Nacional', child: Text('Nacional')),
            DropdownMenuItem(value: 'Extranjero', child: Text('Extranjero')),
          ],
          onChanged: (_) {},
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green.shade600, size: 36),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ESTADO DEL PROCESO'),
                      SizedBox(height: 4),
                      Text(
                        'ACTUALIZADO EL 20/06/2016 A LAS 19:16 h',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'DISTRIBUCIÓN DE PARTICIPACIÓN',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: OnpeColors.brownMuted,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 56,
                      sections: [
                        PieChartSectionData(
                          color: OnpeColors.navy,
                          value: participacion,
                          title: '',
                          radius: 44,
                        ),
                        PieChartSectionData(
                          color: Colors.grey.shade400,
                          value: ausentismo,
                          title: '',
                          radius: 44,
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  '${participacion.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: OnpeColors.navy,
                  ),
                ),
                const Text('PARTICIPACIÓN', style: TextStyle(fontSize: 12)),
                const SizedBox(height: 12),
                _LegendLine(color: OnpeColors.navy, text: 'PARTICIPACIÓN (44.0%)'),
                _LegendLine(color: Colors.grey.shade400, text: 'AUSENTISMO (56.0%)'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ELECTORES HÁBILES: 884,924',
                  style: TextStyle(fontWeight: FontWeight.w800, color: OnpeColors.navy),
                ),
                const SizedBox(height: 12),
                _StatRow(label: 'TOTAL ASISTIERON', value: '389,510'),
                const Divider(),
                _StatRow(label: 'TOTAL NO ASISTIERON', value: '495,414'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'CONSULTA DE PARTICIPACIÓN DETALLADO',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12, color: OnpeColors.navy),
        ),
        const SizedBox(height: 8),
        Card(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(OnpeColors.goldLight),
              columns: const [
                DataColumn(label: Text('CONTINENTE', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11))),
                DataColumn(label: Text('HÁBILES', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11))),
                DataColumn(label: Text('ASISTIERON', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11))),
                DataColumn(label: Text('% PART.', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11))),
              ],
              rows: const [
                DataRow(cells: [
                  DataCell(Text('AFRICA')),
                  DataCell(Text('1,234')),
                  DataCell(Text('612')),
                  DataCell(Text('49.6%')),
                ]),
                DataRow(cells: [
                  DataCell(Text('AMERICA')),
                  DataCell(Text('820,000')),
                  DataCell(Text('360,400')),
                  DataCell(Text('44.0%')),
                ]),
                DataRow(cells: [
                  DataCell(Text('ASIA')),
                  DataCell(Text('45,000')),
                  DataCell(Text('19,800')),
                  DataCell(Text('44.0%')),
                ]),
                DataRow(cells: [
                  DataCell(Text('EUROPA')),
                  DataCell(Text('18,000')),
                  DataCell(Text('7,920')),
                  DataCell(Text('44.0%')),
                ]),
                DataRow(cells: [
                  DataCell(Text('OCEANIA')),
                  DataCell(Text('690')),
                  DataCell(Text('304')),
                  DataCell(Text('44.0%')),
                ]),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ContenidoNacional extends StatelessWidget {
  const _ContenidoNacional();

  @override
  Widget build(BuildContext context) {
    const participacion = 81.543;
    const ausentismo = 18.457;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.print_outlined, color: OnpeColors.navy, size: 22),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'SEGUNDA ELECCIÓN PRESIDENCIAL 2016: PARTICIPACIÓN CIUDADANA',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'ACTAS CONTABILIZADAS',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            color: OnpeColors.brownMuted,
          ),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          decoration: const InputDecoration(labelText: 'ÁMBITO'),
          value: 'Nacional',
          items: const [
            DropdownMenuItem(value: 'Nacional', child: Text('Nacional')),
            DropdownMenuItem(value: 'Extranjero', child: Text('Extranjero')),
          ],
          onChanged: (_) {},
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green.shade600, size: 36),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ESTADO DEL PROCESO'),
                      SizedBox(height: 4),
                      Text(
                        'ACTUALIZADO EL 20/06/2016 A LAS 19:16 h',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'DISTRIBUCIÓN DE PARTICIPACIÓN',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: OnpeColors.brownMuted,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 2,
                      centerSpaceRadius: 56,
                      sections: [
                        PieChartSectionData(
                          color: OnpeColors.navy,
                          value: participacion,
                          title: '',
                          radius: 44,
                        ),
                        PieChartSectionData(
                          color: Colors.grey.shade400,
                          value: ausentismo,
                          title: '',
                          radius: 44,
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  '${participacion.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: OnpeColors.navy,
                  ),
                ),
                const Text('PARTICIPACIÓN', style: TextStyle(fontSize: 12)),
                const SizedBox(height: 12),
                _LegendLine(color: OnpeColors.navy, text: 'PARTICIPACIÓN (81.543%)'),
                _LegendLine(
                  color: Colors.grey.shade400,
                  text: 'AUSENTISMO (18.457%)',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ELECTORES HÁBILES (TERRITORIO NACIONAL)',
                  style: TextStyle(fontWeight: FontWeight.w700, color: OnpeColors.brownMuted, fontSize: 11),
                ),
                const SizedBox(height: 6),
                const Text(
                  '22,017,030',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22, color: OnpeColors.navy),
                ),
                const SizedBox(height: 12),
                _StatRow(label: 'PARTICIPARON', value: '17,953,256'),
                const Divider(),
                _StatRow(label: 'NO PARTICIPARON', value: '4,063,774'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _LegendLine extends StatelessWidget {
  const _LegendLine({required this.color, required this.text});

  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(width: 12, height: 12, color: color),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 11))),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w600, color: Colors.grey.shade800)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w800, color: OnpeColors.navy)),
      ],
    );
  }
}
