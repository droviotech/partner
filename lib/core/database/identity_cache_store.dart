import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

import '../auth/session_store.dart';
import 'app_database.dart';

class _MemoryEntry {
  const _MemoryEntry(this.value, this.storedAt);

  final Object? value;
  final DateTime storedAt;
}

/// 按数字主体（合作方档案 ID）隔离的业务缓存与本地数据清理入口。
///
/// 只清业务数据与内存缓存，不删除语言偏好等全局设置。
@singleton
class IdentityCacheStore {
  IdentityCacheStore({
    required AppDatabase database,
    required SessionStore sessionStore,
  }) : _database = database,
       _sessionStore = sessionStore;

  final AppDatabase _database;
  final SessionStore _sessionStore;
  final Map<int, Map<String, _MemoryEntry>> _memory = {};
  final StreamController<int?> _cleared = StreamController<int?>.broadcast();

  /// 清理事件：值为被清理的 scopeId，null 表示清空全部。
  Stream<int?> get cleared => _cleared.stream;

  T? read<T>(int scopeId, String key, {Duration? maxAge}) {
    final entry = _memory[scopeId]?[key];
    if (entry == null) return null;
    if (maxAge != null && DateTime.now().difference(entry.storedAt) > maxAge) {
      _memory[scopeId]?.remove(key);
      return null;
    }
    return entry.value as T?;
  }

  void write(int scopeId, String key, Object? value) {
    (_memory[scopeId] ??= {})[key] = _MemoryEntry(value, DateTime.now());
  }

  Future<void> clearScope(int scopeId) async {
    await (_database.delete(
      _database.readMessages,
    )..where((row) => row.scopeId.equals(scopeId))).go();
    await (_database.delete(
      _database.commandQueueEntries,
    )..where((row) => row.scopeId.equals(scopeId))).go();
    _memory.remove(scopeId);
    _cleared.add(scopeId);
  }

  Future<void> clearAllScopes() async {
    await _database.delete(_database.readMessages).go();
    await _database.delete(_database.commandQueueEntries).go();
    _memory.clear();
    _cleared.add(null);
  }

  /// 清理当前会话主体对应的业务缓存；读不到主体 ID 时清空全部兜底。
  Future<void> clearCurrentScope() async {
    final subjectId = await _sessionStore.readSubjectId();
    if (subjectId == null) {
      await clearAllScopes();
    } else {
      await clearScope(subjectId);
    }
  }

  @visibleForTesting
  int memoryScopeCount() => _memory.length;
}
