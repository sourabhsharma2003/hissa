import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/business/data/dto/business_dto.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class BusinessLocalDatasource {
  final Database database;
  const BusinessLocalDatasource({required this.database});

  Future<Result<void>> create(BusinessDto dto) async {
    try {
      await database.insert(
        'business',
        dto.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      return Result.success(null);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  Future<Result<List<BusinessDto>>> getbusiness() async {
    try {
      final result = await database.query('business');
      final business = result
          .map((data) => BusinessDto.fromjson(data))
          .toList();
      return Result.success(business);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  Future<Result<void>> updatebusinesName(BusinessDto business) async {
    try {
      await database.update(
        'business',
        business.toJson(),
        where: 'id=?',
        whereArgs: [business.id],
      );
      return Result.success(null);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  Future<Result<void>> deletebusiness(String id) async {
    try {
      await database.delete('business', where: 'id=?', whereArgs: [id]);
      return Result.success(null);
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
}
