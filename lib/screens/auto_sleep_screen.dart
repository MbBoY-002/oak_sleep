import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class AutoSleepScreen extends StatefulWidget {
  final VoidCallback onBack;
  const AutoSleepScreen({super.key,required this.onBack});
  @override
  State<AutoSleepScreen> createState()=>_AutoSleepScreenState();
}
class _AutoSleepScreenState extends State<AutoSleepScreen>{
  int bias=0;
  bool unlocked=false,saved=false;
  String bedtime='10:30 PM',wake='6:30 AM';
  void adjust(int n)=>setState((){bias=(bias+n).clamp(-5,5).toInt();saved=false;});
  Widget timeBox(String title,String value,List<String> options,ValueChanged<String> change)=>Expanded(child:Container(padding:const EdgeInsets.all(10),decoration:BoxDecoration(color:bg,border:Border.all(color:border),borderRadius:BorderRadius.circular(10)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[label(title),DropdownButton<String>(isExpanded:true,value:value,style:const TextStyle(color:navy,fontSize:16,fontWeight:FontWeight.bold),items:options.map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v){if(v!=null)change(v);})])));
  @override
  Widget build(BuildContext context)=>Column(children:[AppBar(primary:false,leading:IconButton(onPressed:widget.onBack,icon:const Icon(Icons.chevron_left)),title:heading('Auto Sleep',size:16)),Expanded(child:page([
    OakCard(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[heading('Sleep Bias',size:14),note('Offset from your scheduled temperature'),gap,Row(mainAxisAlignment:MainAxisAlignment.spaceEvenly,children:[IconButton.filledTonal(onPressed:()=>adjust(-1),icon:const Icon(Icons.remove)),Column(children:[heading(bias>0?'+$bias':'$bias',size:44,color:bias<0?blue:bias>0?red:navy),note('degrees offset')]),IconButton.filledTonal(onPressed:()=>adjust(1),icon:const Icon(Icons.add))]),gap,Row(children:[Expanded(child:OutlinedButton(onPressed:()=>adjust(1),child:const Text('Too Cold',style:TextStyle(color:blue)))),space,Expanded(child:OutlinedButton(onPressed:()=>adjust(-1),child:const Text('Too Warm',style:TextStyle(color:red))))])])),gap,
    GestureDetector(onLongPress:()=>setState((){unlocked=!unlocked;}),child:Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:const Color(0xFFFFFBEB),borderRadius:BorderRadius.circular(12),border:Border.all(color:const Color(0xFFFDE68A))),child:Row(children:[Icon(unlocked?Icons.lock_open:Icons.lock_outline,color:amber,size:18),space,Expanded(child:note(unlocked?'Manual override unlocked (demo)':'Hold to unlock manual override',color:const Color(0xFF92400E)))]))),gap,
    label('Sleep Schedule'),OakCard(child:Column(children:[Row(children:[timeBox('Bedtime',bedtime,['9:30 PM','10:00 PM','10:30 PM','11:00 PM','11:30 PM'],(v)=>setState((){bedtime=v;saved=false;})),space,timeBox('Wake Time',wake,['5:30 AM','6:00 AM','6:30 AM','7:00 AM','7:30 AM'],(v)=>setState((){wake=v;saved=false;}))]),gap,Container(padding:const EdgeInsets.all(10),color:paleBlue,child:Row(children:[Expanded(child:note('Recommended temperature',color:navy)),heading('70°F',size:16,color:navy)]))])),gap,
    OakCard(child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[const Icon(Icons.info_outline,color:sky,size:16),space,Expanded(child:note('Oak Sleep learns from your preferences over 7–14 nights. Use Too Cold / Too Warm to speed up training.',color:const Color(0xFF0369A1)))])),gap,
    OakButton(saved?'Saved!':'Save Settings',onTap:()=>setState((){saved=true;})),
  ]))]);
}
