
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const ShodmonVPN());
}

class ShodmonVPN extends StatefulWidget {
  const ShodmonVPN({super.key});

  @override
  State<ShodmonVPN> createState() => _ShodmonVPNState();
}

class _ShodmonVPNState extends State<ShodmonVPN> {
  String language = 'Тоҷикӣ';
  bool connected = false;
  bool autoConnect = false;

  final Map<String, Map<String, String>> words = {
    'Тоҷикӣ': {
      'title': 'Shodmon VPN',
      'connect': 'ПАЙВАСТ ШУДАН',
      'disconnect': 'ҚАТЪ КАРДАН',
      'server': 'Сервер',
      'country': 'Нидерланд',
      'statusOn': 'Пайваст шуд',
      'statusOff': 'Пайваст нест',
      'settings': 'Танзимот',
      'language': 'Забон',
      'auto': 'Пайвасти худкор',
      'trial': '3 рӯзи санҷиши ройгон',
      'price': 'Обуна: 200 рубл / моҳ',
      'split': 'Split Tunneling',
      'apps': 'Барномаҳои берун аз VPN',
      'info': 'Барои кор сервери VPN лозим аст.',
    },
    'Русский': {
      'title': 'Shodmon VPN',
      'connect': 'ПОДКЛЮЧИТЬСЯ',
      'disconnect': 'ОТКЛЮЧИТЬСЯ',
      'server': 'Сервер',
      'country': 'Нидерланды',
      'statusOn': 'Подключено',
      'statusOff': 'Не подключено',
      'settings': 'Настройки',
      'language': 'Язык',
      'auto': 'Автоподключение',
      'trial': '3 дня бесплатного теста',
      'price': 'Подписка: 200 рублей / месяц',
      'split': 'Раздельное туннелирование',
      'apps': 'Приложения вне VPN',
      'info': 'Для работы нужен VPN-сервер.',
    },
    'English': {
      'title': 'Shodmon VPN',
      'connect': 'CONNECT',
      'disconnect': 'DISCONNECT',
      'server': 'Server',
      'country': 'Netherlands',
      'statusOn': 'Connected',
      'statusOff': 'Disconnected',
      'settings': 'Settings',
      'language': 'Language',
      'auto': 'Auto connect',
      'trial': '3-day free trial',
      'price': 'Subscription: 200 RUB / month',
      'split': 'Split Tunneling',
      'apps': 'Apps outside VPN',
      'info': 'A VPN server is required.',
    },
    'O‘zbekcha': {
      'title': 'Shodmon VPN',
      'connect': 'ULANISH',
      'disconnect': 'UZISH',
      'server': 'Server',
      'country': 'Niderlandiya',
      'statusOn': 'Ulandi',
      'statusOff': 'Ulanmagan',
      'settings': 'Sozlamalar',
      'language': 'Til',
      'auto': 'Avtomatik ulanish',
      'trial': '3 kun bepul sinov',
      'price': 'Obuna: oyiga 200 rubl',
      'split': 'Split Tunneling',
      'apps': 'VPN tashqarisidagi ilovalar',
      'info': 'Ishlash uchun VPN server kerak.',
    },
    'Кыргызча': {
      'title': 'Shodmon VPN',
      'connect': 'ТУТАШУУ',
      'disconnect': 'АЖЫРАТУУ',
      'server': 'Сервер',
      'country': 'Нидерланд',
      'statusOn': 'Туташты',
      'statusOff': 'Туташкан эмес',
      'settings': 'Жөндөөлөр',
      'language': 'Тил',
      'auto': 'Автоматтык туташуу',
      'trial': '3 күн акысыз сыноо',
      'price': 'Жазылуу: айына 200 рубль',
      'split': 'Split Tunneling',
      'apps': 'VPN сыртындагы колдонмолор',
      'info': 'Иштөө үчүн VPN сервер керек.',
    },
    'Türkçe': {
      'title': 'Shodmon VPN',
      'connect': 'BAĞLAN',
      'disconnect': 'BAĞLANTIYI KES',
      'server': 'Sunucu',
      'country': 'Hollanda',
      'statusOn': 'Bağlandı',
      'statusOff': 'Bağlı değil',
      'settings': 'Ayarlar',
      'language': 'Dil',
      'auto': 'Otomatik bağlan',
      'trial': '3 gün ücretsiz deneme',
      'price': 'Abonelik: ayda 200 RUB',
      'split': 'Split Tunneling',
      'apps': 'VPN dışındaki uygulamalar',
      'info': 'Çalışması için VPN sunucusu gerekir.',
    },
    'فارسی': {
      'title': 'Shodmon VPN',
      'connect': 'اتصال',
      'disconnect': 'قطع اتصال',
      'server': 'سرور',
      'country': 'هلند',
      'statusOn': 'متصل شد',
      'statusOff': 'متصل نیست',
      'settings': 'تنظیمات',
      'language': 'زبان',
      'auto': 'اتصال خودکار',
      'trial': '۳ روز آزمایش رایگان',
      'price': 'اشتراک: ماهانه ۲۰۰ روبل',
      'split': 'تونل‌سازی جداگانه',
      'apps': 'برنامه‌های خارج از VPN',
      'info': 'برای کار به سرور VPN نیاز است.',
    },
  };

