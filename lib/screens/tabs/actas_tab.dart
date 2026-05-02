import 'package:flutter/material.dart';
import '../../theme/onpe_colors.dart';

class ActasTab extends StatefulWidget {
  const ActasTab({super.key});

  @override
  State<ActasTab> createState() => _ActasTabState();
}

class _ActasTabState extends State<ActasTab> {
  final _controller = TextEditingController();
  int _modo = 1; // 0 ubigeo, 1 número

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'CONSULTA DE ACTAS',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: OnpeColors.brownMuted,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _ModeChip(
                  label: 'POR UBIGEO',
                  selected: _modo == 0,
                  onTap: () => setState(() => _modo = 0),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ModeChip(
                  label: 'POR NÚMERO',
                  selected: _modo == 1,
                  onTap: () => setState(() => _modo = 1),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: OnpeColors.navy,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'SEGUNDA ELECCIÓN PRESIDENCIAL 2016: ACTAS POR ${_modo == 1 ? "NÚMERO" : "UBIGEO"}'
                        .toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.print, color: Colors.white, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Icon(Icons.check_circle, color: Colors.green.shade600, size: 40),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    color: const Color(0xFFEEEEEE),
                    child: const Text(
                      'ACTUALIZADO EL 20/06/2016 A LAS 19:16 H.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'NÚMERO DE ACTA',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: OnpeColors.brownMuted,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              hintText: 'Ingrese número de acta',
              suffixIcon: Icon(Icons.pin_outlined),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: OnpeColors.navy,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () {},
            icon: const Icon(Icons.search),
            label: const Text('BUSCAR'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: OnpeColors.brownMuted,
              side: BorderSide(color: OnpeColors.gold),
              backgroundColor: OnpeColors.goldLight,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            onPressed: () => _controller.clear(),
            icon: const Icon(Icons.refresh),
            label: const Text('LIMPIAR'),
          ),
        ],
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: selected ? OnpeColors.navy : const Color(0xFFEEEEEE),
          borderRadius: BorderRadius.circular(6),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 11,
            color: selected ? Colors.white : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}
