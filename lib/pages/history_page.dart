import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/app_localizations.dart';
import '../models/tuning_record.dart';
import '../providers/history_provider.dart';
import '../theme/app_themes.dart';
import '../widgets/glassmorphic_container.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(historyProvider);
    final s = S.of(context)!;
    final colors = Theme.of(context).extension<CustomColors>()!;

    return Scaffold(
      backgroundColor: colors.scaffoldBackground,
      appBar: AppBar(
        title: Text(s.historyTitle),
        centerTitle: true,
        actions: [
          if (history.records.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_sweep, color: colors.textSecondary),
              onPressed: () => _confirmClear(context, ref, colors, s),
            ),
        ],
      ),
      body: history.records.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 64, color: colors.textSecondary.withValues(alpha: 0.3)),
                  const SizedBox(height: 16),
                  Text(s.historyEmpty, style: TextStyle(color: colors.textSecondary, fontSize: 16)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: history.records.length,
              itemBuilder: (context, index) {
                final record = history.records[index];
                return _buildRecordCard(context, record, s, colors);
              },
            ),
    );
  }

  Widget _buildRecordCard(BuildContext context, TuningRecord record, S s, CustomColors colors) {
    final dateStr = '${record.timestamp.year}-${record.timestamp.month.toString().padLeft(2, '0')}-${record.timestamp.day.toString().padLeft(2, '0')}';
    final timeStr = '${record.timestamp.hour.toString().padLeft(2, '0')}:${record.timestamp.minute.toString().padLeft(2, '0')}';

    return GlassMorphicContainer(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('$dateStr $timeStr', style: TextStyle(fontWeight: FontWeight.bold, color: colors.textPrimary, fontSize: 13)),
              Text(s.historyPreset(record.presetName), style: TextStyle(color: colors.accentColor, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            children: record.deviations.asMap().entries.map((entry) {
              final absDev = entry.value.abs();
              final color = absDev <= 5 ? Colors.green : absDev <= 15 ? Colors.orange : Colors.redAccent;
              return Chip(
                label: Text(
                  '${entry.key + 1}: ${entry.value > 0 ? '+' : ''}${entry.value.toStringAsFixed(1)}',
                  style: const TextStyle(fontSize: 11),
                ),
                backgroundColor: color.withValues(alpha: 0.15),
                side: BorderSide.none,
                padding: EdgeInsets.zero,
                labelPadding: const EdgeInsets.symmetric(horizontal: 4),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              );
            }).toList(),
          ),
          const SizedBox(height: 4),
          Text(
            s.historyAvgDeviation(record.averageDeviation.toStringAsFixed(1)),
            style: TextStyle(color: colors.textSecondary, fontSize: 12),
          ),
        ],
      ),
    );
  }

  void _confirmClear(BuildContext context, WidgetRef ref, CustomColors colors, S s) {
    showDialog(
      context: context,
      builder: (ctx) => ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: AlertDialog(
            backgroundColor: colors.glassOverlay,
            title: Text(s.historyClearAll, style: TextStyle(color: colors.textPrimary)),
            content: Text(s.historyClearConfirm, style: TextStyle(color: colors.textSecondary)),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(s.cancel, style: TextStyle(color: colors.textSecondary)),
              ),
              TextButton(
                onPressed: () {
                  ref.read(historyProvider.notifier).clearAll();
                  Navigator.pop(ctx);
                },
                child: Text(s.confirm, style: TextStyle(color: colors.accentColor)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
