import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:url_launcher/url_launcher.dart';

// ======================= DATA (yahan se sab edit karo) =======================
const kPhoto = 'assets/images/my1.png';
const kLogo = 'assets/images/logo.png';
const kFirst = 'Anurag';
const kRest = 'Pratap Singh';
const kName = '$kFirst $kRest';
const kLocation = 'Haridwar, Uttarakhand';
const kTagline = 'Born in Fatehpur. Living in Haridwar. Building a life bigger than my dreams, one disciplined day at a time.';

const kWhatsapp = 'https://wa.me/919807237945?text=Hi%20Anurag%2C%20I%20found%20you%20through%20your%20page';
const kX = 'https://x.com/anuragprata9807';
const kEmail = 'mailto:anuragsingh9807@gmail.com';

const quote = 'Discipline, patience and a little bit of style.';
const story =
    'Born and raised in Fatehpur, Uttar Pradesh, I moved to Haridwar chasing bigger dreams. Charts by day, cars and horses in my heart, and a loyal pit bull by my side. This page is a window into the life I am building.';

// (icon, label, subtitle, gallery category)
const interests = <(IconData, String, String, String)>[
  (Icons.candlestick_chart_rounded, 'Trading', 'Charts & patience', 'Trading'),
  (Icons.directions_car_rounded, 'Cars', 'Horsepower dreams', 'Cars'),
  (Icons.cruelty_free_rounded, 'Horses', 'Grace and power', 'Horses'),
  (Icons.pets_rounded, 'Pit Bulls', 'Pure loyalty', 'Pitbull'),
];

// (period, title, subtitle)
const journey = <(String, String, String)>[
  ('Where it began', 'Fatehpur, Uttar Pradesh', 'Roots, values and the first dreams'),
  ('2018 – 2022', 'Kanpur', 'College years and a lot of growing up'),
  ('Today', 'Haridwar, Uttarakhand', 'Building the life I always imagined'),
];

// ---------- GALLERY: real HD network photos ----------
String _px(int id) => 'https://images.pexels.com/photos/$id/pexels-photo-$id.jpeg?auto=compress&cs=tinysrgb&w=1200';
String _un(String id) => 'https://images.unsplash.com/photo-$id?fm=jpg&q=80&w=1200&auto=format&fit=crop';

// (url, category, title, caption)
final gallery = <(String, String, String, String)>[
  (_un('1760689040816-a3b4a1d53ce6'), 'Cars', 'Pure Horsepower', 'Some dreams come with a roar.'),
  (_px(1396132), 'Home', 'Home, Lit Up', 'Where the hustle rests and dreams recharge.'),
  (_un('1744782211816-c5224434614f'), 'Trading', 'The Trading Desk', 'Patience pays. Price action never lies.'),
  (_un('1654609346025-5b50ec12324d'), 'Horses', 'Royal Spirit', 'Grace, power and freedom in one heartbeat.'),
  (_un('1559096996-540df6c31ae1'), 'Pitbull', 'Loyalty Level: Pit Bull', 'Strong outside, pure love inside.'),
  (_un('1770884569997-fb5dc74db82e'), 'Cars', 'Future Garage', 'Today a vision. Tomorrow a reality.'),
  (_px(106399), 'Home', 'Dusk at Home', 'Every glowing window is a promise.'),
  (_un('1768055104929-cf2317674a80'), 'Trading', 'Charts & Conviction', 'Screens on, emotions off.'),
  (_un('1553284965-5dd8352ff1bd'), 'Horses', 'Wild & Free', 'Run like nobody is watching.'),
  (_un('1627149027235-8653e3dda926'), 'Pitbull', 'Born Fearless', 'Small paws today, big heart forever.'),
];

const cats = <(String, String)>[
  ('All', 'All'),
  ('Home', 'Home'),
  ('Trading', 'Trading'),
  ('Cars', 'Cars'),
  ('Horses', 'Horses'),
  ('Pitbull', 'Pit Bulls'),
];

const navItems = <(IconData, String)>[
  (Icons.home_rounded, 'Home'),
  (Icons.person_rounded, 'About'),
  (Icons.photo_library_rounded, 'Gallery'),
  (Icons.mail_rounded, 'Contact'),
];

// ============================ THEME ============================
final dark = ValueNotifier<bool>(true);

