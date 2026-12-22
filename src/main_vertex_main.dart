// Vertex Printing app
// Two sections in one app:
//  1) Vertex services + client service requests
//  2) Property management for owners and tenants (forms only, no real data)
//
// English is the default language, with an in-app Arabic (RTL) toggle.
// Requests are sent to the business WhatsApp number or by email.
// There is no payment, no account system and no stored client data.

import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

// ---------------------------------------------------------------------------
// Business constants (public contact details only)
// ---------------------------------------------------------------------------
const String kBusinessWhatsAppDisplay = '0557869391';
const String kBusinessWhatsAppIntl = '966557869391'; // wa.me format
const String kBusinessEmail = 'qhtanias@hotmail.com';
const String kWebsite = 'https://vrtxprint.com';
const String kMazayaUrl = 'https://mazaya.monshaat.gov.sa/mazaya/17188';

// Brand colours, matching vrtxprint.com (navy / purple).
const Color kNavy = Color(0xFF0B1F4A);
const Color kNavyLight = Color(0xFF16336E);
const Color kPurple = Color(0xFF7C3AED);
const Color kPurpleLight = Color(0xFFA855F7);
const Color kBackground = Color(0xFFF4F6FC);

void main() {
  runApp(const VertexApp());
}

/// Tiny two-language helper: `s.t('عربي', 'English')`.
class S {
  final bool ar;
  const S(this.ar);
  String t(String arabic, String english) => ar ? arabic : english;
}

/// Opens [uri] in an external app (WhatsApp, mail, browser...).
Future<void> openUri(BuildContext context, Uri uri) async {
  final bool ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تعذّر فتح الرابط / Could not open link')),
    );
  }
}

/// Builds a wa.me link to the business number with a pre-filled [message].
Uri whatsAppUri(String message) {
  return Uri.parse(
    'https://wa.me/$kBusinessWhatsAppIntl?text=${Uri.encodeComponent(message)}',
  );
}

