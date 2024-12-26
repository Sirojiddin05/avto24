import 'dart:developer';
import 'dart:io';

import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_entity.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class PinImagesDbHelper {
  PinImagesDbHelper._internal();
  static final PinImagesDbHelper _instance = PinImagesDbHelper._internal();
  factory PinImagesDbHelper() => _instance;
  static late final Database database;

  Future<void> init() async {
    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, StorageKeys.locationPinsDb);
    var exists = await databaseExists(path);
    if (!exists) {
      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (error) {
        log(error.toString());
      }
    }
    database = await openDatabase(path, readOnly: false, onOpen: (db) {});
    await _createTable();
  }

  Future<void> _createTable() async {
    await database.execute('''CREATE TABLE IF NOT EXISTS ${StorageKeys.locationPinsTable}(
            key TEXT,
            location_appearance TEXT
        )''');
  }

  Future<void> addPinImage(String key, String locationAppearance) async {
    try {
      await database.insert(
        StorageKeys.locationPinsTable,
        <String, dynamic>{
          "key": key,
          "location_appearance": locationAppearance,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  Future<Map<String, dynamic>?> getPinImageByKey(String key) async {
    final List<Map<String, dynamic>> result = await database.query(
      StorageKeys.locationPinsTable,
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<void> deleteAllPinImages() async {
    try {
      await database.delete(StorageKeys.locationPinsTable);
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }
}
