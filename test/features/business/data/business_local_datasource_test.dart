import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/database/local_db.dart';
import 'package:hissa/src/features/business/data/datasource/business_local_datasource.dart';
import 'package:hissa/src/features/business/data/datasource/business_sql.dart';
import 'package:hissa/src/features/business/data/dto/business_dto.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  late Database database;
  late BusinessLocalDatasource localDatasource;
  setUp(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    final db = await AppLocalDatabase.init(
      sql: BusinessSql.business,
      factory: databaseFactory,
    );
    database = db.data!;
    localDatasource = BusinessLocalDatasource(database: database);
  });
  tearDown(() async {
    await database.close();
  });
  group('valid test : local db business test', () {
    test('create business test ', () async {
      final result = await localDatasource.create(business);

      expect(result.success, true);
    });

    test('get business test', () async {
      await localDatasource.create(business);
      final result = await localDatasource.getbusiness();
      expect(result.data?.isNotEmpty, true);
      expect(result.data?[0].id, business.id);
    });

    test('update business name test', () async {
      await localDatasource.create(business);
      await localDatasource.create(business2);
      final update = await localDatasource.updatebusinesName(
        business2.id,
        'testnew',
      );
      expect(update.success, true);
      final verify = await localDatasource.getbusiness();
      expect(verify.data?[1].businessName, 'testnew');
    });
    test('delete business test', () async {
      await localDatasource.create(business);
      await localDatasource.create(business2);
      final delete = await localDatasource.deletebusiness(business.id);
      expect(delete.success, true);
      final verify = await localDatasource.getbusiness();
      expect(verify.data?.length, 1);
      expect(verify.data?[0].businessName, business2.businessName);
    });
  });

  group('Error test: localdb test ', () {
    late Database mockdatabase;
    setUp(() {
      mockdatabase = MockDatabase();
      localDatasource = BusinessLocalDatasource(database: mockdatabase);
    });
    test('catch error when create business', () async {
      when(() => mockdatabase.insert('business', {})).thenThrow('error');

      final result = await localDatasource.create(business);
      expect(result.failure, true);
    });
    test('catch error when reading db', () async {
      when(() => mockdatabase.query('business')).thenThrow('error');
      final result = await localDatasource.getbusiness();
      expect(result.failure, true);
    });
    test('catch error when updating name ', () async {
      when(
        () => mockdatabase.update('business', any(),where: any(named: 'where'),whereArgs: any(named:'whereArgs' ))
      ).thenThrow('no field exist');
      final result = await localDatasource.updatebusinesName(
        '123',
        'beauty parlor',
      );
      expect(result.failure, true);
      
       expect(result.error, 'no field exist');
    });
    test('catch error when deleting ', () async {
      when(
        () => mockdatabase.delete('business', where: any(named: 'where'),whereArgs: any(named:'whereArgs' ))
      ).thenThrow('no such column');
      final result = await localDatasource.deletebusiness(
        '123',
        
      );
      expect(result.failure, true);
      
       
    });
  });
}

class MockDatabase extends Mock implements Database {}

final business = BusinessDto(
  id: 'test123',
  currentUserId: 'user123',
  businessName: 'testbusiness',
  partnersProfiles: ['test123url,test321url'],
  totalEarned: '30000',
  totalInvested: '150000',
  createdAt: DateTime.now(),
);

final business2 = BusinessDto(
  id: 'test123mj',
  currentUserId: 'user123bh',
  businessName: 'testbusinesshbh',
  partnersProfiles: ['test123url,test321url'],
  totalEarned: '916161',
  totalInvested: '80000',
  createdAt: DateTime.now(),
);
