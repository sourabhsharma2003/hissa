class PartnerRequest {
  final String partnerid;
  final String businessId;
  final Status status;
  const PartnerRequest({required this.partnerid,required this.businessId,required this.status});
}
enum Status{accepted,rejected,revert}