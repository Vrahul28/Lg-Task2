import 'package:shared_preferences/shared_preferences.dart';

class LoadDataLocally {

  String username;
  String ip;
  int port;
  String password;
  int screens;

  LoadDataLocally ({
    this.username = 'lg',
    this.ip = '',
    this.port = 22,
    this.password = 'lg',
    this.screens = 3,
  });

  Future<bool> saveConnectionDetails(
      String userName,
      String ipAddress,
      String portNo,
      String password,
      String totalRigs,
      ) async {
    final SharedPreferences sd = await SharedPreferences.getInstance();

    await sd.setString('userName', userName);
    await sd.setString('ip', ipAddress);
    await sd.setInt('portNo', int.parse(portNo));
    await sd.setString('password', password);
    await sd.setInt('totalRigs', int.parse(totalRigs));

    return true;
  }


  Future<LoadDataLocally> loadConnectionDetails() async {
    final SharedPreferences sd = await SharedPreferences.getInstance();

    return LoadDataLocally(
      username: sd.getString('userName') ?? 'lg',
      ip: sd.getString('ip') ?? '',
      port: sd.getInt('portNo') ?? 22,
      password: sd.getString('password') ?? 'lg',
      screens: sd.getInt('totalRigs') ?? 3,
    );
  }

}