  String t(String key) => words[language]![key] ?? key;

  @override
  Widget build(BuildContext context) {
    final persian = language == 'فارسی';

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shodmon VPN',
      locale: persian ? const Locale('fa') : const Locale('en'),
      supportedLocales: const [
        Locale('en'),
        Locale('fa'),
        Locale('ru'),
        Locale('tg'),
        Locale('uz'),
        Locale('ky'),
        Locale('tr'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: Directionality(
        textDirection: persian ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          backgroundColor: const Color(0xFF071426),
          appBar: AppBar(
            backgroundColor: const Color(0xFF071426),
            title: Text(t('title'),
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: openSettings,
              )
            ],
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      color: const Color(0xFF102C48),
                      borderRadius: BorderRadius.circular(35),
                      border: Border.all(
                          color: const Color(0xFF16D69A), width: 3),
                    ),
                    child: const Icon(Icons.shield,
                        color: Color(0xFF16D69A), size: 85),
                  ),
                  const SizedBox(height: 25),
                  Text(
                    connected ? t('statusOn') : t('statusOff'),
                    style: TextStyle(
                      color: connected
                          ? const Color(0xFF16D69A)
                          : Colors.white70,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10243A),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.public,
                            color: Color(0xFF16D69A), size: 32),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t('server'),
                                style: const TextStyle(
                                    color: Colors.white54)),
                            Text(t('country'),
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const Spacer(),
                        const Icon(Icons.check_circle,
                            color: Color(0xFF16D69A)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 35),
                  SizedBox(
                    width: double.infinity,
                    height: 65,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF16D69A),
                        foregroundColor: const Color(0xFF071426),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {
                        setState(() => connected = !connected);
                      },
                      child: Text(
                        connected ? t('disconnect') : t('connect'),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(t('trial'),
                      style: const TextStyle(
                          color: Color(0xFF16D69A), fontSize: 17)),
                  const SizedBox(height: 10),
                  Text(t('price'),
                      style: const TextStyle(
                          color: Colors.white, fontSize: 16)),
                  const SizedBox(height: 25),
                  Text(t('info'),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          color: Colors.white54, fontSize: 12)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void openSettings() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF10243A),
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, updateSheet) => Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(t('settings'),
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(t('language'),
                    style: const TextStyle(color: Colors.white)),
              ),
              DropdownButton<String>(
                value: language,
                isExpanded: true,
                dropdownColor: const Color(0xFF10243A),
                style: const TextStyle(color: Colors.white),
                items: words.keys
                    .map((item) => DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => language = value);
                    updateSheet(() {});
                  }
                },
              ),
              SwitchListTile(
                value: autoConnect,
                activeColor: const Color(0xFF16D69A),
                title: Text(t('auto'),
                    style: const TextStyle(color: Colors.white)),
                onChanged: (value) {
                  setState(() => autoConnect = value);
                  updateSheet(() {});
                },
              ),
              const SizedBox(height: 15),
              Text(t('split'),
                  style: const TextStyle(
                      color: Color(0xFF16D69A), fontSize: 18)),
              Text(t('apps'),
                  style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 15),
              const Text(
                'Amino   •   Avito   •   Госуслуги',
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
