import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const NexfixApp());

class NexfixApp extends StatefulWidget {
  const NexfixApp({super.key});
  @override State<NexfixApp> createState() => _NexfixAppState();
}

class _NexfixAppState extends State<NexfixApp> {
  bool english = false;
  bool dark = true;
  @override Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'NEXFIX CLUB',
    theme: ThemeData(
      brightness: dark ? Brightness.dark : Brightness.light,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD6A84F), brightness: dark ? Brightness.dark : Brightness.light),
      scaffoldBackgroundColor: dark ? const Color(0xFF101114) : const Color(0xFFF5F5F5),
      cardTheme: CardThemeData(color: dark ? const Color(0xFF1B1D22) : Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
      useMaterial3: true,
      fontFamily: 'Roboto',
    ),
    home: WelcomePage(english: english, onLanguage: (v) => setState(() => english = v), onTheme: () => setState(() => dark = !dark)),
  );
}

class AppData {
  static final products = [
    {'name':'iPhone 15 Pro','price':'۷۸,۹۰۰,۰۰۰','category':'گوشی موبایل','stock':'موجود'},
    {'name':'Samsung Galaxy S24','price':'۵۴,۵۰۰,۰۰۰','category':'گوشی موبایل','stock':'موجود'},
    {'name':'شارژر ۲۵ وات','price':'۸۹۰,۰۰۰','category':'لوازم جانبی','stock':'موجود'},
    {'name':'قاب محافظ Premium','price':'۳۹۰,۰۰۰','category':'لوازم جانبی','stock':'موجود'},
    {'name':'هندزفری بلوتوثی','price':'۱,۴۹۰,۰۰۰','category':'لوازم جانبی','stock':'موجود'},
  ];
  static final repairs = <Map<String,String>>[
    {'code':'NX-2048','device':'iPhone 13','issue':'تعویض باتری','status':'در حال بررسی','date':'۱۴۰۵/۰۹/۲۶'},
    {'code':'NX-1982','device':'Samsung A54','issue':'مشکل شارژ','status':'آماده تحویل','date':'۱۴۰۵/۰۹/۲۰'},
  ];
  static final orders = <Map<String,String>>[];
  static final customers = <Map<String,String>>[
    {'name':'مشتری نمونه','phone':'09120000000','points':'120'},
  ];
  static final coupons = <Map<String,String>>[
    {'code':'WELCOME10','discount':'۱۰٪','active':'فعال'},
  ];
}

class WelcomePage extends StatelessWidget {
  final bool english; final ValueChanged<bool> onLanguage; final VoidCallback onTheme;
  const WelcomePage({super.key, required this.english, required this.onLanguage, required this.onTheme});
  String t(String fa, String en) => english ? en : fa;
  @override Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Padding(padding: const EdgeInsets.all(24), child: Column(
      crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children:[const Spacer(), TextButton(onPressed:()=>onLanguage(!english), child: Text(english?'فارسی':'English')), IconButton(onPressed:onTheme, icon:const Icon(Icons.contrast))]),
        const Spacer(),
        Container(width:76,height:76,decoration:BoxDecoration(color:const Color(0xFFD6A84F),borderRadius:BorderRadius.circular(22)),child:const Icon(Icons.phone_iphone,size:42,color:Colors.black)),
        const SizedBox(height:24),
        const Text('NEXFIX CLUB',style:TextStyle(fontSize:30,fontWeight:FontWeight.w900,letterSpacing:2)),
        const SizedBox(height:8),
        Text(t('تجربه‌ای متفاوت در خرید و تعمیر موبایل','A better way to buy and repair phones'),style:TextStyle(color:Theme.of(context).colorScheme.onSurfaceVariant,fontSize:15)),
        const SizedBox(height:36),
        SizedBox(width:double.infinity,child:FilledButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>CustomerShell(english:english))),child:Text(t('ورود به اپلیکیشن','Enter app')))),
        const SizedBox(height:12),
        SizedBox(width:double.infinity,child:OutlinedButton(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>AdminLogin(english:english))),child:Text(t('ورود مدیر','Admin login')))),
        const Spacer(),
        Center(child:Text(t('خرید • تعمیر • پشتیبانی','SHOP • REPAIR • SUPPORT'),style:const TextStyle(letterSpacing:1,color:Colors.grey,fontSize:11))),
      ],
    ))),
  );
}

