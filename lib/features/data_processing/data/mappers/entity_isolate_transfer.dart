import '../../domain/entities/data_entity.dart';

/// Encodes and decodes [DataEntity] lists to isolate-safe maps (primitives only).
class EntityIsolateTransfer {
  const EntityIsolateTransfer._();

  static List<Map<String, Object?>> toPayload(List<DataEntity> list) {
    return List<Map<String, Object?>>.generate(
      list.length,
      (i) => <String, Object?>{
        'id': list[i].id,
        'value': list[i].value,
      },
      growable: false,
    );
  }

  /// Rebuilds [DataEntity] from worker output. Throws [FormatException] on bad data.
  static List<DataEntity> fromPayloadList(List<dynamic> raw) {
    final out = <DataEntity>[];
    for (var i = 0; i < raw.length; i++) {
      final item = raw[i];
      if (item is! Map) {
        throw FormatException('Record $i: expected map, got $item');
      }
      final m = _MapView(item);
      if (!m.hasKeys('id', 'value')) {
        throw FormatException('Record $i: missing id or value');
      }
      final id = m.asInt('id');
      final value = m.asString('value');
      if (id == null || value == null) {
        throw FormatException('Record $i: invalid id or value type');
      }
      out.add(DataEntity(id: id, value: value));
    }
    return out;
  }
}

class _MapView {
  _MapView(this._raw);
  final Map<dynamic, dynamic> _raw;

  bool hasKeys(String a, String b) => _raw.containsKey(a) && _raw.containsKey(b);

  int? asInt(String k) {
    final v = _raw[k];
    if (v is int) return v;
    if (v is num) return v.toInt();
    return null;
  }

  String? asString(String k) {
    final v = _raw[k];
    if (v is String) return v;
    return v?.toString();
  }
}
