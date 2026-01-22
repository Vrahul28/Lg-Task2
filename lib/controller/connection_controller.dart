import 'package:dartssh2/dartssh2.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lg_task2/model/kml/ThreeD_model_kml.dart';
import 'package:lg_task2/model/kml/showLogoKml.dart';
import '../model/kml/clear_logo_kml.dart';
import 'load_data_locally.dart';

class ConnectionController extends GetxController{
  final data= LoadDataLocally();

  final name = TextEditingController().obs;
  final ipAddress = TextEditingController().obs;
  final portNo = TextEditingController().obs;
  final password = TextEditingController().obs;
  final rigs = TextEditingController().obs;

  RxBool isConnected= false.obs;
  SSHClient? client;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadConnectionData();
  }

  void loadConnectionData() async{
    final model= await data.loadConnectionDetails();

    name.value.text= model.username;
    ipAddress.value.text= model.ip;
    portNo.value.text= model.port.toString();
    password.value.text= model.password;
    rigs.value.text= model.screens.toString();

  }

  // Connect To Virtual Machines
  Future<bool> connectToVirtualMachines(
      String host,
      int port,
      String username,
      String password,
      ) async {
    try{
      final socket= await SSHSocket.connect(host, port);

      client= SSHClient(
          socket,
          username: username,
          onPasswordRequest: () => password,
          keepAliveInterval: Duration(seconds: 10)
      );

      final who = await client!.execute('hostname');
      final output = await who.stdout.map((e) => String.fromCharCodes(e)).join();
      debugPrint('✅ Connected to: $output');
      await sendLogo();

      //Save Data Locally
      await data.saveConnectionDetails(
          name.value.text,
          ipAddress.value.text,
          portNo.value.text,
          password,
          rigs.value.text
      );

      isConnected.value = true;
      return true;
    }catch(e){
      isConnected.value= false;
      debugPrint(e.toString());
      return false;
    }
  }

  //Execute To search India on Google Earth
  Future<SSHSession?> execute() async{
    try{
      if(client == null){
        debugPrint("Client is not initialized");
        return null;
      }

      // final result= await client!.execute(cmd);
      final result= await client!.execute('echo "search=India" > /tmp/query.txt');
      debugPrint('✅ Command Executed');
      return result;

    }catch(e){
      debugPrint(e.toString());
      return null;
    }
  }

  //Send Logo TO Machine
  Future<bool> sendLogo() async {

    final leftScreen = calculateLeftScreen(int.parse(rigs.value.text));

    final kml= ShowLogoKml.showLogoOnLg();
    await client!.execute("echo '$kml' > /var/www/html/kml/slave_$leftScreen.kml");
    await forceRefresh(leftScreen);

    debugPrint("✅ Logo sent to LEFT screen (slave_$leftScreen)");
    return true;
  }


  //Refresh Screen after sending logo
  Future<void> forceRefresh(int screenNumber) async {

    debugPrint(password.value.text);
    try {

      final search = '<href>##LG_PHPIFACE##kml\\/slave_$screenNumber.kml<\\/href>';

      final replace = '<href>##LG_PHPIFACE##kml\\/slave_$screenNumber.kml<\\/href><refreshMode>onInterval<\\/refreshMode><refreshInterval>1<\\/refreshInterval>';

      final addCommand = 'echo ${password.value.text} | sudo -S sed -i "s|$search|$replace|" ~/earth/kml/slave/myplaces.kml';

      await client!.execute("sshpass -p ${password.value.text} ssh -t lg$screenNumber '$addCommand'");

      debugPrint('Refresh interval added to screen $screenNumber');

      await Future.delayed(const Duration(seconds: 1));

      final searchWithRefresh = '<href>##LG_PHPIFACE##kml\\/slave_$screenNumber.kml<\\/href><refreshMode>onInterval<\\/refreshMode><refreshInterval>[0-9]+<\\/refreshInterval>';

      final restore = '<href>##LG_PHPIFACE##kml\\/slave_$screenNumber.kml<\\/href>';

      final removeCommand = 'echo ${password.value.text} | sudo -S sed -i "s|$searchWithRefresh|$restore|" ~/earth/kml/slave/myplaces.kml';

      await client!.execute("sshpass -p ${password.value.text} ssh -t lg$screenNumber '$removeCommand'");

      debugPrint('✅ Refresh interval added to screen $screenNumber');

    } catch (e) {
      debugPrint('Error in _forceRefresh: $e');
    }
  }

  //Fly To Home
  Future<SSHSession?> flyToHome(String cmd) async{
    try{
      if(client == null){
        debugPrint("Client is not initialized");
        return null;
      }
      final result1= await client!.execute(
          'echo "flytoview=$cmd" > /tmp/query.txt'
      );

      debugPrint('✅ Fly To Home Command Executed');
      return result1;

    }catch(e){
      debugPrint(e.toString());
      return null;
    }
  }

  //Clean KML
  Future<SSHSession?> cleanKml() async{
    try{
      if(client == null){
        debugPrint("Client is not initialized");
        return null;
      }

      final clear= 'echo "exittour=true" > /tmp/query.txt && > /var/www/html/kmls.txt';

      final result = await client!.execute(clear);

      debugPrint('✅ Clear KML Command Executed');
      return result;

    }catch(e){
      debugPrint(e.toString());
      return null;
    }
  }


  int calculateLeftScreen(int screenNumber) {
    if (screenNumber == 1) return 1;
    return (screenNumber / 2).floor() + 2;
  }

  //Clear Logos
  Future<bool> clearLogo() async {
    final leftScreen = calculateLeftScreen(int.parse(rigs.value.text));

    final kml= ClearLogoKml.clearLogoKml();

    await client!.execute("echo '$kml' > /var/www/html/kml/slave_$leftScreen.kml");
    await forceRefresh(leftScreen);

    debugPrint("✅ Logo clear from LEFT screen (slave_$leftScreen)");

    return true;
  }


  //Upload file to Liquid Galaxy
  Future<void> uploadModel(SSHClient client) async {
    ByteData data = await rootBundle.load('assets/models/model.dae');
    Uint8List bytes = data.buffer.asUint8List();

    final sftp = await client.sftp();
    final file = await sftp.open(
      '/var/www/html/kml/model.dae',
      mode: SftpFileOpenMode.create |
      SftpFileOpenMode.write |
      SftpFileOpenMode.truncate,
    );

    await file.writeBytes(bytes);
    await file.close();
  }

  //Upload Kml to Master
  Future<void> uploadKml(SSHClient client) async {

    final kml= ThreeDModelKml.show3DModel();

    await client.execute("echo '$kml' > /var/www/html/kml/pyramid.kml");
  }


  Future<void> flyToPyramid() async {
    await client!.execute(
        'echo "flytoview=<LookAt><longitude>31.2357</longitude><latitude>30.0444</latitude><range>800</range><tilt>60</tilt></LookAt>" > /tmp/query.txt'
    );
  }


  //Display 3D Model
  Future<bool> displayModel() async {
    // A. Upload the physical 3D asset first
    await uploadModel(client!);
    await uploadKml(client!);
    // B. Write the KML file to the server
    await client!.execute(
        'echo "http://lg1:81/kml/pyramid.kml" > /var/www/html/kmls.txt'
    );
    await flyToPyramid();

    debugPrint('✅ Display 3D Model Executed');
    return true;
  }
}