class CustomerShell extends StatefulWidget {
  final bool english; const CustomerShell({super.key,required this.english});
  @override State<CustomerShell> createState()=>_CustomerShellState();
}
class _CustomerShellState extends State<CustomerShell>{
 int index=0;
 String t(String fa,String en)=>widget.english?en:fa;
 @override Widget build(BuildContext context){
 final pages=[HomeTab(english:widget.english),ShopTab(english:widget.english),RepairTab(english:widget.english),AccountTab(english:widget.english)];
 return Scaffold(body:pages[index],bottomNavigationBar:NavigationBar(selectedIndex:index,onDestinationSelected:(v)=>setState(()=>index=v),destinations:[
 NavigationDestination(icon:const Icon(Icons.home_outlined),label:t('خانه','Home')),
 NavigationDestination(icon:const Icon(Icons.shopping_bag_outlined),label:t('فروشگاه','Shop')),
 NavigationDestination(icon:const Icon(Icons.build_outlined),label:t('تعمیرات','Repair')),
 NavigationDestination(icon:const Icon(Icons.person_outline),label:t('حساب','Account')),
 ]));
 }
}

class PageHead extends StatelessWidget {
 final String title, subtitle; const PageHead(this.title,{super.key,this.subtitle=''});
 @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.fromLTRB(20,22,20,12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontSize:24,fontWeight:FontWeight.bold)),if(subtitle.isNotEmpty) Padding(padding:const EdgeInsets.only(top:5),child:Text(subtitle,style:const TextStyle(color:Colors.grey)))]));
}
class HomeTab extends StatelessWidget{
 final bool english; const HomeTab({super.key,required this.english});
 String t(String a,String b)=>english?b:a;
 @override Widget build(BuildContext context)=>ListView(children:[
 PageHead('NEXFIX CLUB',subtitle:t('خوش اومدی؛ خدماتت همیشه در دسترسه','Welcome back. Your services, all in one place.')),
 Padding(padding:const EdgeInsets.all(16),child:Container(padding:const EdgeInsets.all(22),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF3C3424),Color(0xFF17191D)]),borderRadius:BorderRadius.circular(22)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 const Text('NEXFIX',style:TextStyle(color:Color(0xFFD6A84F),fontSize:13,letterSpacing:3)),
 const SizedBox(height:8),Text(t('همه‌چیز برای موبایل تو','Everything for your phone'),style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
 const SizedBox(height:8),Text(t('خرید مطمئن، تعمیر تخصصی و پشتیبانی سریع','Smart shopping, expert repairs and fast support'),style:const TextStyle(color:Colors.white70)),
 ]))),
 Padding(padding:const EdgeInsets.symmetric(horizontal:16),child:Text(t('دسترسی سریع','Quick actions'),style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold))),
 GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),padding:const EdgeInsets.all(16),crossAxisCount:2,childAspectRatio:1.55,children:[
 _quick(context,Icons.shopping_bag,t('فروشگاه','Shop')), _quick(context,Icons.handyman,t('ثبت تعمیر','New repair')),
 _quick(context,Icons.track_changes,t('پیگیری تعمیر','Track repair')), _quick(context,Icons.card_giftcard,t('باشگاه مشتریان','Loyalty club')),
 ]),
 Padding(padding:const EdgeInsets.all(16),child:Card(child:ListTile(leading:const Icon(Icons.notifications_active_outlined,color:Color(0xFFD6A84F)),title:Text(t('اعلان‌ها و اطلاع‌رسانی','Notifications')),subtitle:Text(t('وضعیت سفارش و تعمیراتت را دنبال کن','Follow your orders and repairs'))))),
 ]);
 Widget _quick(BuildContext c,IconData i,String s)=>Card(child:Padding(padding:const EdgeInsets.all(14),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(i,color:const Color(0xFFD6A84F),size:27),const SizedBox(height:8),Text(s,style:const TextStyle(fontWeight:FontWeight.w600))])));
}

