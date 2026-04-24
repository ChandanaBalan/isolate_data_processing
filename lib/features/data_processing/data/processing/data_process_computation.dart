import '../mappers/entity_isolate_transfer.dart';


List<Map<String, Object?>> dataProcessPayload(List<Map<String, Object?>> input) {
  if (input.isEmpty) {
    return const <Map<String, Object?>>[];
  }
  final data = EntityIsolateTransfer.fromPayloadList(List<dynamic>.from(input));
  if (data.isEmpty) {
    return const <Map<String, Object?>>[];
  }
 
  data.sort((a, b) {
    final c = _itemNumber(a.value).compareTo(_itemNumber(b.value));
    if (c != 0) return c;
    return a.id.compareTo(b.id);
  });
  return EntityIsolateTransfer.toPayload(data);
}

int _itemNumber(String value) {
  final m = RegExp(r'(\d+)\s*$').firstMatch(value.trim());
  if (m != null) return int.parse(m.group(1)!);
  return 0;
}
