class LoginRepository {

  
  Future<bool> login({
    required String username,
    required String password,
  }) async {
    // simulate API call
    await Future.delayed(const Duration(seconds: 2));

    // dummy validation
    return username == 'admin' && password == '1234';
  }

  // --- sqflite (simplified placeholders) ---
  Future<void> saveCredentials(
    String username,
    String password,
  ) async {
    // TODO: use sqflite insert
  }

  Future<Map<String, String>?> getSavedCredentials() async {
    // TODO: use sqflite query
    return null;
  }

  Future<void> clearCredentials() async {
    // TODO: delete from sqflite
  }
}