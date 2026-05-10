import '../models/user.dart';

class AuthRepository {
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2)); // Simulasi API
    if (email == "daywp@mail.com" && password == "daywp123") {
      return User(id: "1", name: "Dayinta Widya P", email: email);
    }
    throw Exception("Invalid credentials");
  }
}