import 'fake_database.dart';

abstract class SyncRepository {
  Future<Map<String, String>> getUser();
  Stream<String> notifications();
}

class FakeSyncRepository implements SyncRepository {
  FakeSyncRepository(this.db);

  final FakeDatabase db;

  @override
  Future<Map<String, String>> getUser() => db.fetchUserData();

  @override
  Stream<String> notifications() => db.fetchNotifications();
}
