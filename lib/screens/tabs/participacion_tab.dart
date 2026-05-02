import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../theme/onpe_colors.dart';
import '../participacion_ambito_screen.dart';

/// Participación ciudadana: tarjeta de reporte, barras y acceso a vista detalle.
class ParticipacionTab extends StatefulWidget {
  const ParticipacionTab({super.key});

  @override
  State<ParticipacionTab> createState() => _ParticipacionTabState();
}

class _ParticipacionTabState extends State<ParticipacionTab> {
  /// false = Perú+extranjero (resumen), true = detalle estilo “Nacional” con donut.
  bool _detalle = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => setState(() => _detalle = !_detalle),
              icon: Icon(_detalle ? Icons.list : Icons.pie_chart_outline),
              label: Text(_detalle ? 'Ver resumen' : 'Ver detalle (donut)'),
            ),
          ),
          if (!_detalle) const _ResumenParticipacion(),
          if (_detalle) const _DetalleDonut(),
        ],
      ),
    );
  }
}

class _ResumenParticipacion extends StatelessWidget {
  const _ResumenParticipacion();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'REPORTE OFICIAL',
                  style: TextStyle(
                    fontSize: 11,
                    color: OnpeColors.brownMuted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'PARTICIPACIÓN CIUDADANA',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: OnpeColors.navy,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: OnpeColors.navy,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () {},
                    icon: const Icon(Icons.download),
                    label: const Text('DESCARGAR REPORTE'),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Ámbito: PERÚ + EXTRANJERO',
                  style: TextStyle(fontSize: 11, color: OnpeColors.brownMuted),
                ),
                Text(
                  'Última actualización: 10/04/2016 23:45',
                  style: TextStyle(fontSize: 11, color: OnpeColors.brownMuted),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Icon(Icons.groups_2_outlined, color: Colors.grey.shade400),
                ),
                Text(
                  'TOTAL DE ELECTORES',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
                const SizedBox(height: 6),
                const Text(
                  '22,901,954',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: OnpeColors.navy,
                  ),
                ),
                const SizedBox(height: 8),
                Container(height: 3, width: 48, color: OnpeColors.gold),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  decoration: BoxDecoration(
                    border: Border.all(color: OnpeColors.gold),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '81.8% ASISTENCIA',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: OnpeColors.navy,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _ParticipationRow(
                  label: 'PARTICIPARON',
                  value: '18,734,130',
                  pct: 0.81802,
                  pctText: '81.802%',
                  leadingColor: OnpeColors.navy,
                  barPrimary: OnpeColors.navy,
                ),
                const Divider(height: 24),
                _ParticipationRow(
                  label: 'NO PARTICIPARON',
                  value: '4,167,824',
                  pct: 0.18198,
                  pctText: '18.198%',
                  leadingColor: OnpeColors.goldLight,
                  barPrimary: OnpeColors.gold,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        _NavTile(
          icon: Icons.public,
          label: 'ELECTORES EN EL EXTRANJERO',
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ParticipacionAmbitoScreen(extranjero: true),
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        _NavTile(
          icon: Icons.location_pin,
          label: 'ELECTORES TERRITORIO NACIONAL',
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ParticipacionAmbitoScreen(extranjero: false),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _ParticipationRow extends StatelessWidget {
  const _ParticipationRow({
    required this.label,
    required this.value,
    required this.pct,
    required this.pctText,
    required this.leadingColor,
    required this.barPrimary,
  });

  final String label;
  final String value;
  final double pct;
  final String pctText;
  final Color leadingColor;
  final Color barPrimary;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.only(top: 2, right: 10),
              color: leadingColor,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                      color: OnpeColors.navy,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: OnpeColors.navy,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 10,
            backgroundColor: Colors.grey.shade300,
            color: barPrimary,
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            pctText,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
          ),
        ),
      ],
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFEEEEEE),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey.shade600,
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    color: OnpeColors.navy,
                  ),
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetalleDonut extends StatelessWidget {
  const _DetalleDonut();

  @override
  Widget build(BuildContext context) {
    const participacion = 81.543;
    const ausentismo = 18.457;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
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
