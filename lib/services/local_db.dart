abstract class LocalDb {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> clearToken();
}