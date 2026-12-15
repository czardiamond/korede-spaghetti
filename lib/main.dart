import 'package:flutter/material.dart';
void main()=>runApp(const KoredeApp());
const bg=Color(0xFF120B08); const cream=Color(0xFFFFF3E2); const orange=Color(0xFFFF6B1A); const gold=Color(0xFFFFB03A);
class KoredeApp extends StatelessWidget{const KoredeApp({super.key});
@override Widget build(BuildContext c)=>MaterialApp(title:'Korede Spaghetti Lagos',debugShowCheckedModeBanner:false,
theme:ThemeData.dark(useMaterial3:true).copyWith(scaffoldBackgroundColor:bg,colorScheme:const ColorScheme.dark(primary:orange,surface:bg)),home:const Home());}
class Dish{final String name,desc,cat,img,price;const Dish(this.name,this.desc,this.cat,this.img,this.price);}
const dishes=[
Dish('Spaghetti with Sausage & Turkey','The original stir-fry spaghetti plate.','Original Stir Fry','assets/food/hero.jpg','₦5,175 on Glovo'),
Dish('Suya Rice + Turkey','Suya-garnished rice with turkey.','Suya Rice','assets/food/suya.jpg','₦3,450 on Glovo'),
Dish('Party Jollof Rice & Turkey','Smoky party jollof with turkey.','Jollof','assets/food/jollof.jpg','₦5,365 on Glovo'),
Dish('Gucci Yam with Chicken Sauce & Turkey','Fried yam, chicken sauce and turkey.','Gucci Yam','assets/food/yam.jpg','Check app for price'),
Dish('Spaghetti with Plantain & Turkey','Stir-fry spaghetti, plantain and turkey.','Original Stir Fry','assets/food/hero.jpg','Check app for price'),
Dish('Suya Rice + Plantain & Turkey','Suya rice with plantain and turkey.','Suya Rice','assets/food/suya.jpg','Check app for price'),
Dish('Nimota Special Fried Rice & Turkey','Special fried rice with turkey.','Nimota','assets/food/jollof.jpg','Check app for price'),
Dish('Half-Caste: Spaghetti + Nimota, Sausage & Turkey','Stir-fry spaghetti with Nimota, sausage and turkey.','Half-Caste Combos','assets/food/hero.jpg','Check app for price'),
Dish('Gucci Yam with Kpomo / Fish & Turkey','Gucci yam with kpomo or fish, plus turkey.','Gucci Yam','assets/food/yam.jpg','Check app for price'),
];
class Home extends StatefulWidget{const Home({super.key});@override State<Home> createState()=>_HomeState();}
class _HomeState extends State<Home>{String cat='All';
final cats=['All','Original Stir Fry','Suya Rice','Nimota','Gucci Yam','Half-Caste Combos','Jollof'];
final menuKey=GlobalKey(); final visitKey=GlobalKey();
void go(GlobalKey k)=>Scrollable.ensureVisible(k.currentContext!,duration:const Duration(milliseconds:600),curve:Curves.easeInOut);
@override Widget build(BuildContext context){final w=MediaQuery.of(context).size.width;final cols=w>1000?3:(w>620?2:1);
final shown=dishes.where((d)=>cat=='All'||d.cat==cat).toList();
return Scaffold(body:CustomScrollView(slivers:[
SliverAppBar(pinned:true,backgroundColor:bg.withValues(alpha:.92),elevation:0,
title:Row(children:[ClipOval(child:Image.asset('assets/logo.png',width:40,height:40,fit:BoxFit.cover)),const SizedBox(width:10),const Text('KOREDE SPAGHETTI',style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:1.5,color:cream))]),
actions:[TextButton(onPressed:()=>go(menuKey),child:const Text('Menu',style:TextStyle(color:cream))),
TextButton(onPressed:()=>go(visitKey),child:const Text('Visit',style:TextStyle(color:cream))),
Padding(padding:const EdgeInsets.all(8),child:FilledButton(style:FilledButton.styleFrom(backgroundColor:orange,foregroundColor:Colors.white),onPressed:()=>go(visitKey),child:const Text('Order')))]),
SliverToBoxAdapter(child:Stack(children:[
SizedBox(height:w>800?640:520,width:double.infinity,child:Image.asset('assets/food/hero.jpg',fit:BoxFit.cover)),
Positioned.fill(child:DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.centerLeft,end:Alignment.centerRight,colors:[bg.withValues(alpha:.92),bg.withValues(alpha:.25),Colors.transparent])))),
Positioned(left:28,bottom:44,right:28,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
ClipOval(child:Image.asset('assets/logo.png',width:96,height:96,fit:BoxFit.cover)),const SizedBox(height:16),
Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),decoration:BoxDecoration(color:orange,borderRadius:BorderRadius.circular(99)),
child:const Text('LAGOS • SABO YABA • SURULERE • UNILAG',style:TextStyle(fontWeight:FontWeight.w800,fontSize:12,color:Colors.white))),
const SizedBox(height:16),
Text('The spaghetti\nLagos queues for.',style:TextStyle(fontSize:w>800?72:46,height:1.02,fontWeight:FontWeight.w900,color:cream)),
const SizedBox(height:14),
const Text('Original stir-fry spaghetti, suya rice, Nimota and Gucci yam — hot, loaded, unmistakably Korede.',style:TextStyle(fontSize:18,color:Color(0xFFE8D8C4))),
const SizedBox(height:22),
Wrap(spacing:12,children:[
FilledButton(style:FilledButton.styleFrom(backgroundColor:orange,padding:const EdgeInsets.symmetric(horizontal:28,vertical:18)),onPressed:()=>go(menuKey),child:const Text('See the menu',style:TextStyle(fontSize:17,fontWeight:FontWeight.w800))),
OutlinedButton(style:OutlinedButton.styleFrom(foregroundColor:cream,side:const BorderSide(color:cream),padding:const EdgeInsets.symmetric(horizontal:28,vertical:18)),onPressed:()=>go(visitKey),child:const Text('Find us',style:TextStyle(fontSize:17)))]),
]))])),
SliverToBoxAdapter(child:_Reveal(child:Padding(key:menuKey,padding:const EdgeInsets.fromLTRB(28,56,28,8),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
const Text('THE MENU',style:TextStyle(color:gold,fontWeight:FontWeight.w900,letterSpacing:3)),const SizedBox(height:8),
const Text('Built around the original.',style:TextStyle(fontSize:40,fontWeight:FontWeight.w900,color:cream)),const SizedBox(height:8),
const Text('Menu items from Korede Spaghetti on Glovo (checked 15 Dec 2026). Prices shown only where Glovo listed them; others say check the app — in-store prices may differ.',style:TextStyle(color:Color(0xFFCBB79E),fontSize:15)),
const SizedBox(height:20),
Wrap(spacing:10,runSpacing:10,children:cats.map((c)=>ChoiceChip(label:Text(c),selected:cat==c,onSelected:(_)=>setState(()=>cat=c),selectedColor:orange,
labelStyle:TextStyle(color:cat==c?Colors.white:cream,fontWeight:FontWeight.w700),backgroundColor:const Color(0xFF241610),side:BorderSide.none,
padding:const EdgeInsets.symmetric(horizontal:14,vertical:10))).toList()),
])))),
SliverPadding(padding:const EdgeInsets.all(28),sliver:SliverGrid.builder(
gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:cols,crossAxisSpacing:20,mainAxisSpacing:20,childAspectRatio:.92),
itemCount:shown.length,itemBuilder:(_,i){final d=shown[i];return _Reveal(delay:Duration(milliseconds:80*i),child:ClipRRect(borderRadius:BorderRadius.circular(24),
child:ColoredBox(color:const Color(0xFF1E120C),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Expanded(child:Image.asset(d.img,fit:BoxFit.cover,width:double.infinity)),
Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Text(d.cat.toUpperCase(),style:const TextStyle(color:gold,fontSize:11,fontWeight:FontWeight.w900,letterSpacing:2)),const SizedBox(height:6),
Text(d.name,style:const TextStyle(fontSize:20,fontWeight:FontWeight.w800,color:cream)),const SizedBox(height:6),
Text(d.desc,style:const TextStyle(color:Color(0xFFCBB79E))),const SizedBox(height:12),
Text(d.price,style:const TextStyle(color:orange,fontWeight:FontWeight.w900,fontSize:16))]))]))));})),
SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.symmetric(horizontal:28,vertical:24),
child:ClipRRect(borderRadius:BorderRadius.circular(28),child:Stack(children:[
SizedBox(height:380,width:double.infinity,child:Image.asset('assets/food/suya.jpg',fit:BoxFit.cover)),
Positioned.fill(child:DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.bottomCenter,end:Alignment.topCenter,colors:[bg.withValues(alpha:.95),Colors.transparent])))),
const Positioned(left:28,bottom:28,right:28,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Text('From UNILAG packs to a Lagos institution.',style:TextStyle(fontSize:34,fontWeight:FontWeight.w900,color:cream)),SizedBox(height:8),
Text('Korede Spaghetti grew from serving the UNILAG community into one of Chowdeck’s biggest vendors, with walk-in spots across the mainland.',style:TextStyle(color:Color(0xFFE8D8C4),fontSize:16))]))])))),
SliverToBoxAdapter(child:_Reveal(child:Padding(key:visitKey,padding:const EdgeInsets.fromLTRB(28,40,28,28),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
const Text('VISIT / ORDER',style:TextStyle(color:gold,fontWeight:FontWeight.w900,letterSpacing:3)),const SizedBox(height:8),
const Text('Come hungry.',style:TextStyle(fontSize:40,fontWeight:FontWeight.w900,color:cream)),const SizedBox(height:20),
Wrap(spacing:16,runSpacing:16,children:const[
_Place('Sabo, Yaba','11 Commercial Avenue, Sabo, Yaba, Lagos'),
_Place('Surulere','172D Akinrele, Surulere, Lagos'),
_Place('UNILAG','University of Lagos community'),
_Place('Delivery','Order on Chowdeck or Glovo — search “Korede Spaghetti”')]),
const SizedBox(height:28),
const Text('Concept website. Menu source: Glovo listing checked 15 Dec 2026. Food photos are cinematic illustrations, not photos of Korede’s actual plates. Confirm prices, hours and availability in-store or in the delivery apps.',style:TextStyle(color:Color(0xFF9A8468),fontSize:13)),
const SizedBox(height:40)])))),
]));}}
class _Place extends StatelessWidget{final String t,s;const _Place(this.t,this.s);
@override Widget build(BuildContext c)=>Container(width:280,padding:const EdgeInsets.all(22),
decoration:BoxDecoration(color:const Color(0xFF1E120C),borderRadius:BorderRadius.circular(20)),
child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Icon(Icons.place,color:orange,size:28),const SizedBox(height:12),
Text(t,style:const TextStyle(fontSize:20,fontWeight:FontWeight.w800,color:cream)),const SizedBox(height:6),
Text(s,style:const TextStyle(color:Color(0xFFCBB79E)))]));}

class _Reveal extends StatefulWidget{final Widget child;final Duration delay;const _Reveal({required this.child,this.delay=Duration.zero});@override State<_Reveal> createState()=>_RevealState();}
class _RevealState extends State<_Reveal> with SingleTickerProviderStateMixin{late final AnimationController _c=AnimationController(vsync:this,duration:const Duration(milliseconds:700));bool _shown=false;
@override void dispose(){_c.dispose();super.dispose();}
void _check(){if(_shown||!mounted)return;final box=context.findRenderObject() as RenderBox?;if(box==null||!box.hasSize)return;final pos=box.localToGlobal(Offset.zero).dy;final h=MediaQuery.of(context).size.height;if(pos<h*0.92){_shown=true;Future.delayed(widget.delay,(){if(mounted)_c.forward();});}}
@override Widget build(BuildContext context){WidgetsBinding.instance.addPostFrameCallback((_)=>_check());return NotificationListener<ScrollNotification>(onNotification:(_){_check();return false;},child:AnimatedBuilder(animation:_c,builder:(_,child){final t=Curves.easeOutCubic.transform(_c.value);return Opacity(opacity:t,child:Transform.translate(offset:Offset(0,36*(1-t)),child:child));},child:widget.child));}}
