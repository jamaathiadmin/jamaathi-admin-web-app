import '../../domain/entities/dispatch_item.dart';
import '../../domain/repositories/dispatch_repository.dart';

class DispatchRepositoryImpl implements DispatchRepository {
  final List<DispatchItem> _dispatches = [
    const DispatchItem(
      orderNo: '123-342124',
      date: '20-10-2026',
      distributorId: 'DST013',
      distributorName: 'Tech Innovations',
      contactPerson: 'Mohammed Ali',
      location: 'Coimbatore',
      totalDevices: 55,
      dispatched: 30,
      pending: 25,
      status: 'Partially Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342123',
      date: '15-10-2026',
      distributorId: 'DST012',
      distributorName: 'ABC Digital Solutions',
      contactPerson: 'Ahmed Rahman',
      location: 'Chennai',
      totalDevices: 60,
      dispatched: 60,
      pending: 0,
      status: 'Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342122',
      date: '10-10-2026',
      distributorId: 'DST013',
      distributorName: 'Tech Innovations',
      contactPerson: 'Mohammed Ali',
      location: 'Coimbatore',
      totalDevices: 35,
      dispatched: 10,
      pending: 25,
      status: 'Partially Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342121',
      date: '05-10-2026',
      distributorId: 'DST012',
      distributorName: 'ABC Digital Solutions',
      contactPerson: 'Ahmed Rahman',
      location: 'Chennai',
      totalDevices: 60,
      dispatched: 60,
      pending: 0,
      status: 'Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342120',
      date: '01-10-2026',
      distributorId: 'DST011',
      distributorName: 'Next Gen Technologies',
      contactPerson: 'Ahmed Rahman',
      location: 'Bangalore',
      totalDevices: 45,
      dispatched: 35,
      pending: 10,
      status: 'Partially Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342119',
      date: '25-09-2026',
      distributorId: 'DST010',
      distributorName: 'Innomatech',
      contactPerson: 'Mohammed Ali',
      location: 'Hyderabad',
      totalDevices: 75,
      dispatched: 75,
      pending: 0,
      status: 'Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342118',
      date: '20-09-2026',
      distributorId: 'DST009',
      distributorName: 'Digital Dynamics',
      contactPerson: 'Mohammed Ali',
      location: 'Mumbai',
      totalDevices: 80,
      dispatched: 80,
      pending: 0,
      status: 'Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342117',
      date: '15-09-2026',
      distributorId: 'DST008',
      distributorName: 'Tech Solutions',
      contactPerson: 'Ahmed Rahman',
      location: 'Pune',
      totalDevices: 50,
      dispatched: 50,
      pending: 0,
      status: 'Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342116',
      date: '10-09-2026',
      distributorId: 'DST007',
      distributorName: 'Cloud Services',
      contactPerson: 'Mohammed Ali',
      location: 'Kochi',
      totalDevices: 90,
      dispatched: 90,
      pending: 0,
      status: 'Dispatched',
    ),
    const DispatchItem(
      orderNo: '123-342115',
      date: '05-09-2026',
      distributorId: 'DST006',
      distributorName: 'AI Innovations',
      contactPerson: 'Ahmed Rahman',
      location: 'Gurgaon',
      totalDevices: 65,
      dispatched: 65,
      pending: 0,
      status: 'Dispatched',
    ),
  ];

  @override
  Future<List<DispatchItem>> getDispatches() async {
    return List.from(_dispatches);
  }

  @override
  Future<void> saveDispatch(DispatchItem dispatch) async {
    _dispatches.insert(0, dispatch);
  }
}
