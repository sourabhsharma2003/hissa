import 'dart:convert';

import 'package:hissa/src/features/business/domain/entities/business_entity.dart';

class BusinessDto {
  final String id;
  final String currentUserId;
  final String businessName;
  final List<String> partnersProfiles;
  final String totalEarned;
  final String totalInvested;
  final DateTime createdAt;
  const BusinessDto({
    required this.id,
    required this.currentUserId,
    required this.businessName,
    required this.partnersProfiles,
    required this.totalEarned,
    required this.totalInvested,
    required this.createdAt
  });

  factory BusinessDto.fromjson(Map<String, dynamic> data) {
    return BusinessDto(
      id: data['id'],
      currentUserId: data['currentUserId'],
      businessName: data['businessName'],
      partnersProfiles: List<String>.from( jsonDecode(data['partnersProfiles'])),
      totalEarned: data['totalEarned'],
      totalInvested: data['totalInvested'],
      createdAt: DateTime.parse( data['createdAt']).toUtc()
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'currentUserId': currentUserId,
      "businessName": businessName,
      "partnersProfiles": jsonEncode(partnersProfiles),
      'totalEarned': totalEarned,
      'totalInvested': totalInvested,
      'createdAt':createdAt.toIso8601String()
    };
  }

  BusinessDto fromentity(BusinessEntity entity) {
    return BusinessDto(
      id: entity.id,
      currentUserId: entity.currentUserId,
      businessName: entity.businessName,
      partnersProfiles: entity.partnersProfiles,
      totalEarned: entity.totalEarned,
      totalInvested: entity.totalInvested,
      createdAt: entity.createdAt
    );
  }

  BusinessEntity toentity() {
    return BusinessEntity(
      id: id,
      currentUserId: currentUserId,
      businessName: businessName,
      partnersProfiles: partnersProfiles,
      totalEarned: totalEarned,
      totalInvested: totalInvested,
      createdAt: createdAt
    );
  }
}
