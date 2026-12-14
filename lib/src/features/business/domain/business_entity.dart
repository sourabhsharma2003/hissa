import 'package:hissa/src/features/business/domain/partners_entity.dart';

class BusinessEntity {
  final String uuid;
  final String businessName;
  final List<Partner> partners;
  final String totalEarned;

  const BusinessEntity({
    required this.uuid,
    required this.businessName,
    required this.partners,
    required this.totalEarned,
  });
}
