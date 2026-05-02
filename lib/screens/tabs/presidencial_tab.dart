import 'package:flutter/material.dart';
import '../../theme/onpe_colors.dart';

/// Pestañas superiores + contenido tipo “Resumen / Resultados / Votos”.
class PresidencialTab extends StatefulWidget {
  const PresidencialTab({super.key});

  @override
  State<PresidencialTab> createState() => _PresidencialTabState();
}

class _PresidencialTabState extends State<PresidencialTab> {
  int _topTab = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SegmentRow(
            selected: _topTab,
            onChanged: (i) => setState(() => _topTab = i),
          ),
          const SizedBox(height: 12),
          if (_topTab == 0) const _ResumenGeneral(),
          if (_topTab == 1) const _ResultadosPresidenciales(),
          if (_topTab == 2) const _ResultadosPorTipoVoto(),
        ],
      ),
    );
  }
}

class _SegmentRow extends StatelessWidget {
  const _SegmentRow({required this.selected, required this.onChanged});

  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final labels = [
      'RESUMEN GENERAL',
      'RESULTADOS PRESIDENCIALES',
      'RESULTADOS POR TIPOS DE VOTOS',
    ];
    return Column(
      children: List.generate(labels.length, (i) {
        final on = selected == i;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: InkWell(
            onTap: () => onChanged(i),
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
              decoration: BoxDecoration(
                color: on ? OnpeColors.navy : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: on ? OnpeColors.navy : OnpeColors.gold,
                  width: 1.5,
                ),
              ),
              child: Text(
                labels[i],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: on ? Colors.white : OnpeColors.gold,
                  height: 1.2,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _GoldBanner extends StatelessWidget {
  const _GoldBanner({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: OnpeColors.gold,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 12,
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}

class _ResumenGeneral extends StatelessWidget {
  const _ResumenGeneral();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _GoldBanner(text: 'RESUMEN GENERAL DE ELECCIONES PRESIDENCIALES'),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _KpiCard(
                title: 'ACTAS PROCESADAS',
                value: '100%',
                subtitle: 'Totalidad',
                accent: OnpeColors.navy,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _KpiCard(
                title: 'ACTAS CONTABILIZADAS',
                value: '100%',
                subtitle: 'Escrutinio',
                accent: OnpeColors.gold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          'ACTUALIZADO EL 20/06/2016 A LAS 19:16 H.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
        ),
        const SizedBox(height: 16),
        _SimpleTable(
          title: 'ORGANIZACIONES POLÍTICAS',
          columns: const ['ORGANIZACIÓN', 'TOTAL', '% VÁLIDOS'],
          rows: const [
            ['PPK', '8,596,435', '49.870%'],
            ['FP', '8,641,142', '50.130%'],
          ],
        ),
        const SizedBox(height: 12),
        _SimpleTable(
          title: 'AVANCE DE ESCRUTINIO',
          columns: const ['CONCEPTO', 'TOTAL', '%'],
          rows: const [
            ['PROCESADAS', '86,088', '100%'],
            ['CONTABILIZADAS', '86,088', '100%'],
          ],
        ),
      ],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.accent,
  });

  final String title;
  final String value;
  final String subtitle;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: OnpeColors.navy,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 4),
            Container(height: 4, decoration: BoxDecoration(color: accent)),
          ],
        ),
      ),
    );
  }
}

class _SimpleTable extends StatelessWidget {
  const _SimpleTable({
    required this.title,
    required this.columns,
    required this.rows,
  });

  final String title;
  final List<String> columns;
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title.isNotEmpty)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: OnpeColors.gold,
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 11,
              ),
            ),
          ),
        Table(
          border: TableBorder.all(color: const Color(0xFFE0E0E0)),
          children: [
            TableRow(
              decoration: const BoxDecoration(color: Color(0xFFEEEEEE)),
              children: columns
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        c,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            ...rows.asMap().entries.map((e) {
              final alt = e.key.isOdd;
              return TableRow(
                decoration: BoxDecoration(
                  color: alt ? OnpeColors.rowAlt : Colors.white,
                ),
                children: e.value
                    .map(
                      (cell) => Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(cell, style: const TextStyle(fontSize: 11)),
                      ),
                    )
                    .toList(),
              );
            }),
          ],
        ),
      ],
    );
  }
}

class _ResultadosPresidenciales extends StatelessWidget {
  const _ResultadosPresidenciales();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          color: OnpeColors.navy,
          child: const Text(
            'SEGUNDA ELECCIÓN PRESIDENCIAL 2016: RESULTADOS PRESIDENCIALES',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(10),
          color: OnpeColors.gold,
          child: const Text(
            'RESULTADOS DE ELECCIONES PRESIDENCIALES',
            style: TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 12),
        const _SimpleTable(
          title: '',
          columns: [
            'ORGANIZACIÓN POLÍTICA',
            'TOTAL',
            '% VOTOS VÁLIDOS',
          ],
          rows: [
            ['PPK', '8,596,435', '49.870%'],
            ['FUERZA POPULAR', '8,641,142', '50.130%'],
          ],
        ),
      ],
    );
  }
}

class _ResultadosPorTipoVoto extends StatelessWidget {
  const _ResultadosPorTipoVoto();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          color: OnpeColors.gold,
          child: const Text(
            'RESULTADOS POR TIPO DE VOTOS',
            style: TextStyle(
              color: OnpeColors.navy,
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ÁMBITO',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEEEEE),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('PERÚ'),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const _SimpleTable(
          title: 'VOTOS',
          columns: ['TIPO DE VOTO', 'TOTAL', '%'],
          rows: [
            ['VOTOS VÁLIDOS', '17,355,504', '95.512%'],
            ['VOTOS BLANCOS', '311,701', '1.714%'],
            ['VOTOS NULOS', '508,083', '2.794%'],
          ],
        ),
      ],
    );
  }
}
