import '../entities/dispatch_item.dart';

abstract class DispatchRepository {
  Future<List<DispatchItem>> getDispatches();
  Future<void> saveDispatch(DispatchItem dispatch);
}