/// Builds a mailto link to the business email.
///
/// The query is encoded by hand with `%20` for spaces: `Uri.queryParameters`
/// would use `+`, which mail apps show literally in the subject and body.
Uri emailUri(String subject, String body) {
  final String query = <String, String>{'subject': subject, 'body': body}
      .entries
      .map(
        (MapEntry<String, String> e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
      )
      .join('&');
  return Uri(scheme: 'mailto', path: kBusinessEmail, query: query);
}

// ---------------------------------------------------------------------------
// App root: language state + theme
// ---------------------------------------------------------------------------
class VertexApp extends StatefulWidget {
  const VertexApp({super.key});

  @override
  State<VertexApp> createState() => _VertexAppState();
}

class _VertexAppState extends State<VertexApp> {
  bool _arabic = false; // English by default; Arabic (RTL) via the toggle.

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: kPurple,
      primary: kNavy,
      secondary: kPurple,
      surface: Colors.white,
    );
    return MaterialApp(
      title: 'Vertex Printing',
      debugShowCheckedModeBanner: false,
      locale: Locale(_arabic ? 'ar' : 'en'),
      supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: kBackground,
        appBarTheme: const AppBarTheme(
          backgroundColor: kNavy,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: kPurple.withValues(alpha: 0.15),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD5DBEA)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: kPurple, width: 1.6),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: kPurple,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: kNavy,
            side: const BorderSide(color: kNavy),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: HomeShell(
        s: S(_arabic),
        onToggleLanguage: () => setState(() => _arabic = !_arabic),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shell: app bar + bottom navigation (5 sections)
// ---------------------------------------------------------------------------
class HomeShell extends StatefulWidget {
  final S s;
  final VoidCallback onToggleLanguage;
  const HomeShell({super.key, required this.s, required this.onToggleLanguage});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;
  int _requestedService = 0; // pre-selected service on the request form

  void _goTo(int index) => setState(() => _index = index);

  void _goToRequest(int serviceIndex) {
    setState(() {
      _requestedService = serviceIndex;
      _index = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final S s = widget.s;
    final List<Widget> pages = <Widget>[
      HomePage(s: s, goTo: _goTo, goToRequest: _goToRequest),
      ServicesPage(s: s, goTo: _goTo, goToRequest: _goToRequest),
      PropertyPage(s: s),
      RequestPage(
        key: ValueKey<int>(_requestedService),
        s: s,
        initialService: _requestedService,
      ),
      ContactPage(s: s),
    ];
    final List<String> titles = <String>[
      s.t('فيرتكس برينتينغ', 'Vertex Printing'),
      s.t('خدماتنا', 'Our Services'),
      s.t('إدارة الأملاك', 'Property Management'),
      s.t('اطلب خدمة', 'Request a Service'),
      s.t('تواصل معنا', 'Contact Us'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[_index],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: <Widget>[
          TextButton.icon(
            onPressed: widget.onToggleLanguage,
            icon: const Icon(Icons.language, color: Colors.white),
            label: Text(
              s.ar ? 'English' : 'العربية',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _goTo,
        destinations: <NavigationDestination>[
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: s.t('الرئيسية', 'Home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.business_center_outlined),
            selectedIcon: const Icon(Icons.business_center),
            label: s.t('الخدمات', 'Services'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.apartment_outlined),
            selectedIcon: const Icon(Icons.apartment),
            label: s.t('إدارة الأملاك', 'Property'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.assignment_outlined),
            selectedIcon: const Icon(Icons.assignment),
            label: s.t('اطلب خدمة', 'Request'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.contact_phone_outlined),
            selectedIcon: const Icon(Icons.contact_phone),
            label: s.t('تواصل', 'Contact'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared building blocks
// ---------------------------------------------------------------------------
class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Row(
        children: <Widget>[
          Container(width: 5, height: 22, color: kPurple),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: kNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceInfo {
  final IconData icon;
  final String titleAr;
  final String titleEn;
  final String descAr;
  final String descEn;
  const ServiceInfo(
    this.icon,
    this.titleAr,
    this.titleEn,
    this.descAr,
    this.descEn,
  );
  String title(S s) => s.t(titleAr, titleEn);
  String desc(S s) => s.t(descAr, descEn);
}

/// All Vertex services. Property management is first on purpose.
const List<ServiceInfo> kServices = <ServiceInfo>[
  ServiceInfo(
    Icons.apartment,
    'إدارة الأملاك',
    'Property Management',
    'إدارة عمائر وأملاك في الدمام والخبر والظهران حضوريًا، وعن بعد في باقي مدن المملكة: تحصيل إيجارات منظم، تذكيرات قبل الاستحقاق، متابعة فواتير، تسويق شواغر، وتقرير شهري واضح للمالك.',
    'Property management in Dammam, Khobar and Dhahran in person, and remotely across Saudi Arabia: organised rent collection, due-date reminders, bill follow-up, vacancy marketing and a clear monthly report for the owner.',
  ),
  ServiceInfo(
    Icons.handshake,
    'الوساطة والتسويق العقاري',
    'Real Estate Brokerage & Marketing',
    'وساطة وتسويق عقاري مرخص (فال 1200008132): بيع وشراء وتأجير وتسويق عقارات ومشاريع للملاك والمطورين.',
    'Licensed real-estate brokerage and marketing (FAL 1200008132): buying, selling, leasing and marketing properties and projects for owners and developers.',
  ),
  ServiceInfo(
    Icons.analytics,
    'دراسات الجدوى',
    'Feasibility Studies',
    'دراسات جدوى للمشاريع الناشئة والمنشآت الصغيرة والمتوسطة: دراسة السوق والتكاليف والعوائد والمخاطر قبل ما تبدأ.',
    'Feasibility studies for startups and small/medium enterprises: market, costs, returns and risks before you start.',
  ),
  ServiceInfo(
    Icons.account_balance_wallet,
    'الاستشارات المالية',
    'Financial Consulting',
    'استشارات مالية مرخصة (ترخيص 15484) لرواد الأعمال والمنشآت: تنظيم مالي وتخطيط وتقييم فرص.',
    'Licensed financial consulting (licence 15484) for entrepreneurs and enterprises: financial organisation, planning and opportunity assessment.',
  ),
  ServiceInfo(
    Icons.web,
    'تصميم المواقع',
    'Website Design',
    'تصميم وتطوير مواقع احترافية للمنشآت، عربي وإنجليزي، مع نماذج تواصل وطلبات عملاء.',
    'Professional website design and development for businesses, Arabic and English, with contact and client-request forms.',
  ),
  ServiceInfo(
    Icons.phone_android,
    'تطوير التطبيقات',
    'App Development',
    'تطوير تطبيقات Flutter بكود واحد لأندرويد وآيفون، من الفكرة إلى نسخة أولى قابلة للتجربة.',
    'Flutter app development with one codebase for Android and iPhone, from idea to a testable first version.',
  ),
];

class ServiceCard extends StatelessWidget {
  final S s;
  final ServiceInfo service;
  final bool highlighted;
  final VoidCallback onRequest;
  const ServiceCard({
    super.key,
    required this.s,
    required this.service,
    required this.onRequest,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: highlighted
            ? const BorderSide(color: kPurple, width: 1.6)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                CircleAvatar(
                  backgroundColor: highlighted ? kPurple : kNavy,
                  foregroundColor: Colors.white,
                  child: Icon(service.icon),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    service.title(s),
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: kNavy,
                    ),
                  ),
                ),
                if (highlighted)
                  Chip(
                    label: Text(s.t('الأولوية', 'Priority')),
                    backgroundColor: kPurple.withValues(alpha: 0.12),
                    labelStyle: const TextStyle(
                      color: kPurple,
                      fontWeight: FontWeight.bold,
                    ),
                    side: BorderSide.none,
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              service.desc(s),
              style: const TextStyle(fontSize: 14.5, height: 1.55),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: FilledButton.tonalIcon(
                onPressed: onRequest,
                icon: const Icon(Icons.send, size: 18),
                label: Text(s.t('اطلب هذه الخدمة', 'Request this service')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 1) Home page
// ---------------------------------------------------------------------------
class HomePage extends StatelessWidget {
  final S s;
  final void Function(int) goTo;
  final void Function(int) goToRequest;
  const HomePage({
    super.key,
    required this.s,
    required this.goTo,
    required this.goToRequest,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        // Hero
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: <Color>[kNavy, kNavyLight, kPurple],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Container(
                    height: 52,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Image.asset(
                      'assets/logo.jpg',
                      height: 40,
                      semanticLabel: 'Vertex',
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Text(
                      s.t('مؤسسة فيرتكس برينتينغ', 'Vertex Printing'),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                s.t(
                  'إدارة أملاك، وساطة عقارية، دراسات جدوى، استشارات مالية، وتصميم مواقع وتطوير تطبيقات — لرواد الأعمال والمنشآت الصغيرة والمتوسطة في المملكة.',
                  'Property management, real-estate brokerage, feasibility studies, financial consulting, websites and apps — for entrepreneurs and SMEs in Saudi Arabia.',
                ),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 18),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: <Widget>[
                  FilledButton.icon(
                    onPressed: () => goTo(3),
                    icon: const Icon(Icons.assignment),
                    label: Text(s.t('اطلب خدمة', 'Request a service')),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => goTo(2),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white),
                    ),
                    icon: const Icon(Icons.apartment),
                    label: Text(s.t('إدارة الأملاك', 'Property management')),
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionTitle(s.t('أولويتنا: إدارة الأملاك', 'Our priority: property management')),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  s.t(
                    'عندك عمارة وتتعبك متابعتها؟ نديرها لك في الدمام والخبر والظهران حضوريًا، وعن بعد في باقي مدن المملكة: تحصيل إيجارات منظم، تذكيرات قبل الاستحقاق، متابعة فواتير، تسويق شواغر، وتقرير شهري واضح.',
                    'Own a building that takes too much follow-up? We manage it in Dammam, Khobar and Dhahran in person, and remotely elsewhere in Saudi Arabia: organised rent collection, due-date reminders, bill follow-up, vacancy marketing and a clear monthly report.',
                  ),
                  style: const TextStyle(fontSize: 15, height: 1.6),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => goTo(2),
                  icon: const Icon(Icons.apartment),
                  label: Text(
                    s.t('أنا مالك — أبغى عرض إدارة', 'I am an owner — get a quote'),
                  ),
                ),
              ],
            ),
          ),
        ),
        SectionTitle(s.t('خدماتنا', 'Our services')),
        for (int i = 0; i < kServices.length; i++)
          ServiceCard(
            s: s,
            service: kServices[i],
            highlighted: i == 0,
            onRequest: () => goToRequest(i),
          ),
        SectionTitle(s.t('تراخيصنا', 'Our licences')),
        Card(
          child: ListTile(
            leading: const Icon(Icons.verified, color: kPurple),
            title: Text(
              s.t(
                'وساطة وتسويق عقاري — فال 1200008132',
                'Real-estate brokerage — FAL 1200008132',
              ),
            ),
            subtitle: Text(
              s.t(
                'استشارات مالية — ترخيص 15484',
                'Financial consulting — licence 15484',
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 2) Services page (with Mazaya offers)
// ---------------------------------------------------------------------------
class ServicesPage extends StatelessWidget {
  final S s;
  final void Function(int) goTo;
  final void Function(int) goToRequest;
  const ServicesPage({
    super.key,
    required this.s,
    required this.goTo,
    required this.goToRequest,
  });

  Widget _offerCard(
    BuildContext context, {
    required String name,
    required String price,
    required String before,
    required String details,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: kNavy,
                    ),
                  ),
                ),
                Chip(
                  label: Text(s.t('خصم 25%', '25% off')),
                  backgroundColor: kPurple.withValues(alpha: 0.12),
                  labelStyle: const TextStyle(
                    color: kPurple,
                    fontWeight: FontWeight.bold,
                  ),
                  side: BorderSide.none,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: <Widget>[
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: kPurple,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  before,
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(details, style: const TextStyle(fontSize: 14.5, height: 1.55)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          s.t(
            'خدمات مرخصة لرواد الأعمال والمنشآت الصغيرة والمتوسطة. اختر الخدمة واطلبها، ويصلك ردنا على واتساب الأعمال.',
            'Licensed services for entrepreneurs and SMEs. Pick a service and request it; we reply on business WhatsApp.',
          ),
          style: const TextStyle(fontSize: 15, height: 1.6),
        ),
        SectionTitle(s.t('الخدمات', 'Services')),
        for (int i = 0; i < kServices.length; i++)
          ServiceCard(
            s: s,
            service: kServices[i],
            highlighted: i == 0,
            onRequest: () => i == 0 ? goTo(2) : goToRequest(i),
          ),
        SectionTitle(s.t('عروض تطوير التطبيقات عبر مزايا (منشآت)', 'App offers via Mazaya (Monshaat)')),
        _offerCard(
          context,
          name: s.t('باقة الانطلاقة — MVP', 'Launch package — MVP'),
          price: s.t('9,750 ر.س', 'SAR 9,750'),
          before: s.t('بدل 13,000 ر.س', 'was SAR 13,000'),
          details: s.t(
            'تطبيق Flutter لمنصة واحدة (iOS + Android) مع لوحة تحكم.',
            'Flutter app for one platform (iOS + Android) with a dashboard.',
          ),
        ),
        _offerCard(
          context,
          name: s.t('باقة النمو — تطبيق أعمال', 'Growth package — business app'),
          price: s.t('22,500 ر.س', 'SAR 22,500'),
          before: s.t('بدل 30,000 ر.س', 'was SAR 30,000'),
          details: s.t(
            'تطبيق جوال + ويب مع لوحة تحكم وربط واحد (تكامل).',
            'Mobile + web app with a dashboard and one integration.',
          ),
        ),
        FilledButton.icon(
          onPressed: () => openUri(context, Uri.parse(kMazayaUrl)),
          icon: const Icon(Icons.open_in_new),
          label: Text(s.t('افتح عرض مزايا', 'Open the Mazaya offer')),
        ),
        const SizedBox(height: 8),
        Text(
          s.t(
            'الأسعار والشروط كما هي معروضة في صفحة مزايا، وقد تتغير من المنصة.',
            'Prices and terms are as shown on the Mazaya page and may change there.',
          ),
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Shared form helpers
// ---------------------------------------------------------------------------
String? requiredField(S s, String? value) {
  if (value == null || value.trim().isEmpty) {
    return s.t('هذا الحقل مطلوب', 'This field is required');
  }
  return null;
}

InputDecoration fieldDecoration(String label, IconData icon) {
  return InputDecoration(labelText: label, prefixIcon: Icon(icon));
}

// ---------------------------------------------------------------------------
// 3) Property management page: owners + tenants (forms only)
// ---------------------------------------------------------------------------
class PropertyPage extends StatefulWidget {
  final S s;
  const PropertyPage({super.key, required this.s});

  @override
  State<PropertyPage> createState() => _PropertyPageState();
}

class _PropertyPageState extends State<PropertyPage> {
  final GlobalKey<FormState> _ownerForm = GlobalKey<FormState>();
  final GlobalKey<FormState> _tenantForm = GlobalKey<FormState>();

  final TextEditingController _ownerName = TextEditingController();
  final TextEditingController _ownerPhone = TextEditingController();
  final TextEditingController _ownerCity = TextEditingController();
  final TextEditingController _ownerUnits = TextEditingController();
  int _propertyType = 0;

  final TextEditingController _tenantName = TextEditingController();
  final TextEditingController _tenantPhone = TextEditingController();
  final TextEditingController _tenantPlace = TextEditingController();
  final TextEditingController _tenantDetails = TextEditingController();
  int _tenantRequestType = 0; // 0 = maintenance, 1 = rent inquiry

  @override
  void dispose() {
    _ownerName.dispose();
    _ownerPhone.dispose();
    _ownerCity.dispose();
    _ownerUnits.dispose();
    _tenantName.dispose();
    _tenantPhone.dispose();
    _tenantPlace.dispose();
    _tenantDetails.dispose();
    super.dispose();
  }

  List<String> get _propertyTypes => <String>[
        widget.s.t('عمارة سكنية', 'Residential building'),
        widget.s.t('عمارة تجارية / محلات', 'Commercial building / shops'),
        widget.s.t('مختلط (سكني وتجاري)', 'Mixed use'),
        widget.s.t('أخرى', 'Other'),
      ];

  void _sendOwnerRequest() {
    if (!_ownerForm.currentState!.validate()) return;
    final S s = widget.s;
    final String message = <String>[
      s.t('طلب عرض إدارة أملاك — تطبيق Vertex', 'Property management quote request — Vertex app'),
      '${s.t('الاسم', 'Name')}: ${_ownerName.text.trim()}',
      '${s.t('الجوال', 'Mobile')}: ${_ownerPhone.text.trim()}',
      '${s.t('المدينة', 'City')}: ${_ownerCity.text.trim()}',
      '${s.t('عدد الوحدات', 'Units')}: ${_ownerUnits.text.trim()}',
      '${s.t('نوع العقار', 'Property type')}: ${_propertyTypes[_propertyType]}',
    ].join('\n');
    openUri(context, whatsAppUri(message));
  }

  void _sendTenantRequest() {
    if (!_tenantForm.currentState!.validate()) return;
    final S s = widget.s;
    final String kind = _tenantRequestType == 0
        ? s.t('طلب صيانة', 'Maintenance request')
        : s.t('استفسار إيجار', 'Rent inquiry');
    final String message = <String>[
      '$kind — ${s.t('تطبيق Vertex', 'Vertex app')}',
      '${s.t('الاسم', 'Name')}: ${_tenantName.text.trim()}',
      '${s.t('الجوال', 'Mobile')}: ${_tenantPhone.text.trim()}',
      '${s.t('العمارة / الوحدة', 'Building / unit')}: ${_tenantPlace.text.trim()}',
      '${s.t('التفاصيل', 'Details')}: ${_tenantDetails.text.trim()}',
    ].join('\n');
    openUri(context, whatsAppUri(message));
  }

  Widget _benefit(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(Icons.check_circle, color: kPurple, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 15, height: 1.5)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final S s = widget.s;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          s.t(
            'ندير الأملاك في الدمام والخبر والظهران حضوريًا، وعن بعد في باقي مدن المملكة.',
            'We manage properties in Dammam, Khobar and Dhahran in person, and remotely across Saudi Arabia.',
          ),
          style: const TextStyle(fontSize: 15.5, height: 1.6),
        ),
        SectionTitle(s.t('للمُلّاك: وش تشمل الإدارة؟', 'For owners: what is included?')),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: <Widget>[
                _benefit(s.t('تحصيل إيجارات منظم ومتابعة المتأخرات', 'Organised rent collection and arrears follow-up')),
                _benefit(s.t('تذكيرات للمستأجرين قبل الاستحقاق', 'Tenant reminders before due dates')),
                _benefit(s.t('متابعة فواتير الماء والكهرباء', 'Water and electricity bill follow-up')),
                _benefit(s.t('تسويق الوحدات الشاغرة وتأجيرها', 'Marketing and leasing vacant units')),
                _benefit(s.t('تقرير شهري واضح للمالك', 'A clear monthly report for the owner')),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Card(
          color: kPurple.withValues(alpha: 0.06),
          child: ListTile(
            leading: const Icon(Icons.info_outline, color: kPurple),
            title: Text(s.t('مثال توضيحي فقط', 'Illustrative example only')),
            subtitle: Text(
              s.t(
                'مثال: تقرير شهري يوضح الإيجارات المحصلة والشواغر والمصروفات. لا توجد أي بيانات حقيقية داخل التطبيق.',
                'Example: a monthly report showing collected rent, vacancies and expenses. The app contains no real tenant data.',
              ),
            ),
          ),
        ),
        SectionTitle(s.t('أنا مالك — اطلب عرض إدارة', 'I am an owner — request a quote')),
        Form(
          key: _ownerForm,
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _ownerName,
                decoration: fieldDecoration(s.t('الاسم', 'Name'), Icons.person),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ownerPhone,
                keyboardType: TextInputType.phone,
                decoration: fieldDecoration(s.t('رقم الجوال', 'Mobile number'), Icons.phone),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ownerCity,
                decoration: fieldDecoration(
                  s.t('المدينة (مثال: الدمام)', 'City (e.g. Dammam)'),
                  Icons.location_city,
                ),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ownerUnits,
                keyboardType: TextInputType.number,
                decoration: fieldDecoration(s.t('عدد الوحدات', 'Number of units'), Icons.door_front_door),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _propertyType,
                decoration: fieldDecoration(s.t('نوع العقار', 'Property type'), Icons.apartment),
                items: <DropdownMenuItem<int>>[
                  for (int i = 0; i < _propertyTypes.length; i++)
                    DropdownMenuItem<int>(value: i, child: Text(_propertyTypes[i])),
                ],
                onChanged: (int? v) => setState(() => _propertyType = v ?? 0),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _sendOwnerRequest,
                  icon: const Icon(Icons.chat),
                  label: Text(s.t('أرسل الطلب واتساب', 'Send via WhatsApp')),
                ),
              ),
            ],
          ),
        ),
        SectionTitle(s.t('للمستأجرين: صيانة أو استفسار إيجار', 'For tenants: maintenance or rent inquiry')),
        Wrap(
          spacing: 10,
          children: <Widget>[
            ChoiceChip(
              label: Text(s.t('طلب صيانة', 'Maintenance request')),
              selected: _tenantRequestType == 0,
              onSelected: (_) => setState(() => _tenantRequestType = 0),
            ),
            ChoiceChip(
              label: Text(s.t('استفسار إيجار', 'Rent inquiry')),
              selected: _tenantRequestType == 1,
              onSelected: (_) => setState(() => _tenantRequestType = 1),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Form(
          key: _tenantForm,
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _tenantName,
                decoration: fieldDecoration(s.t('الاسم', 'Name'), Icons.person),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tenantPhone,
                keyboardType: TextInputType.phone,
                decoration: fieldDecoration(s.t('رقم الجوال', 'Mobile number'), Icons.phone),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tenantPlace,
                decoration: fieldDecoration(
                  s.t('العمارة / رقم الوحدة', 'Building / unit number'),
                  Icons.home,
                ),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tenantDetails,
                maxLines: 4,
                decoration: fieldDecoration(
                  _tenantRequestType == 0
                      ? s.t('وصف العطل أو الصيانة المطلوبة', 'Describe the fault or maintenance needed')
                      : s.t('استفسارك عن الإيجار', 'Your rent question'),
                  Icons.notes,
                ),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _sendTenantRequest,
                  icon: const Icon(Icons.chat),
                  label: Text(s.t('أرسل الطلب واتساب', 'Send via WhatsApp')),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 4) Request a service page
// ---------------------------------------------------------------------------
class RequestPage extends StatefulWidget {
  final S s;
  final int initialService;
  const RequestPage({super.key, required this.s, required this.initialService});

  @override
  State<RequestPage> createState() => _RequestPageState();
}

class _RequestPageState extends State<RequestPage> {
  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _details = TextEditingController();
  late int _serviceIndex;

  @override
  void initState() {
    super.initState();
    _serviceIndex =
        widget.initialService.clamp(0, kServices.length - 1).toInt();
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _details.dispose();
    super.dispose();
  }

  String _buildMessage() {
    final S s = widget.s;
    return <String>[
      s.t('طلب خدمة — تطبيق Vertex', 'Service request — Vertex app'),
      '${s.t('الخدمة', 'Service')}: ${kServices[_serviceIndex].title(s)}',
      '${s.t('الاسم', 'Name')}: ${_name.text.trim()}',
      '${s.t('الجوال', 'Mobile')}: ${_phone.text.trim()}',
      '${s.t('التفاصيل', 'Details')}: ${_details.text.trim()}',
    ].join('\n');
  }

  void _sendWhatsApp() {
    if (!_form.currentState!.validate()) return;
    openUri(context, whatsAppUri(_buildMessage()));
  }

  void _sendEmail() {
    if (!_form.currentState!.validate()) return;
    final S s = widget.s;
    openUri(
      context,
      emailUri(
        '${s.t('طلب خدمة', 'Service request')}: ${kServices[_serviceIndex].title(s)}',
        _buildMessage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final S s = widget.s;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          s.t(
            'عبّي النموذج وبيفتح لك واتساب برسالة جاهزة على رقم الأعمال، أو أرسله بالإيميل.',
            'Fill in the form and WhatsApp will open with a ready message to our business number, or send it by email.',
          ),
          style: const TextStyle(fontSize: 15.5, height: 1.6),
        ),
        const SizedBox(height: 18),
        Form(
          key: _form,
          child: Column(
            children: <Widget>[
              TextFormField(
                controller: _name,
                decoration: fieldDecoration(s.t('الاسم', 'Name'), Icons.person),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: fieldDecoration(s.t('رقم الجوال', 'Mobile number'), Icons.phone),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _serviceIndex,
                decoration: fieldDecoration(s.t('نوع الخدمة', 'Service type'), Icons.business_center),
                items: <DropdownMenuItem<int>>[
                  for (int i = 0; i < kServices.length; i++)
                    DropdownMenuItem<int>(value: i, child: Text(kServices[i].title(s))),
                ],
                onChanged: (int? v) => setState(() => _serviceIndex = v ?? 0),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _details,
                maxLines: 5,
                decoration: fieldDecoration(
                  s.t('تفاصيل طلبك', 'Details of your request'),
                  Icons.notes,
                ),
                validator: (String? v) => requiredField(s, v),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _sendWhatsApp,
                  icon: const Icon(Icons.chat),
                  label: Text(
                    s.t(
                      'أرسل واتساب $kBusinessWhatsAppDisplay',
                      'Send via WhatsApp $kBusinessWhatsAppDisplay',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _sendEmail,
                  icon: const Icon(Icons.email_outlined),
                  label: Text(s.t('أرسل بالإيميل', 'Send by email')),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// 5) Contact page
// ---------------------------------------------------------------------------
class ContactPage extends StatelessWidget {
  final S s;
  const ContactPage({super.key, required this.s});

  Widget _tile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    VoidCallback? onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: kNavy,
          foregroundColor: Colors.white,
          child: Icon(icon),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: onTap == null ? null : const Icon(Icons.open_in_new, size: 18),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: <Widget>[
        Text(
          s.t(
            'يسعدنا خدمتك. تواصل معنا واتساب أو إيميل، ونرد عليك في أوقات العمل.',
            'We are happy to help. Contact us on WhatsApp or email and we will reply during working hours.',
          ),
          style: const TextStyle(fontSize: 15.5, height: 1.6),
        ),
        const SizedBox(height: 18),
        _tile(
          context,
          icon: Icons.chat,
          title: s.t('واتساب الأعمال', 'Business WhatsApp'),
          subtitle: kBusinessWhatsAppDisplay,
          onTap: () => openUri(
            context,
            whatsAppUri(
              s.t(
                'السلام عليكم، أبغى أستفسر عن خدماتكم.',
                'Hello, I would like to ask about your services.',
              ),
            ),
          ),
        ),
        _tile(
          context,
          icon: Icons.email_outlined,
          title: s.t('الإيميل', 'Email'),
          subtitle: kBusinessEmail,
          onTap: () => openUri(
            context,
            emailUri(s.t('استفسار — تطبيق Vertex', 'Inquiry — Vertex app'), ''),
          ),
        ),
        _tile(
          context,
          icon: Icons.language,
          title: s.t('الموقع الإلكتروني', 'Website'),
          subtitle: 'vrtxprint.com',
          onTap: () => openUri(context, Uri.parse(kWebsite)),
        ),
        _tile(
          context,
          icon: Icons.location_on_outlined,
          title: s.t('الموقع', 'Location'),
          subtitle: s.t(
            'الدمام — ونخدم الخبر والظهران حضوريًا، وباقي المملكة عن بعد',
            'Dammam — serving Khobar and Dhahran in person, and the rest of Saudi Arabia remotely',
          ),
        ),
        SectionTitle(s.t('التراخيص', 'Licences')),
        _tile(
          context,
          icon: Icons.verified_outlined,
          title: s.t('الوساطة والتسويق العقاري', 'Real-estate brokerage'),
          subtitle: s.t('رخصة فال 1200008132', 'FAL licence 1200008132'),
        ),
        _tile(
          context,
          icon: Icons.account_balance_wallet_outlined,
          title: s.t('الاستشارات المالية', 'Financial consulting'),
          subtitle: s.t('ترخيص 15484', 'Licence 15484'),
        ),
        const SizedBox(height: 8),
        Text(
          s.t(
            'مؤسسة فيرتكس برينتينغ — إدارة أملاك وخدمات أعمال مرخصة.',
            'Vertex Printing — property management and licensed business services.',
          ),
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
