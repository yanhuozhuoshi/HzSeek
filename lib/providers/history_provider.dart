import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/tuning_record.dart';

class HistoryState {
  final List<TuningRecord> records;

  const HistoryState({this.records = const []});

  HistoryState copyWith({List<TuningRecord>? records}) {
    return HistoryState(records: records ?? this.records);
  }
}

class HistoryNotifier extends Notifier<HistoryState> {
  static const String _keyRecords = 'tuning_records';

  @override
  HistoryState build() {
    _loadRecords();
    return const HistoryState();
  }

  Future<void> _loadRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_keyRecords);
    if (jsonStr == null) return;

    try {
      final List<dynamic> jsonList = jsonDecode(jsonStr);
      final records = jsonList
          .map((j) => TuningRecord.fromJson(j as Map<String, dynamic>))
          .toList();
      state = state.copyWith(records: records);
    } catch (_) {}
  }

  Future<void> addRecord(TuningRecord record) async {
    final updated = [record, ...state.records].take(50).toList();
    state = state.copyWith(records: updated);
    await _saveRecords();
  }

  Future<void> deleteRecord(String id) async {
    final updated = state.records.where((r) => r.id != id).toList();
    state = state.copyWith(records: updated);
    await _saveRecords();
  }

  Future<void> clearAll() async {
    state = const HistoryState();
    await _saveRecords();
  }

  Future<void> _saveRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = state.records.map((r) => r.toJson()).toList();
    await prefs.setString(_keyRecords, jsonEncode(jsonList));
  }
}

final historyProvider = NotifierProvider<HistoryNotifier, HistoryState>(() {
  return HistoryNotifier();
});
