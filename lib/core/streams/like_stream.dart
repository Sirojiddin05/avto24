import 'dart:async';

class LikeStream {
  final StreamController<Map<String, dynamic>> _likeStreamController =
      StreamController<Map<String, dynamic>>.broadcast();
  Stream<Map<String, dynamic>> get stream => _likeStreamController.stream;
  StreamSink<Map<String, dynamic>> get sink => _likeStreamController.sink;
}
