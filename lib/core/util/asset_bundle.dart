import 'dart:async';

import 'package:avto_24_navigator_package/core/config/app_constants.dart';
import 'package:flutter/services.dart';

// class Avto24NavigatorAssetBundle extends PlatformAssetBundle {
//   @override
//   Future<ByteData> load(String key) async {
//     if (key.contains("AssetManifest.bin")) {
//       return Future<ByteData>.value(await rootBundle.load(key));
//     }
//     final packageAssetPath = 'packages/${AppConstants.packageName}/$key';
//     final assetBytes = await rootBundle.load(packageAssetPath);
//     return Future<ByteData>.value(assetBytes);
//   }
//
//   @override
//   Future<ImmutableBuffer> loadBuffer(String key) async {
//     final packageAssetPath = 'packages/${AppConstants.packageName}/$key';
//     return ImmutableBuffer.fromAsset(packageAssetPath);
//   }
// }
