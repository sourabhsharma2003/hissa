import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/partners/domain/partners_entity.dart';

abstract class PartnersRepo {
  Future<Result<List<Partners>>> searchPartners(String query);
  Future<Result<List<Partners>>> loadPartners(String businessid);
  }
