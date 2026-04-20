import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../models/tuning_preset.dart';
import '../providers/custom_tuning_provider.dart';

class CustomTuningPage extends ConsumerStatefulWidget {
  const CustomTuningPage({super.key});

  @override
  ConsumerState<CustomTuningPage> createState() => _CustomTuningPageState();
}

class _CustomTuningPageState extends ConsumerState<CustomTuningPage> {
  final _nameController = TextEditingController();
  final List<double> _frequencies = [329.63, 246.94, 196.00, 146.83, 110.00, 82.41];
  final List<String> _notes = ['E4', 'B3', 'G3', 'D3', 'A2', 'E2'];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _savePreset() {
    final name = _nameController.text.trim();
    if (name.isEmpty) return;

    final strings = <GuitarString>[];
    for (int i = 0; i < 6; i++) {
      strings.add(GuitarString(
        index: i,
        nameKey: '${i + 1}弦',
        note: _notes[i],
        frequency: _frequencies[i],
      ));
    }

    final preset = TuningPreset(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      nameKey: name,
      instrumentType: InstrumentType.guitar,
      strings: strings,
    );

    ref.read(customTuningProvider.notifier).addPreset(preset);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final customState = ref.watch(customTuningProvider);
    final s = S.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.customTuningTitle),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: s.customTuningName,
              border: const OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          ...List.generate(6, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: 60,
                    child: Text(
                      s.customTuningStringFreq(i + 1),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  Expanded(
                    child: Slider(
                      value: _frequencies[i],
                      min: 60,
                      max: 600,
                      onChanged: (val) {
                        setState(() => _frequencies[i] = val);
                      },
                    ),
                  ),
                  SizedBox(
                    width: 70,
                    child: Text(
                      '${_frequencies[i].toStringAsFixed(1)} Hz',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _savePreset,
            icon: const Icon(Icons.save),
            label: Text(s.customTuningSave),
          ),
          const SizedBox(height: 24),
          if (customState.customPresets.isNotEmpty) ...[
            const Divider(),
            ...customState.customPresets.map((preset) {
              return ListTile(
                title: Text(preset.nameKey),
                subtitle: Text(
                  preset.strings.map((s) => '${s.note}: ${s.frequency.toStringAsFixed(1)}').join(', '),
                  style: theme.textTheme.bodySmall,
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    ref.read(customTuningProvider.notifier).deletePreset(preset.id);
                  },
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}
