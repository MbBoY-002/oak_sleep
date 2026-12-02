import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});
  @override
  State<ReportsScreen> createState()=>_ReportsScreenState();
}
class _ReportsScreenState extends State<ReportsScreen>{
  String period='Weekly';
  Widget chart(List<int> values,bool temperature){
    const days=['M','T','W','T','F','S','S'];
    return OakCard(child:Row(crossAxisAlignment:CrossAxisAlignment.end,children:List.generate(values.length,(i){
      final v=values[i];
      return Expanded(child:Padding(padding:const EdgeInsets.symmetric(horizontal:3),child:Column(children:[Container(height:temperature?(v-68)*8.3+20:v*0.62,width:double.infinity,decoration:BoxDecoration(color:temperature?const Color(0xFFBFDBFE):v>=90?green:v>=80?navy:amber,borderRadius:const BorderRadius.vertical(top:Radius.circular(5)))),const SizedBox(height:4),note(days[i],size:10)])));
    })));
  }
  @override
  Widget build(BuildContext context)=>Column(children:[Container(color:Colors.white,padding:const EdgeInsets.all(14),child:Row(children:[heading('Reports'),const Spacer(),for(final p in ['Daily','Weekly','Monthly']) chip(p,period==p,()=>setState((){period=p;}))])),Expanded(child:page([
    Row(children:[stat('89','Sleep Score',green),space,stat('7.8h','Duration',navy),space,stat('1.9h','Deep Sleep',purple)]),gap,
    label('Sleep Score Trend'),chart([87,92,78,85,94,89,91],false),gap,label('Temperature History'),chart([71,70,72,71,70,71,70],true),gap,
    OakCard(child:Row(children:[iconBox(Icons.water_drop_outlined,purple,fill:const Color(0xFFF5F3FF)),space,Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[heading('Avg Humidity',size:13),note('Optimal range: 40–60%')])),heading('42%',size:22,color:purple)])),
  ]))]);
}
