import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class TemperatureScreen extends StatefulWidget {
  const TemperatureScreen({super.key});
  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}
class _TemperatureScreenState extends State<TemperatureScreen> {
  bool power = true, turbo = false;
  int temp = 72, timer = 8;
  void adjust(int change) { if(power) setState(() { temp = (temp + change).clamp(60,90).toInt(); }); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: heading('Temperature Control',size:16), actions: [Padding(padding: const EdgeInsets.only(right: 16),child: note('● Master',color: green))]), body: page([
    OakCard(child: Column(children: [Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [heading('Unit Power',size:14),note(power ? '● Active' : '○ Off',color: power ? green : subtle)])),Switch(value:power,onChanged:(value)=>setState(() {power=value;}))]),gap,Wrap(spacing:4,runSpacing:4,crossAxisAlignment:WrapCrossAlignment.center,children:[note('Auto-off timer',color:muted),for(final h in [4,6,8,10,12]) chip('${h}h',timer==h,()=>setState((){timer=h;}))])])), gap,
    OakCard(child: Column(children: [label('Target Temperature'),Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,children:[IconButton.filledTonal(onPressed:power?()=>adjust(-1):null,icon:const Icon(Icons.remove,color:blue)),Column(children:[heading('$temp°F',size:64,color:power?navy:subtle),note('Current target')]),IconButton.filledTonal(onPressed:power?()=>adjust(1):null,icon:const Icon(Icons.add,color:red))]),gap,Row(children:[Expanded(child:OutlinedButton(onPressed:power?()=>adjust(-1):null,child:const Text('❄ Cooler',style:TextStyle(color:blue)))),space,Expanded(child:OutlinedButton(onPressed:power?()=>adjust(1):null,child:const Text('🌡 Warmer',style:TextStyle(color:red))))])])),gap,
    label('Status'),Row(children:[stat('71°F','Water Out',navy),space,stat('68°F','Room Temp',navy),space,stat('42%','Humidity',purple)]),gap,
    OakButton(turbo?'Turbo Cool: ON':'Turbo Cool',icon:Icons.bolt,onTap:power?()=>setState((){turbo=!turbo;}):null),
  ]));
}
