// class LoginService
class Login {
  String username;
  String password;

  Login(this.username, this.password);

  bool cekLogin(String user, String pass) {
    return username == user && password == pass;
  }
}