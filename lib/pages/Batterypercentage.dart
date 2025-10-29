import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';
import '../bloc/SwitchBloc/switch_bloc.dart' show SwitchBloc, SwitchState, SwitchOnAndOffEvent;

class BatteryPercentage extends StatefulWidget {
  const BatteryPercentage({super.key});

  @override
  State<BatteryPercentage> createState() => _BatteryPercentageState();
}

class _BatteryPercentageState extends State<BatteryPercentage> {
  static const methodChannel = MethodChannel('battery_percentage_channel');
  int batteryPercent = 0;

  @override
  void initState() {
    super.initState();
    getBatteryPercentage();
  }

  Future<void> getBatteryPercentage() async {
    try {
      final int? result = await methodChannel.invokeMethod('getBatteryLevel');
      setState(() {
        batteryPercent = result ?? 0;
      });
    } on PlatformException catch (e) {
      print('Error getting battery percentage: ${e.message}');
    }
  }
  Future<void>_enableOrDesableLight(bool enable) async{
    try{
      bool result =await methodChannel.invokeMethod('enableOrDisableLight',{"enable":enable});
      print("result:$result");
    }
    catch(e){
      print("error:$e");
    }
  }
  Future<bool> _CameraPermission()async{
    final status=await Permission.camera.request();
    print(status.toString());
    if(await Permission.camera.request().isGranted){
      return true;
    }
    return false;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery Percentage'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          BlocBuilder<SwitchBloc, SwitchState>(
            builder: (context, state) {
              return SwitchListTile(value: state.isSwitchOn,
                activeColor: Theme.of(context).colorScheme.primary,
                onChanged: (val) async {
                if(await _CameraPermission()){
                  context.read<SwitchBloc>().add(SwitchOnAndOffEvent());
                  print("State : ${state.isSwitchOn}");
                  _enableOrDesableLight(val);
                }
                else{
                  print("Permission is Denied");
                }
                },
                title: Text("Turn On Light"),);
            },
          ),
          Text(
            "Mobile Battery Percentage: $batteryPercent%",
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
