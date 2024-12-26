import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/services/storage_repository.dart';

part 'deep_link_event.dart';
part 'deep_link_state.dart';

class DeepLinkBloc extends Bloc<DeepLinkEvent, DeepLinkState> {
  static const dlStream = EventChannel('${AppConstants.shareUrl}events');
  static const platform = MethodChannel('${AppConstants.shareUrl}channel');
  final StreamController<String> _stateController = StreamController();
  Stream<String> get dlState => _stateController.stream;
  Sink<String> get stateSink => _stateController.sink;

  DeepLinkBloc() : super(DeepLinkInitial()) {
    StorageRepository.deleteInt(StorageKeys.vendorScanned);
    StorageRepository.deleteInt(StorageKeys.locationScanned);
    startUri().then(_onRedirected);
    dlStream.receiveBroadcastStream().listen((d) => _onRedirected(d));
    on<DeepLinkChanged>((event, emit) async {
      final uri = event.uri;
      if (!uri.contains(AppConstants.shareUrl)) {
        return;
      }
      final parsedSlug = uri.replaceAll('${AppConstants.shareUrl}vendor/', '').replaceAll('/location', '');
      final ids = parsedSlug.split('/');
      final vendorId = int.tryParse(ids.first) ?? 0;
      if (vendorId == 0) return;
      final locationId = int.tryParse(ids[1]) ?? 0;
      if (locationId == 0) return;
      await StorageRepository.putInt(StorageKeys.vendorScanned, vendorId);
      await StorageRepository.putInt(StorageKeys.locationScanned, locationId);
      emit(ChargeLocationScanned(locationId, vendorId));
    });
  }

  void _onRedirected(String uri) {
    add(DeepLinkChanged(uri: uri));
    stateSink.add(uri);
  }

  Future<String> startUri() async {
    try {
      final link = await platform.invokeMethod('deeplink');
      add(DeepLinkChanged(uri: link));
      return link;
    } on PlatformException catch (e) {
      return "Failed to Invoke: '${e.message}'.";
    }
  }
}
