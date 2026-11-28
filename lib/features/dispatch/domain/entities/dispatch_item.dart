class DispatchItem {
  final String orderNo;
  final String date;
  final String distributorId;
  final String distributorName;
  final String contactPerson;
  final String location;
  final int totalDevices;
  final int dispatched;
  final int pending;
  final String status;

  const DispatchItem({
    required this.orderNo,
    required this.date,
    required this.distributorId,
    required this.distributorName,
    required this.contactPerson,
    required this.location,
    required this.totalDevices,
    required this.dispatched,
    required this.pending,
    required this.status,
  });
}
