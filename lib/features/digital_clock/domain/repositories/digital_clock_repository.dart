import '../entities/digital_clock_device.dart';

abstract class DigitalClockRepository {
  Future<List<DigitalClockDevice>> getProductionClocks();
  Future<List<DigitalClockDevice>> getHomeProductionClocks();
  Future<List<DigitalClockDevice>> getAssignedClocks();
  Future<List<DigitalClockDevice>> getHomeAssignedClocks();
  Future<DigitalClockDevice?> getClockById(String id);
  Future<void> saveClock(DigitalClockDevice device);
}
