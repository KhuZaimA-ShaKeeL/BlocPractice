import 'package:flutter/material.dart';
import 'package:untitled3/pages/Batterypercentage.dart';
import 'package:untitled3/pages/Counter_UI/counterPage.dart';
import 'package:untitled3/pages/NotificationsPage.dart';
import 'package:untitled3/pages/Switch%20UI/Switch_example.dart';
import 'package:untitled3/pages/setting/setting%20page.dart';
class Myhome extends StatefulWidget {
  const Myhome({super.key});

  @override
  State<Myhome> createState() => _MyhomeState();
}

class _MyhomeState extends State<Myhome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("My Bloc practice"),
        centerTitle: true,
      ) ,
      body : Center(

        child: Text("Hello World"),
      ) ,
      drawer:Drawer(
        backgroundColor: Theme.of(context).colorScheme.primary,
      width: MediaQuery.of(context).size.width*0.7,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 10,
          children: [

            ListTile(
              leading: Icon(Icons.discount),
              title: Text("C O U N T E R"),
              onTap: (){
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Counterpage(),));

              },
            ),

            ListTile(
              leading: Icon(Icons.notification_add_outlined),
              title: Text("S W I T C H  E X A M P L E"),
              onTap: (){
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => SwitchExample(),));

              },
            ),

            ListTile(
              leading: Icon(Icons.settings),
              title: Text("S E T T I N G S"),
              onTap: (){
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => Settingpage(),));
              },
            ),

            ListTile(
              leading: Icon(Icons.battery_charging_full),
              title: Text("B A T T E R Y  P E R C E N T A G E"),
              onTap: (){
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => BatteryPercentage(),));
              },
            ),
            ListTile(
              leading: Icon(Icons.notification_add_outlined),
              title: Text("N O T I F I C A T I O N S"),
              onTap: (){
                Navigator.of(context).pop();
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => NotificationsPage(),));

              },
            ),

          ],
        ),
      ),


     // drawerEnableOpenDragGesture: true,
      drawerBarrierDismissible: true,


    );
  }

}
