import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() => runApp(const ShodmonApp());

const supported = ['tg', 'ru', 'uz', 'ky', 'tr', 'fa'];

const words = {
  'tg': {'app':'SHODMON VPN','connect':'ПАЙВАСТ ШУДАН','disconnect':'ҚАТЪ КАРДАН','statusOff':'Қатъ шудааст','statusOn':'Пайваст шудааст','server':'Сервер','location':'Нидерландия','settings':'Танзимот','language':'Забон','auto':'Пайвасти худкор','split':'Интихоби барномаҳо (Split tunneling)','trial':'3 рӯзи санҷиши ройгон','price':'Обуна: 200 рубл / моҳ','demo':'Намоишӣ: барои VPN-и воқеӣ сервер ва модули VPN лозим аст.','choose':'Интихоби забон','apps':'Барномаҳои берун аз VPN','save':'Захира'},
  'ru': {'app':'SHODMON VPN','connect':'ПОДКЛЮЧИТЬСЯ','disconnect':'ОТКЛЮЧИТЬСЯ','statusOff':'Отключено','statusOn':'Подключено','server':'Сервер','location':'Нидерланды','settings':'Настройки','language':'Язык','auto':'Автоподключение','split':'Выбор приложений (Split tunneling)','trial':'3 дня бесплатного теста','price':'Подписка: 200 рублей / месяц','demo':'Демо: для настоящего VPN нужны сервер и VPN-модуль.','choose':'Выбор языка','apps':'Приложения вне VPN','save':'Сохранить'},
  'uz': {'app':'SHODMON VPN','connect':'ULANISH','disconnect':'UZISH','statusOff':'Uzilgan','statusOn':'Ulangan','server':'Server','location':'Niderlandiya','settings':'Sozlamalar','language':'Til','auto':'Avtomatik ulanish','split':'Ilovalarni tanlash (Split tunneling)','trial':'3 kun bepul sinov','price':'Obuna: oyiga 200 rubl','demo':'Demo: haqiqiy VPN uchun server va VPN moduli kerak.','choose':'Tilni tanlash','apps':'VPNdan tashqari ilovalar','save':'Saqlash'},
  'ky': {'app':'SHODMON VPN','connect':'ТУТАШУУ','disconnect':'АЖЫРАТУУ','statusOff':'Өчүрүлгөн','statusOn':'Туташты','server':'Сервер','location':'Нидерланддар','settings':'Жөндөөлөр','language':'Тил','auto':'Автоматтык туташуу','split':'Колдонмолорду тандоо','trial':'3 күн акысыз сыноо','price':'Жазылуу: айына 200 рубль','demo':'Демо: чыныгы VPN үчүн сервер жана VPN модулу керек.','choose':'Тилди тандоо','apps':'VPNден тышкаркы колдонмолор','save':'Сактоо'},
  'tr': {'app':'SHODMON VPN','connect':'BAĞLAN','disconnect':'BAĞLANTIYI KES','statusOff':'Bağlı değil','statusOn':'Bağlandı','server':'Sunucu','location':'Hollanda','settings':'Ayarlar','language':'Dil','auto':'Otomatik bağlan','split':'Uygulama seçimi (Split tunneling)','trial':'3 gün ücretsiz deneme','price':'Abonelik: ayda 200 ruble','demo':'Demo: gerçek VPN için sunucu ve VPN modülü gerekir.','choose':'Dil seçimi','apps':'VPN dışında kalan uygulamalar','save':'Kaydet'},
  'fa': {'app':'SHODMON VPN','connect':'اتصال','disconnect':'قطع اتصال','statusOff':'قطع شده','statusOn':'متصل شده','server':'سرور','location':'هلند','settings':'تنظیمات','language':'زبان','auto':'اتصال خودکار','split':'انتخاب برنامه‌ها','trial':'۳ روز آزمایش رایگان','price':'اشتراک: ماهانه ۲۰۰ روبل','demo':'نسخه نمایشی: برای VPN واقعی به سرور و ماژول VPN نیاز است.','choose':'انتخاب زبان','apps':'برنامه‌های خارج از VPN','save':'ذخیره'}
};

