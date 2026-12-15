import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
const phoneDisplay='+234 817 813 4554';
const phoneUrl='tel:+2348178134554';
const whatsappUrl='https://wa.me/2348178134554?text=Hello%20Korede%20Spaghetti%2C%20I%27d%20like%20to%20order.';
const mapsUrl='https://www.google.com/maps/place/Korede+Spaghetti/@6.5149816,3.3864743,17z/data=!4m7!3m6!1s0x103b8d6ca82688b1:0xa02a1c36041bffe5!8m2!3d6.5149816!4d3.3864743';
const chowdeckUrl='https://chowdeck.com/store/unilag/restaurants/korede-spaghetti';
Future<void> openUrl(String u)=>launchUrl(Uri.parse(u),mode:LaunchMode.externalApplication);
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
return Scaffold(body:CustomScrollView(physics:const BouncingScrollPhysics(parent:AlwaysScrollableScrollPhysics()),cacheExtent:600,slivers:[
SliverAppBar(pinned:true,backgroundColor:bg.withValues(alpha:.92),elevation:0,
title:Row(children:[ClipOval(child:Image.asset('assets/logo.png',width:36,height:36,fit:BoxFit.cover,cacheWidth:96)),const SizedBox(width:8),Flexible(child:Text('KOREDE SPAGHETTI',maxLines:1,overflow:TextOverflow.ellipsis,style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:w>520?1.5:.5,fontSize:w>520?18:15,color:cream)))]),
actions:[if(w>560)TextButton(onPressed:()=>go(menuKey),child:const Text('Menu',style:TextStyle(color:cream))),
if(w>560)TextButton(onPressed:()=>go(visitKey),child:const Text('Visit',style:TextStyle(color:cream))),
Padding(padding:const EdgeInsets.all(8),child:FilledButton(style:FilledButton.styleFrom(backgroundColor:orange,foregroundColor:Colors.white),onPressed:()=>openUrl(whatsappUrl),child:const Text('Order')))]),
SliverToBoxAdapter(child:Stack(children:[
SizedBox(height:w>800?640:600,width:double.infinity,child:RepaintBoundary(child:Image.asset('assets/food/hero.jpg',fit:BoxFit.cover,cacheWidth:1200,filterQuality:FilterQuality.medium))),
Positioned.fill(child:DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.centerLeft,end:Alignment.centerRight,colors:[bg.withValues(alpha:.92),bg.withValues(alpha:.25),Colors.transparent])))),
Positioned(left:w>800?28:20,bottom:36,right:w>800?28:20,child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[
ClipOval(child:Image.asset('assets/logo.png',width:w>800?96:64,height:w>800?96:64,fit:BoxFit.cover,cacheWidth:192)),const SizedBox(height:12),
Container(padding:const EdgeInsets.symmetric(horizontal:12,vertical:6),decoration:BoxDecoration(color:orange,borderRadius:BorderRadius.circular(99)),
child:const Text('LAGOS • UNILAG • SURULERE • GBAGADA',maxLines:2,style:TextStyle(fontWeight:FontWeight.w800,fontSize:11,height:1.3,color:Colors.white))),
const SizedBox(height:16),
Text('The spaghetti\nLagos queues for.',style:TextStyle(fontSize:w>800?72:(w>420?46:38),height:1.05,fontWeight:FontWeight.w900,color:cream)),
const SizedBox(height:14),
const Text('Original stir-fry spaghetti, suya rice, Nimota and Gucci yam — hot, loaded, unmistakably Korede.',style:TextStyle(fontSize:18,color:Color(0xFFE8D8C4))),
const SizedBox(height:22),
Wrap(spacing:12,runSpacing:12,children:[
FilledButton(style:FilledButton.styleFrom(backgroundColor:orange,padding:const EdgeInsets.symmetric(horizontal:28,vertical:18)),onPressed:()=>openUrl(whatsappUrl),child:const Text('Order on WhatsApp',style:TextStyle(fontSize:17,fontWeight:FontWeight.w800))),
OutlinedButton(style:OutlinedButton.styleFrom(foregroundColor:cream,side:const BorderSide(color:cream),padding:const EdgeInsets.symmetric(horizontal:28,vertical:18)),onPressed:()=>go(menuKey),child:const Text('See the menu',style:TextStyle(fontSize:17))),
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
gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:cols,crossAxisSpacing:20,mainAxisSpacing:20,mainAxisExtent:cols==1?430:460),
itemCount:shown.length,itemBuilder:(_,i){final d=shown[i];return RepaintBoundary(child:ClipRRect(borderRadius:BorderRadius.circular(24),
child:ColoredBox(color:const Color(0xFF1E120C),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Expanded(child:Image.asset(d.img,fit:BoxFit.cover,width:double.infinity,cacheWidth:700,filterQuality:FilterQuality.medium)),
Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Text(d.cat.toUpperCase(),style:const TextStyle(color:gold,fontSize:11,fontWeight:FontWeight.w900,letterSpacing:2)),const SizedBox(height:6),
Text(d.name,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:20,height:1.2,fontWeight:FontWeight.w800,color:cream)),const SizedBox(height:6),
Text(d.desc,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(color:Color(0xFFCBB79E),height:1.35)),const SizedBox(height:12),
Text(d.price,style:const TextStyle(color:orange,fontWeight:FontWeight.w900,fontSize:16))]))]))));})),
SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.symmetric(horizontal:28,vertical:24),
child:ClipRRect(borderRadius:BorderRadius.circular(28),child:Stack(children:[
SizedBox(height:380,width:double.infinity,child:RepaintBoundary(child:Image.asset('assets/food/suya.jpg',fit:BoxFit.cover,cacheWidth:1000,filterQuality:FilterQuality.medium))),
Positioned.fill(child:DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.bottomCenter,end:Alignment.topCenter,colors:[bg.withValues(alpha:.95),Colors.transparent])))),
const Positioned(left:28,bottom:28,right:28,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
Text('From UNILAG packs to a Lagos institution.',style:TextStyle(fontSize:34,fontWeight:FontWeight.w900,color:cream)),SizedBox(height:8),
Text('Korede Spaghetti grew from serving the UNILAG community into one of Chowdeck’s biggest vendors, with walk-in spots across the mainland.',style:TextStyle(color:Color(0xFFE8D8C4),fontSize:16))]))])))),
SliverToBoxAdapter(child:_Reveal(child:Padding(key:visitKey,padding:const EdgeInsets.fromLTRB(28,40,28,28),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
const Text('VISIT / ORDER',style:TextStyle(color:gold,fontWeight:FontWeight.w900,letterSpacing:3)),const SizedBox(height:8),
const Text('Come hungry.',style:TextStyle(fontSize:40,fontWeight:FontWeight.w900,color:cream)),const SizedBox(height:20),
Wrap(spacing:16,runSpacing:16,children:[
_Place('UNILAG Branch','4B Ransome Kuti Road, University of Lagos, Akoka, Lagos',Icons.place,mapsUrl,'Get directions'),
_Place('Surulere Branch','172B Akerele Street, Surulere, Lagos',Icons.place,'https://www.google.com/maps/search/?api=1&query=Korede+Spaghetti+172B+Akerele+Street+Surulere+Lagos','Get directions'),
_Place('Gbagada Branch','Saheed Owoyele Street, Ifako, Gbagada, Lagos',Icons.place,'https://www.google.com/maps/search/?api=1&query=Korede+Spaghetti+Saheed+Owoyele+Street+Gbagada+Lagos','Get directions'),
_Place('Call / WhatsApp',phoneDisplay,Icons.phone,phoneUrl,'Call now'),
const _Place('Opening hours','Mon–Sat: 12:00 PM – 10:00 PM\nSunday: 12:00 PM – 9:00 PM',Icons.schedule,null,null),
_Place('Delivery','Order Korede Spaghetti (UNILAG) on Chowdeck',Icons.delivery_dining,chowdeckUrl,'Order on Chowdeck')]),
const SizedBox(height:24),
Wrap(spacing:12,runSpacing:12,children:[
FilledButton.icon(style:FilledButton.styleFrom(backgroundColor:orange,padding:const EdgeInsets.symmetric(horizontal:24,vertical:16)),onPressed:()=>openUrl(whatsappUrl),icon:const Icon(Icons.chat),label:const Text('Order on WhatsApp',style:TextStyle(fontWeight:FontWeight.w800))),
OutlinedButton.icon(style:OutlinedButton.styleFrom(foregroundColor:cream,side:const BorderSide(color:cream),padding:const EdgeInsets.symmetric(horizontal:24,vertical:16)),onPressed:()=>openUrl(mapsUrl),icon:const Icon(Icons.directions),label:const Text('Directions (UNILAG)')),
OutlinedButton.icon(style:OutlinedButton.styleFrom(foregroundColor:cream,side:const BorderSide(color:cream),padding:const EdgeInsets.symmetric(horizontal:24,vertical:16)),onPressed:()=>openUrl(phoneUrl),icon:const Icon(Icons.phone),label:const Text(phoneDisplay))]),
const SizedBox(height:28),
const Text('Concept website. Branch addresses: koredespaghetti.com. Phone and hours: Google Maps listing (UNILAG, Amphi Theatre) checked 15 Dec 2026 — confirm before travelling, hours can change on holidays. Menu source: Glovo listing checked 15 Dec 2026. Food photos are cinematic illustrations, not photos of Korede’s actual plates.',style:TextStyle(color:Color(0xFF9A8468),fontSize:13)),
const SizedBox(height:40)])))),
]));}}
class _Place extends StatelessWidget{final String t,s;final IconData icon;final String? url,action;const _Place(this.t,this.s,this.icon,this.url,this.action);
@override Widget build(BuildContext c)=>Container(width:MediaQuery.of(c).size.width<380?MediaQuery.of(c).size.width-56:280,padding:const EdgeInsets.all(22),
decoration:BoxDecoration(color:const Color(0xFF1E120C),borderRadius:BorderRadius.circular(20)),
child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:orange,size:28),const SizedBox(height:12),
Text(t,style:const TextStyle(fontSize:20,fontWeight:FontWeight.w800,color:cream)),const SizedBox(height:6),
Text(s,style:const TextStyle(color:Color(0xFFCBB79E),height:1.45)),
if(url!=null&&action!=null)...[const SizedBox(height:14),TextButton(onPressed:()=>openUrl(url!),style:TextButton.styleFrom(foregroundColor:gold,padding:EdgeInsets.zero),child:Text('$action →',style:const TextStyle(fontWeight:FontWeight.w800)))]]));}

