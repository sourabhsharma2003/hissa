class Request {
  final String partnerid;
  final String businessId;
  final Status status;
  const Request({required this.partnerid,required this.businessId,required this.status});
}
enum Status{accepted,rejected,revert}