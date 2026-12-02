import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});
  Widget device(String name,String detail,bool online,IconData icon)=>OakCard(child:Row(children:[iconBox(icon,online?navy:subtle),space,Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[heading(name,size:13.5),note(detail,size:11.5)])),Container(padding:const EdgeInsets.all(7),decoration:BoxDecoration(color:online?const Color(0xFFF0FDF4):bg,borderRadius:BorderRadius.circular(8),border:Border.all(color:online?const Color(0xFFBBF7D0):border)),child:note(online?'● Online':'○ Offline',color:online?const Color(0xFF16A34A):subtle,size:11))]));
  @override
  Widget build(BuildContext context)=>Column(children:[Container(color:Colors.white,padding:const EdgeInsets.all(16),child:Row(children:[heading('Devices'),const Spacer(),chip('2 Online',true,(){})])),Expanded(child:page([
    label('Connected Devices'),device('Oak Sleep Pad','Master Bedroom · FW 3.2.1',true,Icons.phone_android),gap,device('Bedroom Sensor','Master Bedroom · FW 2.1.0',true,Icons.thermostat),gap,device('Temperature Sensor','Guest Room · FW 2.0.8',false,Icons.thermostat),
  ])),Padding(padding:const EdgeInsets.all(16),child:OakButton('Add Device',outline:true,icon:Icons.add,onTap:()=>Navigator.pushNamed(context,'/add-device')))]);
}
