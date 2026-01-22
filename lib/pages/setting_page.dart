import 'package:flutter/material.dart';
import '../controller/connection_controller.dart';
import '../widgets/connection_widget.dart';
import '../widgets/custom_buttons.dart';
import 'package:get/get.dart';
import '../widgets/custom_textfields.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  final connection= Get.find<ConnectionController>();
  final formKey= GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: formKey,
              child: Obx(
                () {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset('assets/images/logo.png'),
                      const SizedBox(height: 50),
                      ConnectionWidget(
                        color: connection.isConnected.value ? Colors.green : Colors.red,
                        connection: connection.isConnected.value ?"Connected" : "Disconnected",
                      ),
                      const SizedBox(height: 30),
                      CustomTextFields(
                        controller: connection.name.value,
                        hint: "Username",
                        obscure: false,
                      ),
                      const SizedBox(height: 16),
                      CustomTextFields(
                        controller: connection.ipAddress.value,
                        hint: "IP Address",
                        obscure: false,
                      ),
                      const SizedBox(height: 16),
                      CustomTextFields(
                        controller: connection.portNo.value,
                        hint: "Port Number",
                        obscure: false,
                      ),
                      const SizedBox(height: 16),
                      CustomTextFields(
                        controller: connection.password.value,
                        hint: "Password",
                        obscure: true,
                      ),
                      const SizedBox(height: 16),
                      CustomTextFields(
                        controller: connection.rigs.value,
                        hint: "No. of Rigs",
                        obscure: false,
                      ),
                      const SizedBox(height: 16),
                      CustomButtons(
                        onPressed: () async{
                          if(formKey.currentState!.validate()){
                            formKey.currentState!.save();
                            await connection.connectToVirtualMachines(
                                connection.ipAddress.value.text,
                                int.parse(connection.portNo.value.text),
                                connection.name.value.text,
                                connection.password.value.text
                            );
                          }
                        },
                        text: "Connect",
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
