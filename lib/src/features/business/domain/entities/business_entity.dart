class BusinessEntity {
  final String uuid;
  final String businessName;
  final List<String> partnersProfile;
  final String totalEarned;
  final String totalInvested;
  const BusinessEntity({
    required this.uuid,
    required this.businessName,
    required this.partnersProfile,
    required this.totalEarned,
    required this.totalInvested
  });
}