class ShopTab extends StatefulWidget{final bool english;const ShopTab({super.key,required this.english});@override State<ShopTab> createState()=>_ShopTabState();}
class _ShopTabState extends State<ShopTab>{
 final Set<int> cart={}; String query='';
 @override Widget build(BuildContext context)=>Column(children:[
 PageHead(widget.english?'Store':'فروشگاه',subtitle:widget.english?'Phones and accessories':'گوشی موبایل و لوازم جانبی'),
 Padding(padding:const EdgeInsets.symmetric(horizontal:16),child:TextField(onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(prefixIcon:const Icon(Icons.search),hintText:widget.english?'Search products':'جست‌وجوی محصول',filled:true,border:OutlineInputBorder(borderRadius:BorderRadius.circular(16),borderSide:BorderSide.none)))),
 Expanded(child:ListView.builder(itemCount:AppData.products.length,itemBuilder:(c,i){final p=AppData.products[i];if(!p['name']!.toLowerCase().contains(query.toLowerCase()))return const SizedBox.shrink();return Card(margin:const EdgeInsets.fromLTRB(16,10,16,0),child:ListTile(leading:Container(width:48,height:48,decoration:BoxDecoration(color:const Color(0xFFD6A84F).withOpacity(.12),borderRadius:BorderRadius.circular(12)),child:const Icon(Icons.devices,color:Color(0xFFD6A84F))),title:Text(p['name']!),subtitle:Text('${p['category']} • ${p['stock']}'),trailing:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Text(p['price']!,style:const TextStyle(fontWeight:FontWeight.bold)),IconButton(onPressed:()=>setState(()=>cart.add(i)),icon:Icon(cart.contains(i)?Icons.check_circle:Icons.add_shopping_cart,color:const Color(0xFFD6A84F))) ])));})),
 Container(padding:const EdgeInsets.all(16),child:Row(children:[Text('${widget.english?'Cart':'سبد خرید'}: ${cart.length}'),const Spacer(),FilledButton(onPressed:cart.isEmpty?null:()=>showDialog(context:context,builder:(_)=>AlertDialog(title:Text(widget.english?'Checkout':'ثبت سفارش'),content:Text(widget.english?'Demo checkout. Connect a payment gateway for live payments.':'ثبت سفارش در نسخه نمایشی؛ برای پرداخت واقعی باید درگاه متصل شود.'),actions:[TextButton(onPressed:()=>Navigator.pop(context),child:const Text('باشه'))])),child:Text(widget.english?'Continue':'ادامه خرید'))])),
 ]);
}
class RepairTab extends StatefulWidget{final bool english;const RepairTab({super.key,required this.english});@override State<RepairTab> createState()=>_RepairTabState();}
class _RepairTabState extends State<RepairTab>{
 final device=TextEditingController(),issue=TextEditingController(),track=TextEditingController();
 @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.only(bottom:24),children:[
 PageHead(widget.english?'Repairs':'تعمیرات',subtitle:widget.english?'Request a repair or track a device':'ثبت درخواست تعمیر و پیگیری دستگاه'),
 Padding(padding:const EdgeInsets.all(16),child:Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(children:[
 TextField(controller:device,decoration:InputDecoration(labelText:widget.english?'Device model':'مدل دستگاه',prefixIcon:const Icon(Icons.phone_android))),
 const SizedBox(height:10),TextField(controller:issue,decoration:InputDecoration(labelText:widget.english?'Problem description':'شرح خرابی',prefixIcon:const Icon(Icons.build))),
 const SizedBox(height:14),SizedBox(width:double.infinity,child:FilledButton(onPressed:(){if(device.text.trim().isEmpty||issue.text.trim().isEmpty)return;setState(()=>AppData.repairs.insert(0,{'code':'NX-${2000+AppData.repairs.length+1}','device':device.text,'issue':issue.text,'status':'ثبت شده','date':'امروز'}));device.clear();issue.clear();ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(widget.english?'Repair request saved locally':'درخواست تعمیر ثبت شد')));},child:Text(widget.english?'Submit repair':'ثبت درخواست تعمیر'))),
 ])))),
 Padding(padding:const EdgeInsets.symmetric(horizontal:16),child:Text(widget.english?'Track by code':'پیگیری با کد رهگیری',style:const TextStyle(fontWeight:FontWeight.bold,fontSize:17))),
 Padding(padding:const EdgeInsets.all(16),child:TextField(controller:track,decoration:InputDecoration(hintText:'NX-2048',suffixIcon:IconButton(icon:const Icon(Icons.search),onPressed:()=>setState((){}))))),
 ...AppData.repairs.where((r)=>track.text.isEmpty||r['code']!.toLowerCase().contains(track.text.toLowerCase())).map((r)=>Card(margin:const EdgeInsets.fromLTRB(16,4,16,8),child:ListTile(leading:const Icon(Icons.handyman,color:Color(0xFFD6A84F)),title:Text('${r['device']} • ${r['code']}'),subtitle:Text('${r['issue']}\\n${r['date']}'),isThreeLine:true,trailing:Chip(label:Text(r['status']!))))),
 ]);
}
class AccountTab extends StatelessWidget{final bool english;const AccountTab({super.key,required this.english});@override Widget build(BuildContext context)=>ListView(children:[
 PageHead(english?'My account':'حساب کاربری'),
 const Card(child:ListTile(leading:CircleAvatar(child:Icon(Icons.person)),title:Text('مشتری NEXFIX'),subtitle:Text('0912•••••••'))),
 _tile(Icons.receipt_long,english?'Orders and purchases':'سفارش‌ها و خریدها'),
 _tile(Icons.history,english?'Repair history':'تاریخچه تعمیرات'),
 _tile(Icons.stars,english?'Loyalty points':'امتیاز باشگاه مشتریان'),
 _tile(Icons.discount,english?'Coupons and discounts':'کدهای تخفیف'),
 _tile(Icons.location_on,english?'Addresses and pickup':'آدرس‌ها و درخواست پیک'),
 _tile(Icons.notifications,english?'Notification settings':'تنظیمات اعلان‌ها'),
 _tile(Icons.support_agent,english?'Support':'پشتیبانی'),
 ]);
 Widget _tile(IconData i,String s)=>Card(child:ListTile(leading:Icon(i,color:const Color(0xFFD6A84F)),title:Text(s),trailing:const Icon(Icons.chevron_right)));
}

