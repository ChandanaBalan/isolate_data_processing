import 'dart:isolate';

import '../mappers/entity_isolate_transfer.dart';

@pragma('vm:entry-point')
void processDataIsolate(SendPort mainToWorker) {
  final fromMain = ReceivePort();
  mainToWorker.send(fromMain.sendPort);

  fromMain.listen((Object? message) {
    try {
      if (message is! List) {
        mainToWorker
            .send(<String, Object?>{'error': 'Invalid message type'});
        return;
      }
      final data = EntityIsolateTransfer.fromPayloadList(message);
      if (data.isEmpty) {
        mainToWorker.send(const <Map<String, Object?>>[]);
        return;
      }
      data.sort((a, b) => a.value.compareTo(b.value));
      mainToWorker.send(EntityIsolateTransfer.toPayload(data));
    } on FormatException catch (e) {
      mainToWorker
          .send(<String, Object?>{'error': e.message});
    } catch (e) {
      mainToWorker
          .send(<String, Object?>{'error': 'Processing error: $e'});
    } finally {
      fromMain.close();
      Isolate.current.kill();
    }
  });
}