class C {
  static bool get d => dark.value;
  static Color get bg => d ? const Color(0xFF07080C) : const Color(0xFFF5F6FB);
  static Color get card => d ? const Color(0xFF10121A) : Colors.white;
  static Color get card2 => d ? const Color(0xFF181B26) : const Color(0xFFECEEF7);
  static Color get ink => d ? const Color(0xFFF4F5F9) : const Color(0xFF0E1220);
  static Color get mut => d ? const Color(0xFF8E94A7) : const Color(0xFF5F667A);
  static Color get line => d ? Colors.white.withValues(alpha: .08) : Colors.black.withValues(alpha: .07);
  static const a1 = Color(0xFF6366F1);
  static const a2 = Color(0xFFA855F7);
  static const orange = Color(0xFFFF7A18);
  static const amber = Color(0xFFFFB347);
  static const green = Color(0xFF22C55E);
  static const grad = LinearGradient(colors: [a1, a2], begin: Alignment.topLeft, end: Alignment.bottomRight);
  static const warm = LinearGradient(colors: [orange, amber], begin: Alignment.topLeft, end: Alignment.bottomRight);
}

TextStyle ts(double s, {FontWeight w = FontWeight.w400, Color? c, double h = 1.4, double ls = 0}) =>
    TextStyle(fontSize: s, fontWeight: w, color: c ?? C.ink, height: h, letterSpacing: ls);

Widget gtxt(String s, double size, {Gradient g = C.warm, FontWeight w = FontWeight.w900, double h = 1.05}) => ShaderMask(
  blendMode: BlendMode.srcIn,
  shaderCallback: (r) => g.createShader(r),
  child: Text(s, style: ts(size, w: w, c: Colors.white, h: h)),
);

Future<void> go(String url) async {
  try {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  } catch (_) {}
}

bool isWide(BuildContext c) => MediaQuery.sizeOf(c).width >= 900;

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: dark,
    builder: (_, d, __) => MaterialApp(
      title: kName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: d ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: C.bg,
        colorScheme: ColorScheme.fromSeed(seedColor: C.a1, brightness: d ? Brightness.dark : Brightness.light),
      ),
      home: const Home(),
    ),
  );
}

// ============================ SMALL PARTS ============================
class Tap extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  const Tap({super.key, required this.child, this.onTap});
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
    child: GestureDetector(behavior: HitTestBehavior.opaque, onTap: onTap, child: child),
  );
}

class Card2 extends StatefulWidget {
  final Widget child;
  final EdgeInsets padding;
  final double radius;
  final VoidCallback? onTap;
  final Gradient? gradient;
  const Card2({super.key, required this.child, this.padding = const EdgeInsets.all(20), this.radius = 24, this.onTap, this.gradient});
  @override
  State<Card2> createState() => _Card2State();
}

class _Card2State extends State<Card2> {
  bool hover = false;
  @override
  Widget build(BuildContext context) {
    final tappable = widget.onTap != null;
    return MouseRegion(
      cursor: tappable ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.gradient == null ? C.card : null,
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(widget.radius),
            border: Border.all(color: hover && tappable ? C.orange.withValues(alpha: .8) : C.line),
            boxShadow: C.d ? null : [BoxShadow(color: Colors.black.withValues(alpha: .05), blurRadius: 24, offset: const Offset(0, 8))],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

Widget netImg(String url, {BoxFit fit = BoxFit.cover}) => Image.network(
  url,
  fit: fit,
  loadingBuilder: (_, child, p) => p == null
      ? child
      : Container(
    color: C.card2,
    alignment: Alignment.center,
    child: const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: C.orange)),
  ),
  errorBuilder: (_, __, ___) => Container(
    color: C.card2,
    alignment: Alignment.center,
    child: Icon(Icons.broken_image_outlined, color: C.mut, size: 34),
  ),
);

// style: 0 orange CTA, 1 outline, 2 white, 3 ghost-on-gradient
Widget btn(IconData i, String t, String url, {int style = 1, bool full = false}) {
  final fg = style == 0 || style == 3 ? Colors.white : (style == 2 ? C.a1 : C.ink);
  return Tap(
    onTap: () => go(url),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        gradient: style == 0 ? C.warm : null,
        color: style == 1 ? C.card : (style == 2 ? Colors.white : (style == 3 ? Colors.white.withValues(alpha: .16) : null)),
        borderRadius: BorderRadius.circular(14),
        border: style == 1 || style == 3 ? Border.all(color: style == 3 ? Colors.white.withValues(alpha: .35) : C.line) : null,
        boxShadow: style == 0 ? [BoxShadow(color: C.orange.withValues(alpha: .40), blurRadius: 22, offset: const Offset(0, 8))] : null,
      ),
      child: Row(
        mainAxisSize: full ? MainAxisSize.max : MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(i, size: 18, color: fg),
          const SizedBox(width: 8),
          Text(t, style: ts(14, w: FontWeight.w700, c: fg)),
        ],
      ),
    ),
  );
}

