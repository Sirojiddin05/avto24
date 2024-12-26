import 'dart:developer';
import 'dart:io';

import 'package:avto_24_navigator_package/core/config/storage_keys.dart';
import 'package:avto_24_navigator_package/core/error/exception_handler.dart';
import 'package:avto_24_navigator_package/features/map/domain/entities/fuel_location_entity.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class FuelLocationsDbHelper {
  FuelLocationsDbHelper._internal();
  static final FuelLocationsDbHelper _instance = FuelLocationsDbHelper._internal();
  factory FuelLocationsDbHelper() => _instance;

  static late final Database database;

  Future<void> init() async {
    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, StorageKeys.fuelLocationsDb);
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
    await database.execute('''CREATE TABLE IF NOT EXISTS ${StorageKeys.fuelLocationsTable}(
            id INTEGER PRIMARY KEY,
            name TEXT NOT NULL,
            legal_name TEXT NOT NULL,
            location_appearance TEXT,
            address TEXT NOT NULL,
            is_open_now INTEGER NOT NULL,
            is_open_24_7 INTEGER NOT NULL,
            latitude TEXT NOT NULL,
            longitude TEXT NOT NULL
        )''');
  }

  Future<void> saveLocationsList(List<FuelLocationEntity> locations) async {
    try {
      if (database.isOpen) {
        if (locations.isEmpty) {
          return;
        }
        final location = locations.first;
        final json = location.toJson();
        for (final key in json.keys) {
          await checkAndAddColumn(StorageKeys.fuelLocationsTable, key, getTypes(json[key]));
        }
        for (var element in locations) {
          var values = element.toJson();
          try {
            await database.insert(
              StorageKeys.fuelLocationsTable,
              values,
              conflictAlgorithm: ConflictAlgorithm.replace,
            );
          } catch (e) {
            log('saveLocationsListError: ${e.toString()}');
          }
        }
      }
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  Future<List<Map<String, dynamic>>> fetchLocations({
    String? where,
    List<dynamic>? whereArgs,
  }) async {
    try {
      final results = await database.rawQuery(
        'SELECT * FROM ${StorageKeys.fuelLocationsTable} $where',
        whereArgs,
      );
      final locations = List.generate(
        results.length,
        (index) {
          return {
            "id": results[index]['id'],
            "name": results[index]['location_name'],
            "legal_name": results[index]['legal_name'],
            "location_appearance": results[index]['location_appearance'],
            "address": results[index]['address'],
            "is_open_now": results[index]['is_open_now'] == 1,
            "is_open_24_7": results[index]['is_open_24_7'] == 1,
            "latitude": double.tryParse(results[index]['latitude'] as String) ?? 0,
            "longitude": double.tryParse(results[index]['longitude'] as String) ?? 0,
          };
        },
      );
      return locations;
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }

  Future<void> insert(String table, Map<String, dynamic> row) async {
    try {
      await database.insert(table, row, conflictAlgorithm: ConflictAlgorithm.replace);
    } catch (e) {
      await init();
      await database.insert(table, row, conflictAlgorithm: ConflictAlgorithm.replace);
    }
  }

  Future<void> deleteItems(List<int> ids) async {
    try {
      final idsString = ids.join(',');
      await database.delete(
        StorageKeys.fuelLocationsTable,
        where: 'id IN ($idsString)',
      );
    } catch (e) {
      log('deleteItemsError: ${e.toString()}');
      throw CacheException(errorMessage: e.toString());
    }
  }

  Future<void> checkAndAddColumn(String tableName, String columnName, String columnType) async {
    List<Map<String, dynamic>> result = await database.rawQuery('PRAGMA table_info($tableName);');
    bool columnExists = result.any((row) => row['name'] == columnName);
    if (!columnExists) {
      await database.execute('ALTER TABLE $tableName ADD COLUMN $columnName $columnType');
    }
  }

  String getTypes(dynamic value) {
    if (value is int) {
      return 'INTEGER';
    } else if (value is bool) {
      return 'INTEGER';
    } else if (value is double) {
      return 'REAL';
    }
    return 'TEXT';
  }
}