class ShodmonApp extends StatefulWidget {
  const ShodmonApp({super.key});
  @override State<ShodmonApp> createState() => _ShodmonAppState();
}
class _ShodmonAppState extends State<ShodmonApp> {
  String lang = 'tg';
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() => lang = p.getString('lang') ?? 'tg');
  }
  Future<void> _setLang(String v) async {
    final p = await SharedPreferences.getInstance();
    await p.setString('lang', v);
    setState(() => lang = v);
  }
  @override Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Shodmon VPN',
    theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff16c7a2), brightness: Brightness.dark), useMaterial3: true, scaffoldBackgroundColor: const Color(0xff071426)),
    home: HomePage(lang: lang, onLanguage: _setLang),
  );
}

class HomePage extends StatefulWidget {
  final String lang; final ValueChanged<String> onLanguage;
  const HomePage({super.key, required this.lang, required this.onLanguage});
  @override State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  bool connected = false, auto = false;
  final excluded = <String>{};
  String get tStatus => words[widget.lang]![connected ? 'statusOn':'statusOff']!;
  @override Widget build(BuildContext context) {
    final w = words[widget.lang]!;
    final rtl = widget.lang == 'fa';
    return Directionality(textDirection: rtl ? TextDirection.rtl : TextDirection.ltr, child: Scaffold(
      appBar: AppBar(title: Text(w['app']!, style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.4)), actions: [
        IconButton(onPressed: _settings, icon: const Icon(Icons.settings_rounded))
      ]),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(22), children: [
        const SizedBox(height: 18),
        Center(child: Container(width: 142, height: 142, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xff102b43), border: Border.all(color: const Color(0xff16c7a2), width: 3), boxShadow: [BoxShadow(color: const Color(0xff16c7a2).withOpacity(.18), blurRadius: 28)]), child: const Icon(Icons.shield_rounded, size: 88, color: Color(0xff16c7a2)))),
        const SizedBox(height: 22),
        Center(child: Text(tStatus, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
        const SizedBox(height: 20),
        SizedBox(height: 58, child: FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: connected ? Colors.red.shade700 : const Color(0xff13a987), foregroundColor: Colors.white),
          onPressed: () => setState(() => connected = !connected),
          icon: Icon(connected ? Icons.power_settings_new : Icons.lock_open_rounded),
          label: Text(w[connected ? 'disconnect':'connect']!, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
        )),
        const SizedBox(height: 24),
        Card(color: const Color(0xff10243a), child: ListTile(leading: const Icon(Icons.public, color: Color(0xff16c7a2)), title: Text(w['server']!), subtitle: Text(w['location']!), trailing: const Icon(Icons.expand_more))),
        const SizedBox(height: 12),
        Card(color: const Color(0xff10243a), child: Column(children: [
          ListTile(leading: const Icon(Icons.timer_outlined), title: Text(w['trial']!)),
          const Divider(height: 1),
          ListTile(leading: const Icon(Icons.credit_card), title: Text(w['price']!)),
        ])),
        const SizedBox(height: 14),
        Text(w['demo']!, style: TextStyle(color: Colors.amber.shade200, fontSize: 12)),
      ])),
    ));
  }
  Future<void> _settings() async {
    final w = words[widget.lang]!;
    await showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: const Color(0xff10243a), builder: (ctx) => StatefulBuilder(builder: (ctx, refresh) => Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 28),
      child: ListView(shrinkWrap: true, children: [
        Text(w['settings']!, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ListTile(title: Text(w['language']!), subtitle: Text(w['choose']!), trailing: DropdownButton<String>(value: widget.lang, items: const [
          DropdownMenuItem(value:'tg',child:Text('Тоҷикӣ')), DropdownMenuItem(value:'ru',child:Text('Русский')), DropdownMenuItem(value:'uz',child:Text('O‘zbekcha')), DropdownMenuItem(value:'ky',child:Text('Кыргызча')), DropdownMenuItem(value:'tr',child:Text('Türkçe')), DropdownMenuItem(value:'fa',child:Text('فارسی')),
        ], onChanged: (v) { if(v != null) { widget.onLanguage(v); Navigator.pop(ctx); } })),
        SwitchListTile(value: auto, onChanged: (v) => refresh(() => setState(() => auto = v)), title: Text(w['auto']!)),
        const SizedBox(height: 8),
        Text(w['split']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        ...['Amino','Avito','Госуслуги','Дигар барномаҳо'].map((a) => CheckboxListTile(value: excluded.contains(a), onChanged: (v) => refresh(() { setState(() { v == true ? excluded.add(a) : excluded.remove(a); }); }), title: Text(a), dense: true)),
        Text(w['demo']!, style: const TextStyle(color: Colors.amber, fontSize: 12)),
      ]),
    )));
  }
}
