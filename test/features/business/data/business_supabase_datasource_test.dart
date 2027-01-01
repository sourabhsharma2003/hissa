import 'dart:async';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/business/data/datasource/business_supabase_source.dart';
import 'package:mocktail/mocktail.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'business_local_datasource_test.dart';

void main() {
  late SupabaseClient supabaseClient;
  late BusinessSupabaseSource businessSupabaseSource;
  late SupabaseQueryBuilder supabaseQueryBuilder;
  late PostgrestFilterBuilder<PostgrestList> postgrestFilterBuilder;
  setUp(() {
    supabaseClient = MockSupabaseClient();
    businessSupabaseSource = BusinessSupabaseSource(supabase: supabaseClient);
    supabaseQueryBuilder = MockSupabaseQueryBuilder();
    postgrestFilterBuilder = FakePostgrestListBuilder([]);
  });

  group('valid test : supabase business', () {
    test('create business test', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenAnswer((_) => supabaseQueryBuilder);
      when(
        () => supabaseQueryBuilder.insert(business.toJson()),
      ).thenAnswer((_) => postgrestFilterBuilder);

      final result = await businessSupabaseSource.create(business);

      expect(result.success, true);
    });

    test('get business test', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenAnswer((_) => supabaseQueryBuilder);
      when(
        () => supabaseQueryBuilder.select(),
      ).thenAnswer((_) => postgrestFilterBuilder);

      final result = await businessSupabaseSource.getbusiness();

      expect(result.success, true);
    });

    test('update businessName test', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenAnswer((_) => supabaseQueryBuilder);
      when(
        () => supabaseQueryBuilder.update(any()),
      ).thenAnswer((_) => postgrestFilterBuilder);

      final result = await businessSupabaseSource.updatebusinessName(
        'id',
        'name',
      );
      expect(result.success, true);
    });
    test('delete test', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenAnswer((_) => supabaseQueryBuilder);
      when(
        () => supabaseQueryBuilder.delete(),
      ).thenAnswer((_) => postgrestFilterBuilder);

      final result = await businessSupabaseSource.deletebusiness('id');
      expect(result.success, true);
    });
  });

  group('Error test: supabase business', () {
    test('create business test : unknown error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(PostgrestException(message: 'unknown error'));
      final result = await businessSupabaseSource.create(business);
      expect(result.status, Status.failure);
      expect(result.failure, true);
    });
    test('create business test : socket error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(SocketException( 'unknown error'));
      final result = await businessSupabaseSource.create(business);
      expect(result.status, Status.socketfailure);
      expect(result.failure, true);
    });
    test('get business test : unknown error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(PostgrestException(message:  'unkown error'));
      final result = await businessSupabaseSource.getbusiness();
      expect(result.status, Status.failure);
      expect(result.failure, true);
    });
    test('get business test : socket error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(SocketException( 'unknown error'));
      final result = await businessSupabaseSource.getbusiness();
      expect(result.status, Status.socketfailure);
      expect(result.failure, true);
    });
    test('update business name : unknown error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(Exception( 'unkown error'));
      final result = await businessSupabaseSource.updatebusinessName('454','newname');
      expect(result.status, Status.failure);
      expect(result.failure, true);
    });
    test('update business test : socket error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(SocketException( 'unkown error'));
      final result = await businessSupabaseSource.updatebusinessName('515','newname');
      expect(result.status, Status.socketfailure);
      expect(result.failure, true);
    });
    test('delete business : unknown error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(Exception( 'unkown error'));
      final result = await businessSupabaseSource.deletebusiness('id');
      expect(result.status, Status.failure);
      expect(result.failure, true);
    });
    test('update business name : unknown error', () async {
      when(
        () => supabaseClient.from('business'),
      ).thenThrow(SocketException( 'unkown error'));
      final result = await businessSupabaseSource.deletebusiness('id');
      expect(result.status, Status.socketfailure);
      expect(result.failure, true);
    });
  });
}

class MockSupabaseClient extends Mock implements SupabaseClient {}

class MockSupabaseQueryBuilder extends Mock implements SupabaseQueryBuilder {}

class FakePostgrestListBuilder extends Fake
    implements PostgrestFilterBuilder<PostgrestList> {
  FakePostgrestListBuilder(this._rows, {this.onOrder});

  final PostgrestList _rows;
  final PostgrestTransformBuilder<PostgrestList> Function()? onOrder;

  @override
  PostgrestTransformBuilder<PostgrestList> order(
    String column, {
    bool ascending = false,
    bool nullsFirst = false,
    String? referencedTable,
  }) {
    return onOrder?.call() ?? FakePostgrestTransformBuilder(_rows);
  }

  @override
  PostgrestFilterBuilder<PostgrestList> eq(String column, Object value) => this;

  @override
  Future<R> then<R>(
    FutureOr<R> Function(PostgrestList value) onValue, {
    Function? onError,
  }) async {
    return onValue(_rows);
  }
}

class FakePostgrestTransformBuilder extends Fake
    implements PostgrestTransformBuilder<PostgrestList> {
  FakePostgrestTransformBuilder(this._rows);

  final PostgrestList _rows;

  @override
  Future<R> then<R>(
    FutureOr<R> Function(PostgrestList value) onValue, {
    Function? onError,
  }) async {
    return onValue(_rows);
  }
}
