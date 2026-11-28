import '../entities/distributor.dart';

abstract class DistributorRepository {
  Future<List<Distributor>> getDistributors();
  Future<Distributor?> getDistributorById(String id);
  Future<void> saveDistributor(Distributor distributor);
}
