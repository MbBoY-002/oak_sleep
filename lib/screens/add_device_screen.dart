import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class AddDeviceScreen extends StatefulWidget {
  const AddDeviceScreen({super.key});
  @override
  State<AddDeviceScreen> createState()=>_AddDeviceScreenState();
}
class _AddDeviceScreenState extends State<AddDeviceScreen>{
  String selected='',method='';
  bool scanning=false;
  Future<void> search() async {
    setState((){scanning=true;});
    await Future<void>.delayed(const Duration(milliseconds:1800));
    if(mounted)setState((){scanning=false;});
  }
  Widget connection(String name,IconData icon,Color color)=>Expanded(child:InkWell(onTap:()=>setState((){method=name;}),child:OakCard(child:Column(children:[iconBox(icon,color,fill:bg),gap,heading(name,size:13,color:method==name?blue:ink)]))));
  @override
  Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:heading('Add Device',size:16)),body:page([
    OakCard(child:Column(children:[InkWell(onTap:()=>demoMessage(context,'Camera scanning is not connected yet.'),child:Container(width:120,height:120,decoration:BoxDecoration(color:bg,border:Border.all(color:navy,width:2),borderRadius:BorderRadius.circular(16)),child:const Icon(Icons.qr_code_scanner,color:navy,size:72))),gap,heading('Scan QR Code',size:14),note('Point camera at your device QR code')])),gap,
    Row(children:[connection('Bluetooth',Icons.bluetooth,navy),space,connection('Wi-Fi',Icons.wifi,sky)]),gap,label('Nearby Devices'),
    for(final name in ['Oak Sleep Pad — Guest Room','Oak Temp Sensor v2']) ...[InkWell(onTap:()=>setState((){selected=selected==name?'':name;}),child:OakCard(child:Row(children:[iconBox(Icons.phone_android,navy),space,Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[heading(name,size:13),note(selected==name?'● Connected':'Tap to connect',color:selected==name?green:subtle)])),if(selected==name)const Icon(Icons.check,color:green)]))),gap],
    OakButton(scanning?'Searching...':'Search for Nearby Devices',onTap:scanning?null:search),gap,OakButton('Cancel',outline:true,onTap:()=>Navigator.pop(context)),
  ]));
}
