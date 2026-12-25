import 'dart:convert';

import 'package:hissa/src/features/business/domain/entities/business_entity.dart';

class BusinessDto {
  final String id;
  final String currentUserId;
  final String businessName;
  final List<String> partnersProfile;
  final String totalEarned;
  final String totalInvested;
  const BusinessDto({
    required this.id,
    required this.currentUserId,
    required this.businessName,
    required this.partnersProfile,
    required this.totalEarned,
    required this.totalInvested,
  });

  factory BusinessDto.fromjson(Map<String, dynamic> data) {
    return BusinessDto(
      id: data['id'],
      currentUserId: data['currentUserId'],
      businessName: data['businessName'],
      partnersProfile: jsonDecode(data['partnersProfile']),
      totalEarned: data['totalEarned'],
      totalInvested: data['totalInvested'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'currentUserId': currentUserId,
      "businessName": businessName,
      "partnersProfile": jsonEncode(partnersProfile),
      'totalEarned': totalEarned,
      'totalInvested': totalInvested,
    };
  }

  BusinessDto fromentity(BusinessEntity entity) {
    return BusinessDto(
      id: entity.id,
      currentUserId: entity.currentUserId,
      businessName: entity.businessName,
      partnersProfile: entity.partnersProfile,
      totalEarned: entity.totalEarned,
      totalInvested: entity.totalInvested,
    );
  }

  BusinessEntity toentity() {
    return BusinessEntity(
      id: id,
      currentUserId: currentUserId,
      businessName: businessName,
      partnersProfile: partnersProfile,
      totalEarned: totalEarned,
      totalInvested: totalInvested,
    );
  }
}