class _Reveal extends StatefulWidget{final Widget child;const _Reveal({required this.child});@override State<_Reveal> createState()=>_RevealState();}
class _RevealState extends State<_Reveal> with SingleTickerProviderStateMixin{late final AnimationController _c=AnimationController(vsync:this,duration:const Duration(milliseconds:450));late final Animation<double> _fade=CurvedAnimation(parent:_c,curve:Curves.easeOut);late final Animation<Offset> _slide=Tween(begin:const Offset(0,.04),end:Offset.zero).animate(CurvedAnimation(parent:_c,curve:Curves.easeOutCubic));bool _shown=false;
@override void initState(){super.initState();WidgetsBinding.instance.addPostFrameCallback((_)=>_check());}
@override void dispose(){_c.dispose();super.dispose();}
void _check(){if(_shown||!mounted)return;final box=context.findRenderObject() as RenderBox?;if(box==null||!box.hasSize)return;if(box.localToGlobal(Offset.zero).dy<MediaQuery.of(context).size.height*.92){_shown=true;_c.forward();}}
@override Widget build(BuildContext context)=>NotificationListener<ScrollNotification>(onNotification:(n){if(n is ScrollUpdateNotification)_check();return false;},child:RepaintBoundary(child:FadeTransition(opacity:_fade,child:SlideTransition(position:_slide,child:widget.child))));}
