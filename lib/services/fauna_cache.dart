import '../models/fauna.dart';

/// BONUS 2 (cache offline): tempat menyimpan data API terakhir. Dibuat abstrak supaya test bisa memakai versi palsu.
abstract class FaunaCache {
  Future<void> simpanCache(List<Fauna> data);

  Future<List<Fauna>> ambilCache();
}
