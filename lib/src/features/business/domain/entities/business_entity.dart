class BusinessEntity {
  final String id;
  final String currentUserId;
  final String businessName;
  final List<String> partnersProfiles;
  final String totalEarned;
  final String totalInvested;
  final DateTime createdAt;
  const BusinessEntity({
    required this.id,
    required this.currentUserId,
    required this.businessName,
    required this.partnersProfiles,
    required this.totalEarned,
    required this.totalInvested,
    required this.createdAt
  });
}
