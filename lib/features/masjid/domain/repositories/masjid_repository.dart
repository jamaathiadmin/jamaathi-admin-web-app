import '../entities/masjid_detail.dart';

abstract class MasjidRepository {
  Future<List<MasjidDetail>> getMasjids();
  Future<MasjidDetail?> getMasjidById(String id);
  Future<void> addCommitteeMember(String masjidId, String name, String role, String mobile);
  Future<void> deleteCommitteeMember(String masjidId, int sNo);
}
