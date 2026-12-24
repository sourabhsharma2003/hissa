
class Earnings {
  final int? id;
  final String partnerName;
  final String partnerProfile;
  final String businessId;
  final String earningEntry;
  const Earnings({
    this.id,
    required this.businessId,
    required this.partnerName,
    required this.partnerProfile,

    required this.earningEntry,
  });
}