Widget glass(IconData i, String t, {Color? iconColor}) => ClipRRect(
  borderRadius: BorderRadius.circular(30),
  child: BackdropFilter(
    filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: .38),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: .25)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(i, size: 14, color: iconColor ?? Colors.white),
        const SizedBox(width: 6),
        Text(t, style: ts(12, w: FontWeight.w700, c: Colors.white)),
      ]),
    ),
  ),
);

Widget logo(double size) => ClipRRect(
  borderRadius: BorderRadius.circular(size * .28),
  child: Image.asset(
    kLogo,
    width: size,
    height: size,
    fit: BoxFit.cover,
    errorBuilder: (_, __, ___) => Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(gradient: C.grad),
      child: Text('AP', style: ts(size * .36, w: FontWeight.w900, c: Colors.white)),
    ),
  ),
);

Widget eyebrow(String t) => Row(mainAxisSize: MainAxisSize.min, children: [
  Container(width: 22, height: 3, decoration: BoxDecoration(gradient: C.warm, borderRadius: BorderRadius.circular(3))),
  const SizedBox(width: 10),
  Text(t.toUpperCase(), style: ts(11, w: FontWeight.w800, c: C.orange, ls: 2.5)),
]);

// ============================ PAGE ============================
class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final sc = ScrollController();
  final keys = List.generate(4, (_) => GlobalKey());
  int active = 0;
  String cat = 'All';

  @override
  void initState() {
    super.initState();
    sc.addListener(_onScroll);
  }

  @override
  void dispose() {
    sc.dispose();
    super.dispose();
  }

  double get barH => MediaQuery.paddingOf(context).top + 58;

  void _onScroll() {
    var a = 0;
    final h = barH + MediaQuery.sizeOf(context).height * .35;
    for (var i = 0; i < keys.length; i++) {
      final ro = keys[i].currentContext?.findRenderObject();
      if (ro is RenderBox && ro.attached && ro.localToGlobal(Offset.zero).dy < h) a = i;
    }
    if (a != active) setState(() => active = a);
  }

  void jump(int i) {
    final ro = keys[i].currentContext?.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !sc.hasClients) return;
    final vp = RenderAbstractViewport.of(ro);
    final target = vp.getOffsetToReveal(ro, 0).offset - barH - 12;
    setState(() => active = i);
    sc.animateTo(
      target.clamp(0.0, sc.position.maxScrollExtent),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOutCubic,
    );
  }

  void openViewer(int i) => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PhotoViewer(start: i)));

  // ---------- top & bottom bars ----------
  Widget themeBtn() => Tap(
    onTap: () => dark.value = !dark.value,
    child: Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(shape: BoxShape.circle, color: C.card2),
      child: Icon(C.d ? Icons.light_mode_rounded : Icons.dark_mode_rounded, size: 17, color: C.d ? C.amber : C.ink),
    ),
  );

  Widget topBar(bool w) => Positioned(
    top: 0,
    left: 0,
    right: 0,
    child: ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
        child: Container(
          decoration: BoxDecoration(color: C.bg.withValues(alpha: .78), border: Border(bottom: BorderSide(color: C.line))),
          child: SafeArea(
            bottom: false,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: w ? 32 : 20, vertical: 10),
                  child: Row(children: [
                    logo(38),
                    if (active != 0) ...[
                      const SizedBox(width: 10),
                      Flexible(child: Text(kName, overflow: TextOverflow.ellipsis, style: ts(14, w: FontWeight.w800))),
                    ],
                    if (active == 0) const Spacer() else if (!w) const Spacer(),
                    if (w) ...[
                      if (active != 0) const Spacer(),
                      for (var i = 0; i < navItems.length; i++)
                        Tap(
                          onTap: () => jump(i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 4),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                            decoration: BoxDecoration(
                              color: active == i ? C.card2 : Colors.transparent,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(navItems[i].$2, style: ts(13, w: FontWeight.w700, c: active == i ? C.ink : C.mut)),
                          ),
                        ),
                      const SizedBox(width: 10),
                    ],
                    themeBtn(),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Widget bottomNav() => Positioned(
    left: 0,
    right: 0,
    bottom: 0,
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: C.d ? Colors.white.withValues(alpha: .09) : Colors.white.withValues(alpha: .88),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: C.d ? Colors.white.withValues(alpha: .18) : Colors.black.withValues(alpha: .08)),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  for (var i = 0; i < navItems.length; i++)
                    Tap(
                      onTap: () => jump(i),
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: active == i ? 18 : 16, vertical: 12),
                        decoration: BoxDecoration(
                          gradient: active == i ? C.warm : null,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(navItems[i].$1, size: 20, color: active == i ? Colors.white : C.ink),
                          if (active == i) ...[
                            const SizedBox(width: 7),
                            Text(navItems[i].$2, style: ts(12.5, w: FontWeight.w700, c: Colors.white)),
                          ],
                        ]),
                      ),
                    ),
                ]),
              ),
            ),
          ),
        ),
      ),
    ),
  );

  // ---------- hero ----------
  Widget heroPhoto() => Image.asset(
    kPhoto,
    fit: BoxFit.cover,
    alignment: Alignment.topCenter,
    errorBuilder: (_, __, ___) => Container(
      decoration: const BoxDecoration(gradient: C.grad),
      alignment: Alignment.center,
      child: Text('AP', style: ts(72, w: FontWeight.w900, c: Colors.white)),
    ),
  );

  // WEB
  Widget photoCard() => ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 460),
    child: AspectRatio(
      aspectRatio: 4 / 5,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(36),
          boxShadow: [BoxShadow(color: C.a1.withValues(alpha: C.d ? .35 : .25), blurRadius: 60, offset: const Offset(0, 24))],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(36),
          child: Stack(fit: StackFit.expand, children: [
            heroPhoto(),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.center,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withValues(alpha: .6)],
                ),
              ),
            ),
            Positioned(top: 16, left: 16, child: glass(Icons.candlestick_chart_rounded, 'Trader', iconColor: C.amber)),
            Positioned(bottom: 16, left: 16, child: glass(Icons.location_on_rounded, kLocation, iconColor: C.amber)),
          ]),
        ),
      ),
    ),
  );

  Widget heroText(double width) {
    final size = width >= 1100 ? 56.0 : 46.0;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
        padding: const EdgeInsets.fromLTRB(10, 7, 14, 7),
        decoration: BoxDecoration(color: C.card, borderRadius: BorderRadius.circular(30), border: Border.all(color: C.line)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: C.green)),
          const SizedBox(width: 8),
          Text('Based in $kLocation', style: ts(12, w: FontWeight.w700, c: C.mut)),
        ]),
      ),
      const SizedBox(height: 22),
      Text('Hi, I’m', style: ts(20, w: FontWeight.w600, c: C.mut)),
      gtxt(kFirst, size),
      Text(kRest, style: ts(size, w: FontWeight.w900, h: 1.05)),
      const SizedBox(height: 20),
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Text(kTagline, style: ts(15, c: C.mut, h: 1.65)),
      ),
      const SizedBox(height: 24),
      Wrap(spacing: 10, runSpacing: 10, children: [
        btn(Icons.chat_rounded, 'WhatsApp', kWhatsapp, style: 0),
        btn(Icons.mail_outline_rounded, 'Email me', kEmail),
        btn(Icons.alternate_email, 'X', kX),
      ]),
    ]);
  }

  // MOBILE: name sits on the photo
  Widget mobileHero() => Padding(
    padding: EdgeInsets.only(top: barH + 14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      AspectRatio(
        aspectRatio: 1 / 1.18,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            boxShadow: [BoxShadow(color: C.a1.withValues(alpha: C.d ? .35 : .22), blurRadius: 40, offset: const Offset(0, 16))],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Stack(fit: StackFit.expand, children: [
              heroPhoto(),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0, .45, 1],
                    colors: [Colors.black.withValues(alpha: .12), Colors.transparent, Colors.black.withValues(alpha: .9)],
                  ),
                ),
              ),
              Positioned(top: 14, left: 14, child: glass(Icons.location_on_rounded, kLocation, iconColor: C.amber)),
              Positioned(
                left: 18,
                right: 18,
                bottom: 20,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Text('Hi, I’m', style: ts(14, w: FontWeight.w600, c: Colors.white70)),
                  gtxt(kFirst, 38),
                  Text(kRest, style: ts(38, w: FontWeight.w900, c: Colors.white, h: 1.05)),
                ]),
              ),
            ]),
          ),
        ),
      ),
      const SizedBox(height: 18),
      Text(kTagline, style: ts(14, c: C.mut, h: 1.65)),
      const SizedBox(height: 18),
      btn(Icons.chat_rounded, 'Message on WhatsApp', kWhatsapp, style: 0, full: true),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: btn(Icons.mail_outline_rounded, 'Email', kEmail, full: true)),
        const SizedBox(width: 10),
        Expanded(child: btn(Icons.alternate_email, 'X', kX, full: true)),
      ]),
    ]),
  );

  Widget hero(bool w, double width) {
    if (!w) return mobileHero();
    return Padding(
      padding: const EdgeInsets.only(top: 130, bottom: 24),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(flex: 11, child: heroText(width)),
        const SizedBox(width: 56),
        Expanded(flex: 9, child: Align(alignment: Alignment.centerRight, child: photoCard())),
      ]),
    );
  }

  // ---------- about ----------
  Widget storyCard(bool w) => Card2(
    padding: EdgeInsets.all(w ? 32 : 20),
    radius: w ? 28 : 24,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      eyebrow('My story'),
      const SizedBox(height: 16),
      Text('“$quote”', style: ts(w ? 26 : 21, w: FontWeight.w800, h: 1.25)),
      const SizedBox(height: 14),
      Text(story, style: ts(w ? 15 : 14, c: C.mut, h: 1.75)),
    ]),
  );

  Widget journeyCard(bool w) => Card2(
    padding: EdgeInsets.all(w ? 32 : 20),
    radius: w ? 28 : 24,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      eyebrow('Journey'),
      const SizedBox(height: 18),
      for (var i = 0; i < journey.length; i++)
        IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Column(children: [
              Container(width: 12, height: 12, decoration: const BoxDecoration(shape: BoxShape.circle, gradient: C.warm)),
              if (i < journey.length - 1) Expanded(child: Container(width: 2, color: C.line)),
            ]),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: i < journey.length - 1 ? 22 : 0),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(journey[i].$1.toUpperCase(), style: ts(10.5, w: FontWeight.w800, c: C.orange, ls: 1.5)),
                  const SizedBox(height: 3),
                  Text(journey[i].$2, style: ts(15.5, w: FontWeight.w800)),
                  Text(journey[i].$3, style: ts(13, c: C.mut)),
                ]),
              ),
            ),
          ]),
        ),
    ]),
  );

  Widget interestTile(int idx) {
    final it = interests[idx];
    final warm = idx.isOdd;
    return Card2(
      padding: const EdgeInsets.all(16),
      radius: 22,
      onTap: () {
        setState(() => cat = it.$4);
        jump(2);
      },
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(gradient: warm ? C.warm : C.grad, borderRadius: BorderRadius.circular(13)),
          child: Icon(it.$1, color: Colors.white, size: 21),
        ),
        const SizedBox(height: 14),
        Text(it.$2, style: ts(15, w: FontWeight.w800)),
        const SizedBox(height: 2),
        Text(it.$3, style: ts(12.5, c: C.mut)),
      ]),
    );
  }

  Widget interestGrid(int cols) => LayoutBuilder(builder: (_, box) {
    const gap = 12.0;
    final wd = (box.maxWidth - gap * (cols - 1)) / cols;
    return Wrap(spacing: gap, runSpacing: gap, children: [
      for (var i = 0; i < interests.length; i++) SizedBox(width: wd, child: interestTile(i)),
    ]);
  });

  Widget about(bool w) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    if (w)
      IntrinsicHeight(
        child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Expanded(flex: 6, child: storyCard(true)),
          const SizedBox(width: 16),
          Expanded(flex: 5, child: journeyCard(true)),
        ]),
      )
    else ...[
      storyCard(false),
      const SizedBox(height: 12),
      journeyCard(false),
    ],
    SizedBox(height: w ? 16 : 12),
    interestGrid(w ? 4 : 2),
  ]);

  // ---------- gallery ----------
  Widget filterChips(bool w) => SizedBox(
    height: 40,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      itemCount: cats.length,
      separatorBuilder: (_, __) => const SizedBox(width: 8),
      itemBuilder: (_, i) {
        final on = cat == cats[i].$1;
        return Tap(
          onTap: () => setState(() => cat = cats[i].$1),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              gradient: on ? C.warm : null,
              color: on ? null : C.card,
              borderRadius: BorderRadius.circular(30),
              border: on ? null : Border.all(color: C.line),
            ),
            child: Text(cats[i].$2, style: ts(13, w: FontWeight.w700, c: on ? Colors.white : C.mut)),
          ),
        );
      },
    ),
  );

  Widget tile(int i, double ratio, bool w) {
    final g = gallery[i];
    return Padding(
      key: ValueKey(i),
      padding: EdgeInsets.only(bottom: w ? 14 : 12),
      child: Tap(
        onTap: () => openViewer(i),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(w ? 24 : 20),
          child: AspectRatio(
            aspectRatio: ratio,
            child: Stack(fit: StackFit.expand, children: [
              netImg(g.$1),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withValues(alpha: .8)],
                  ),
                ),
              ),
              if (w) Positioned(top: 12, left: 12, child: glass(Icons.sell_rounded, g.$2 == 'Pitbull' ? 'Pit Bull' : g.$2, iconColor: C.amber)),
              Positioned(
                left: w ? 16 : 12,
                right: w ? 16 : 12,
                bottom: w ? 14 : 12,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  if (!w)
                    Text((g.$2 == 'Pitbull' ? 'Pit Bull' : g.$2).toUpperCase(), style: ts(9.5, w: FontWeight.w800, c: C.amber, ls: 1.2)),
                  if (!w) const SizedBox(height: 2),
                  Text(g.$3, maxLines: 2, overflow: TextOverflow.ellipsis, style: ts(w ? 15 : 13, w: FontWeight.w800, c: Colors.white, h: 1.2)),
                  if (w) ...[
                    const SizedBox(height: 3),
                    Text(g.$4, maxLines: 2, overflow: TextOverflow.ellipsis, style: ts(12, c: Colors.white70, h: 1.4)),
                  ],
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget masonry(bool w) {
    final list = [for (var i = 0; i < gallery.length; i++) if (cat == 'All' || gallery[i].$2 == cat) i];
    final n = w ? 3 : 2;
    const ratios = [.8, 1.0, 1.15, .9, 1.05, .85];
    final gap = w ? 14.0 : 12.0;
    final cols = List.generate(n, (_) => <Widget>[]);
    for (var k = 0; k < list.length; k++) {
      cols[k % n].add(tile(list[k], ratios[(k + (k ~/ n)) % ratios.length], w));
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      for (var c = 0; c < n; c++) ...[
        if (c > 0) SizedBox(width: gap),
        Expanded(child: Column(children: cols[c])),
      ],
    ]);
  }

  Widget galleryBlock(bool w) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    eyebrow('Gallery'),
    const SizedBox(height: 12),
    Text('Life in frames', style: ts(w ? 34 : 26, w: FontWeight.w900, h: 1.1)),
    const SizedBox(height: 6),
    Text('Tap any photo to view it full screen.', style: ts(13.5, c: C.mut)),
    const SizedBox(height: 18),
    filterChips(w),
    const SizedBox(height: 18),
    masonry(w),
  ]);

  // ---------- contact ----------
  Widget contact(bool w) => Card2(
    radius: w ? 36 : 28,
    padding: EdgeInsets.all(w ? 48 : 22),
    gradient: const LinearGradient(
      colors: [C.a1, C.a2, C.orange],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      stops: [0, .55, 1],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('LET’S CONNECT', style: ts(11, w: FontWeight.w800, c: Colors.white70, ls: 2.5)),
      const SizedBox(height: 12),
      Text('Have an idea?\nLet’s talk.', style: ts(w ? 40 : 28, w: FontWeight.w900, c: Colors.white, h: 1.12)),
      const SizedBox(height: 12),
      Text('A trade setup, a collab, or just a hello. My inbox is always open.',
          style: ts(w ? 15 : 14, c: Colors.white.withValues(alpha: .85), h: 1.6)),
      const SizedBox(height: 22),
      if (w)
        Wrap(spacing: 12, runSpacing: 12, children: [
          btn(Icons.chat_rounded, 'WhatsApp', kWhatsapp, style: 2),
          btn(Icons.mail_outline_rounded, 'Email me', kEmail, style: 3),
          btn(Icons.alternate_email, 'X', kX, style: 3),
        ])
      else ...[
        btn(Icons.chat_rounded, 'WhatsApp', kWhatsapp, style: 2, full: true),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: btn(Icons.mail_outline_rounded, 'Email', kEmail, style: 3, full: true)),
          const SizedBox(width: 10),
          Expanded(child: btn(Icons.alternate_email, 'X', kX, style: 3, full: true)),
        ]),
      ],
    ]),
  );

  Widget section(int k, double top, Widget child) => KeyedSubtree(
    key: keys[k],
    child: Padding(padding: EdgeInsets.only(top: top), child: child),
  );

  Widget footer(bool w) => Padding(
    padding: const EdgeInsets.only(top: 32),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Flexible(
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          logo(26),
          const SizedBox(width: 10),
          Flexible(child: Text('© ${DateTime.now().year} $kName', overflow: TextOverflow.ellipsis, style: ts(12, c: C.mut))),
        ]),
      ),
      if (w) Text('Made in Haridwar', style: ts(12, c: C.mut)),
    ]),
  );

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: dark,
    builder: (_, __, ___) {
      final width = MediaQuery.sizeOf(context).width;
      final w = width >= 900;
      final gap = w ? 100.0 : 48.0;
      final pad = w ? 32.0 : 20.0;
      return Scaffold(
        backgroundColor: C.bg,
        body: Stack(children: [
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(.8, -.85),
                    radius: 1.1,
                    colors: [C.a1.withValues(alpha: C.d ? .20 : .12), Colors.transparent],
                  ),
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: const Alignment(-.9, .9),
                    radius: 1.0,
                    colors: [C.orange.withValues(alpha: C.d ? .13 : .10), Colors.transparent],
                  ),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            controller: sc,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(pad, 0, pad, w ? 40 : 120),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    section(0, 0, hero(w, width)),
                    section(1, gap, about(w)),
                    section(2, gap, galleryBlock(w)),
                    section(3, gap, contact(w)),
                    footer(w),
                  ]),
                ),
              ),
            ),
          ),
          topBar(w),
          if (!w) bottomNav(),
        ]),
      );
    },
  );
}

