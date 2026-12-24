class BusinessEntity {
  final String id;
  final String currentUserId;
  final String businessName;
  final List<String> partnersProfile;
  final String totalEarned;
  final String totalInvested;
  const BusinessEntity({
    required this.id,
    required this.currentUserId,
    required this.businessName,
    required this.partnersProfile,
    required this.totalEarned,
    required this.totalInvested,
  });
}
