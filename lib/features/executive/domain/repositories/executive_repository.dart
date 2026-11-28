import '../entities/executive_detail.dart';

abstract class ExecutiveRepository {
  Future<List<ExecutiveDetail>> getExecutives();
  Future<ExecutiveDetail?> getExecutiveById(String id);
  Future<void> saveExecutive(ExecutiveDetail executive);
  Future<void> deleteExecutive(String id);
}