// ============================ FULLSCREEN VIEWER ============================
class PhotoViewer extends StatefulWidget {
  final int start;
  const PhotoViewer({super.key, required this.start});
  @override
  State<PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<PhotoViewer> {
  late final pc = PageController(initialPage: widget.start);
  late int cur = widget.start;

  @override
  void dispose() {
    pc.dispose();
    super.dispose();
  }

  Widget circleBtn(IconData i, VoidCallback onTap) => Tap(
    onTap: onTap,
    child: Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: .16)),
      child: Icon(i, color: Colors.white),
    ),
  );

  void step(int d) {
    final t = cur + d;
    if (t < 0 || t >= gallery.length) return;
    pc.animateToPage(t, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  @override
  Widget build(BuildContext context) {
    final g = gallery[cur];
    final w = isWide(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [
        ScrollConfiguration(
          behavior: ScrollConfiguration.of(context).copyWith(
            dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad},
          ),
          child: PageView.builder(
            controller: pc,
            itemCount: gallery.length,
            onPageChanged: (i) => setState(() => cur = i),
            itemBuilder: (_, i) => InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: Center(child: netImg(gallery[i].$1, fit: BoxFit.contain)),
            ),
          ),
        ),
        if (w) ...[
          Align(alignment: Alignment.centerLeft, child: Padding(padding: const EdgeInsets.all(20), child: circleBtn(Icons.chevron_left_rounded, () => step(-1)))),
          Align(alignment: Alignment.centerRight, child: Padding(padding: const EdgeInsets.all(20), child: circleBtn(Icons.chevron_right_rounded, () => step(1)))),
        ],
        SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(padding: const EdgeInsets.all(14), child: circleBtn(Icons.close_rounded, () => Navigator.of(context).pop())),
          ),
        ),
        SafeArea(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: .65),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withValues(alpha: .15)),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                    Text('${g.$2.toUpperCase()}  ·  ${(cur + 1).toString().padLeft(2, '0')}/${gallery.length}',
                        style: ts(11.5, w: FontWeight.w800, c: C.amber, ls: 1.5)),
                    const SizedBox(height: 6),
                    Text(g.$3, style: ts(18, w: FontWeight.w800, c: Colors.white, h: 1.2)),
                    const SizedBox(height: 4),
                    Text(g.$4, style: ts(13, c: Colors.white70)),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}