class AdminLogin extends StatefulWidget{final bool english;const AdminLogin({super.key,required this.english});@override State<AdminLogin> createState()=>_AdminLoginState();}
class _AdminLoginState extends State<AdminLogin>{
 final user=TextEditingController(),pass=TextEditingController();
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(widget.english?'Admin access':'ورود مدیر')),body:Padding(padding:const EdgeInsets.all(24),child:Column(children:[
 const SizedBox(height:30),const Icon(Icons.admin_panel_settings,size:64,color:Color(0xFFD6A84F)),
 TextField(controller:user,decoration:InputDecoration(labelText:widget.english?'Username':'نام کاربری')),
 TextField(controller:pass,obscureText:true,decoration:InputDecoration(labelText:widget.english?'Password':'رمز عبور')),
 const SizedBox(height:20),SizedBox(width:double.infinity,child:FilledButton(onPressed:(){ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('ورود نمایشی است؛ احراز هویت امن باید به سرور متصل شود.')));Navigator.push(context,MaterialPageRoute(builder:(_)=>const AdminPanel()));},child:Text(widget.english?'Sign in':'ورود به پنل'))),
 const SizedBox(height:12),const Text('نسخه فعلی ورود مدیر نمایشی است؛ قبل از انتشار باید احراز هویت سمت سرور فعال شود.',style:TextStyle(color:Colors.grey)),
 ])));
}
class AdminPanel extends StatefulWidget{const AdminPanel({super.key});@override State<AdminPanel> createState()=>_AdminPanelState();}
class _AdminPanelState extends State<AdminPanel>{
 int tab=0;
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('NEXFIX • مدیریت')),body:ListView(padding:const EdgeInsets.all(16),children:[
 const Text('داشبورد مدیریت',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
 GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,children:[
 _stat('محصولات',AppData.products.length.toString(),Icons.inventory_2),
 _stat('درخواست تعمیر',AppData.repairs.length.toString(),Icons.build),
 _stat('مشتریان',AppData.customers.length.toString(),Icons.people),
 _stat('سفارش‌ها',AppData.orders.length.toString(),Icons.shopping_bag),
 ]),
 const SizedBox(height:8),
 Wrap(spacing:8,runSpacing:8,children:[
 _adminButton('مدیریت محصولات',Icons.inventory,()=>_show('مدیریت محصولات','افزودن محصول، قیمت، دسته‌بندی و موجودی در نسخه متصل به سرور فعال می‌شود.')),
 _adminButton('مدیریت تعمیرات',Icons.handyman,()=>_show('مدیریت تعمیرات','تغییر وضعیت، تخصیص تعمیرکار و تاریخچه تعمیرات.')),
 _adminButton('مدیریت مشتریان',Icons.people,()=>_show('مشتریان','افزودن شماره مشتریان و مدیریت پروفایل‌ها.')),
 _adminButton('سفارش‌ها و پرداخت',Icons.receipt,()=>_show('سفارش‌ها','بررسی سفارش و وضعیت پرداخت.')),
 _adminButton('پیک و ارسال',Icons.delivery_dining,()=>_show('پیک','مدیریت درخواست‌های دریافت و تحویل دستگاه.')),
 _adminButton('تخفیف و باشگاه',Icons.card_giftcard,()=>_show('باشگاه مشتریان','کد تخفیف، امتیاز و کمپین وفاداری.')),
 _adminButton('اعلان و پیامک',Icons.notifications_active,()=>_show('ارتباط با مشتری','اعلان پوش و پیامک؛ اتصال پنل پیامکی و مجوزها در مرحله راه‌اندازی.')),
 _adminButton('گزارش فروش',Icons.analytics,()=>_show('گزارش‌ها','گزارش درآمد، سفارش‌ها و عملکرد تعمیرات.')),
 ]),
 const SizedBox(height:12),const Card(child:ListTile(leading:Icon(Icons.security,color:Color(0xFFD6A84F)),title:Text('امنیت پنل'),subtitle:Text('برای انتشار عمومی، ورود مدیر، نقش‌ها و دسترسی‌ها باید سمت سرور اعتبارسنجی شوند.'))),
 ]));
 void _show(String title,String body)=>showDialog(context:context,builder:(_)=>AlertDialog(title:Text(title),content:Text(body),actions:[TextButton(onPressed:()=>Navigator.pop(context),child:const Text('بستن'))]));
 Widget _stat(String name,String value,IconData icon)=>Card(child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:const Color(0xFFD6A84F)),Text(value,style:const TextStyle(fontSize:25,fontWeight:FontWeight.bold)),Text(name)]));
 Widget _adminButton(String label,IconData icon,VoidCallback action)=>SizedBox(width:MediaQuery.of(context).size.width/2-28,child:Card(child:InkWell(borderRadius:BorderRadius.circular(18),onTap:action,child:Padding(padding:const EdgeInsets.all(16),child:Column(children:[Icon(icon,color:const Color(0xFFD6A84F),size:28),const SizedBox(height:8),Text(label,textAlign:TextAlign.center)])))));
}
