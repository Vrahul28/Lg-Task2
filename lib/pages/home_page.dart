import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lg_task2/res/routes/routes_name.dart';
import '../controller/connection_controller.dart';
import '../widgets/custom_buttons.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final connection= Get.find<ConnectionController>();
    return PopScope(
        canPop: false,
        child: Scaffold(
          backgroundColor: Colors.grey.shade200,
          body: SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Image.asset('assets/images/logo.png'),
                      const SizedBox(height: 150),
                      CustomButtons(
                        onPressed: () {
                          connection.displayModel();
                        },
                        text: "Display 3d Model",
                      ),
                      const SizedBox(height: 20,),
                      CustomButtons(
                        onPressed: () {
                          connection.flyToHome('<LookAt><longitude>76.560278</longitude><latitude>30.416944</latitude><altitude>0</altitude><heading>0</heading><tilt>60</tilt><range>900000</range><altitudeMode>relativeToGround</altitudeMode></LookAt>');
                        },
                        text: "Fly To Home",
                      ),
                      const SizedBox(height: 20,),
                      CustomButtons(
                        onPressed: () {
                          connection.clearLogo();
                        },
                        text: "Clear Logo",
                      ),
                      const SizedBox(height: 20,),
                      CustomButtons(
                        onPressed: () {
                          connection.cleanKml();
                        },
                        text: "Clear KMLs",
                      ),
                      const SizedBox(height: 20,),
                      CustomButtons(
                        onPressed: () {
                          Get.toNamed(RoutesName.settingPage);
                        },
                        text: "Settings",
                      ),
                    ],
                  ),
                ),
              )
          ),
        )
    );
  }
}
