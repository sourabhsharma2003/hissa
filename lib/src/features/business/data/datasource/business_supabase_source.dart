import 'dart:io';

import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/business/data/dto/business_dto.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BusinessSupabaseSource {
  final SupabaseClient supabase;
  const BusinessSupabaseSource({required this.supabase});

  Future<Result<void>> create(BusinessDto business) async {
    try {
      await supabase.from('business').insert(business.toJson());
      return Result.success(null);
    } on SocketException {
      return Result.failure(
        "Couldn't reach the server. Check your connection and try again.",
        status: Status.socketfailure,
      );
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  Future<Result<List<BusinessDto>>> getbusiness() async {
    try {
      final result = await supabase
          .from('business')
          .select()
          .order('createdAt', ascending: false);
      final businesses = result
          .map((data) => BusinessDto.fromjson(data))
          .toList();
      return Result.success(businesses);
    } on SocketException {
      return Result.failure(
        "Couldn't reach the server. Check your connection and try again.",
        status: Status.socketfailure,
      );
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  Future<Result<void>> updatebusinessName(String id, String name) async {
    try {
      await supabase
          .from('business')
          .update({'businessName': name})
          .eq('id', id);
      return Result.success(null);
    } on SocketException {
      return Result.failure(
        "Couldn't reach the server. Check your connection and try again.",
        status: Status.socketfailure,
      );
    } catch (e) {
      return Result.failure(e.toString());
    }
  }

  Future<Result<void>> deletebusiness(String id) async {
    try {
      await supabase.from('business').delete().eq('id', id);
      return Result.success(null);
    } on SocketException {
      return Result.failure(
        "Couldn't reach the server. Check your connection and try again.",
        status: Status.socketfailure,
      );
    } catch (e) {
      return Result.failure(e.toString());
    }
  }
}
