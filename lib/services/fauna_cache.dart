import '../models/fauna.dart';

/// Tempat menyimpan data API terakhir. Dibuat abstrak supaya test bisa memakai versi palsu.
abstract class FaunaCache {
  Future<void> simpanCache(List<Fauna> data);

  Future<List<Fauna>> ambilCache();
}
