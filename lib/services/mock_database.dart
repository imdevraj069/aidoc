import '../models/diagnosis_record.dart';
import 'package:flutter/foundation.dart'; 

// --- Mock Database ---
class MockDatabase {
  static final List<DiagnosisRecord> records = [];
  static final ValueNotifier<int> recordCountNotifier = ValueNotifier<int>(0);
  static final ValueNotifier<bool> dataChangedNotifier = ValueNotifier<bool>(false);

  static void saveRecord(DiagnosisRecord record) {
    records.add(record);
    recordCountNotifier.value = records.length;
  }

  static List<DiagnosisRecord> getRecords() {
    return List.from(records);
  }

  static int getRecordCount() {
    return records.length;
  }

  static Future<void> syncAllRecords() async {
    await Future.delayed(const Duration(seconds: 2));
    for (var record in records) {
      record.isSynced = true;
    }
    dataChangedNotifier.value = !dataChangedNotifier.value;
  }
}