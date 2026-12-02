import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState()=>_SettingsScreenState();
}
class _SettingsScreenState extends State<SettingsScreen>{
  bool notifications=true;
  String unit='F';
  Widget setting(IconData icon,String title,String subtitle,{bool toggle=false})=>Padding(padding:const EdgeInsets.symmetric(vertical:7),child:Row(children:[iconBox(icon,navy,fill:bg,size:36),space,Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[heading(title,size:13),note(subtitle,size:11)])),if(toggle)Switch(value:notifications,onChanged:(v)=>setState((){notifications=v;}))else IconButton(onPressed:()=>demoMessage(context,'$title is not connected yet.'),icon:const Icon(Icons.chevron_right,color:subtle,size:18))]));
  Widget metric(String value,String title)=>Expanded(child:Column(children:[heading(value,size:18,color:navy),note(title,size:10.5)]));
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[Container(color:Colors.white,padding:const EdgeInsets.all(16),child:heading('Profile & Settings')),Expanded(child:page([
    OakCard(child:Column(children:[Row(children:[const CircleAvatar(radius:28,backgroundColor:navy,child:Icon(Icons.person_outline,color:Colors.white,size:26)),const SizedBox(width:14),Column(crossAxisAlignment:CrossAxisAlignment.start,children:[heading('Sam Wilson',size:18),note('sam@example.com')])]),const Divider(height:26),Row(children:[metric('47','Nights'),metric('89','Sleep Score'),metric('71°','Pref Temp')])])),gap,
    OakCard(child:Row(children:[Expanded(child:heading('Temperature Unit',size:13.5)),chip('°F',unit=='F',()=>setState((){unit='F';})),space,chip('°C',unit=='C',()=>setState((){unit='C';}))])),gap,
    OakCard(padding:const EdgeInsets.symmetric(horizontal:16),child:Column(children:[setting(Icons.person_outline,'Personal Information','Name, email, account'),const Divider(height:1),setting(Icons.phone_android,'Bedroom Settings','Room configuration'),const Divider(height:1),setting(Icons.notifications_none,'Notifications',notifications?'Enabled':'Disabled',toggle:true),const Divider(height:1),setting(Icons.shield_outlined,'Privacy','Data & permissions'),const Divider(height:1),setting(Icons.help_outline,'Help & Support','FAQs, contact us'),const Divider(height:1),setting(Icons.settings_outlined,'Account Settings','Password, security')])),gap,
    OutlinedButton.icon(style:OutlinedButton.styleFrom(backgroundColor:paleRed,foregroundColor:red,minimumSize:const Size(double.infinity,49),side:const BorderSide(color:Color(0xFFFECACA))),onPressed:()=>Navigator.pushNamedAndRemoveUntil(context,'/login',(_)=>false),icon:const Icon(Icons.logout),label:const Text('Log Out')),
  ]))]);
}
