import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/partners/domain/entities/partners_entity.dart';
import 'package:hissa/src/features/partners/domain/entities/partner_request_entity.dart';

abstract class PartnersRepo {
  Future<Result<List<Partners>>> searchPartners(String query);
  Future<Result<List<Partners>>> loadPartners(String businessid);
  Future<Result<void>> sendInvitation(PartnerRequest request);
  Future<Result<void>> revertInvitation(PartnerRequest request);
  }
