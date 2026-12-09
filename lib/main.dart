import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:video_player/video_player.dart';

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

// Deploy karne ke baad jo link mile wo yahan daalo (Share button isi ko copy karta hai)
const kSiteUrl = 'https://YOUR-SITE-LINK-HERE';

// Video (folder ka naam 'vedio' hi rakha hai, jaise aapke project me hai)
const kRideVideo = 'assets/vedio/Video-859.mp4';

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
  ('A year in', 'Noida, Uttar Pradesh', 'One year in the NCR, learning fast'),
  ('Today', 'Haridwar, Uttarakhand', 'Building the life I always imagined'),
];

// ---------- TRAVEL: jin jagah ghoom chuka hu ----------
// Photos ko assets/images/places/ me rakho (naam same hona chahiye).
// (place, one-line tag, image path)
const places = <(String, String, String)>[
  ('Rishikesh', 'Yoga capital on the Ganga', 'assets/images/places/rishikesh.jpg'),
  ('Haridwar', 'Har Ki Pauri and home', 'assets/images/places/haridwar.jpg'),
  ('Dehradun', 'The capital city', 'assets/images/places/dehradun.jpg'),
  ('Mussoorie', 'Queen of the Hills', 'assets/images/places/mussoorie.jpg'),
  ('Devprayag', 'Where the Ganga is born', 'assets/images/places/devprayag.jpg'),
  ('Karnaprayag', 'Alaknanda meets Pindar', 'assets/images/places/karnaprayag.jpg'),
  ('Rudraprayag', 'Alaknanda meets Mandakini', 'assets/images/places/rudraprayag.jpg'),
  ('Harsil', 'Apple orchards and Bhagirathi valley', 'assets/images/places/harsil.jpg'),
  ('Tehri', 'The great lake in the hills', 'assets/images/places/tehri.jpg'),
  ('Kanatal', 'Quiet pine-forest hills', 'assets/images/places/kanatal.jpg'),
  ('Dhanaulti', 'Deodar forests and cool air', 'assets/images/places/dhanaulti.jpg'),
  ('Noida', 'A year in the NCR', 'assets/images/places/noida.jpg'),
];

// ---------- GALLERY: apni photos ----------
// Photos ko assets/images/gallery/ folder me rakho (naam bilkul same hona chahiye).
// (image path, category, title, caption)
final gallery = <(String, String, String, String)>[
  ('assets/images/gallery/cars1.jpg', 'Cars', 'Pure Horsepower', 'Some dreams come with a roar.'),
  ('assets/images/gallery/home1.jpg', 'Home', 'Home, Lit Up', 'Where the hustle rests and dreams recharge.'),
  ('assets/images/gallery/trading1.jpg', 'Trading', 'The Trading Desk', 'Patience pays. Price action never lies.'),
  ('assets/images/gallery/horse1.jpg', 'Horses', 'Royal Spirit', 'Grace, power and freedom in one heartbeat.'),
  ('assets/images/gallery/pitbull1.jpg', 'Pitbull', 'Loyalty Level: Pit Bull', 'Strong outside, pure love inside.'),
  ('assets/images/gallery/cars2.jpg', 'Cars', 'Future Garage', 'Today a vision. Tomorrow a reality.'),
  ('assets/images/gallery/home2.jpg', 'Home', 'Dusk at Home', 'Every glowing window is a promise.'),
  ('assets/images/gallery/trading2.jpg', 'Trading', 'Charts & Conviction', 'Screens on, emotions off.'),
  ('assets/images/gallery/horse2.jpg', 'Horses', 'Wild & Free', 'Run like nobody is watching.'),
  ('assets/images/gallery/pitbull2.jpg', 'Pitbull', 'Born Fearless', 'Small paws today, big heart forever.'),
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
  (Icons.landscape_rounded, 'Travel'),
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
    GoogleFonts.poppins(fontSize: s, fontWeight: w, color: c ?? C.ink, height: h, letterSpacing: ls);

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
      title: 'AP Atlas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: d ? Brightness.dark : Brightness.light,
        scaffoldBackgroundColor: C.bg,
        colorScheme: ColorScheme.fromSeed(seedColor: C.a1, brightness: d ? Brightness.dark : Brightness.light),
      ),
      home: const Intro(),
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
          transform: Matrix4.translationValues(0, hover && tappable ? -4 : 0, 0),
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

// Asset (local) aur network dono images handle karta hai
Widget netImg(String src, {BoxFit fit = BoxFit.cover}) {
  Widget fallback() => Container(
    color: C.card2,
    alignment: Alignment.center,
    child: Icon(Icons.image_outlined, color: C.mut, size: 34),
  );
  if (!src.startsWith('http')) {
    return Image.asset(src, fit: fit, errorBuilder: (_, __, ___) => fallback());
  }
  return Image.network(
    src,
    fit: fit,
    loadingBuilder: (_, child, p) => p == null
        ? child
        : Container(
      color: C.card2,
      alignment: Alignment.center,
      child: const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2, color: C.orange)),
    ),
    errorBuilder: (_, __, ___) => fallback(),
  );
}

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

// ============================ UI EXTRAS ============================
Widget _stat(String n, String l) => Expanded(
  child: Container(
    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
    decoration: BoxDecoration(color: C.card, borderRadius: BorderRadius.circular(18), border: Border.all(color: C.line)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      gtxt(n, 26),
      const SizedBox(height: 2),
      Text(l, style: ts(11.5, w: FontWeight.w700, c: C.mut, ls: .5)),
    ]),
  ),
);

Widget stats() => Row(children: [
  _stat('${places.length}', 'Places'),
  const SizedBox(width: 10),
  _stat('${gallery.length}', 'Moments'),
  const SizedBox(width: 10),
  _stat('${interests.length}', 'Passions'),
]);

// Scroll karne par section fade + slide-up hota hai
class Reveal extends StatefulWidget {
  final Widget child;
  final int delay;
  const Reveal({super.key, required this.child, this.delay = 0});
  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool shown = false, go = false;
  ScrollPosition? pos;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    pos?.removeListener(_check);
    pos = Scrollable.maybeOf(context)?.position;
    pos?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (shown || !mounted) return;
    final ro = context.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return;
    if (ro.localToGlobal(Offset.zero).dy < MediaQuery.sizeOf(context).height * .9) {
      shown = true;
      pos?.removeListener(_check);
      Future.delayed(Duration(milliseconds: widget.delay), () {
        if (mounted) setState(() => go = true);
      });
    }
  }

  @override
  void dispose() {
    pos?.removeListener(_check);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: go ? 1 : 0,
    duration: const Duration(milliseconds: 700),
    curve: Curves.easeOut,
    child: AnimatedSlide(
      offset: go ? Offset.zero : const Offset(0, .03),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      child: widget.child,
    ),
  );
}

// Photo halka sa upar-neeche tairta hai
class Float extends StatefulWidget {
  final Widget child;
  const Float({super.key, required this.child});
  @override
  State<Float> createState() => _FloatState();
}

class _FloatState extends State<Float> with SingleTickerProviderStateMixin {
  late final ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200))..repeat(reverse: true);
  @override
  void dispose() {
    ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: ac,
    child: widget.child,
    builder: (_, c) => Transform.translate(offset: Offset(0, -10 * Curves.easeInOut.transform(ac.value)), child: c),
  );
}

// Peeche dheere chalne wale rangeen glow
class Blobs extends StatefulWidget {
  const Blobs({super.key});
  @override
  State<Blobs> createState() => _BlobsState();
}

class _BlobsState extends State<Blobs> with SingleTickerProviderStateMixin {
  late final ac = AnimationController(vsync: this, duration: const Duration(seconds: 16))..repeat(reverse: true);
  @override
  void dispose() {
    ac.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: ac,
    builder: (_, __) {
      final t = Curves.easeInOut.transform(ac.value);
      return Stack(fit: StackFit.expand, children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(-.9 + .8 * t, -.7 + .4 * t),
              radius: .75,
              colors: [C.a2.withValues(alpha: C.d ? .16 : .10), Colors.transparent],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(.9 - .7 * t, .8 - .5 * t),
              radius: .7,
              colors: [C.orange.withValues(alpha: C.d ? .11 : .08), Colors.transparent],
            ),
          ),
        ),
      ]);
    },
  );
}

// Hero ke neeche chalti hui patti
class Marquee extends StatefulWidget {
  const Marquee({super.key});
  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  static const items = ['TRADING', 'CARS', 'HORSES', 'PIT BULLS', 'UTTARAKHAND', 'BIKE RIDES', 'HARIDWAR'];
  final sc = ScrollController();
  late final Ticker tk;

  @override
  void initState() {
    super.initState();
    tk = createTicker((e) {
      if (sc.hasClients) sc.jumpTo(e.inMilliseconds * .045);
    })..start();
  }

  @override
  void dispose() {
    tk.dispose();
    sc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Container(
    height: 46,
    decoration: BoxDecoration(color: C.card, borderRadius: BorderRadius.circular(30), border: Border.all(color: C.line)),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: ListView.builder(
        controller: sc,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (_, i) => Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(children: [
              Text(items[i % items.length], style: ts(12, w: FontWeight.w800, c: C.mut, ls: 2)),
              const SizedBox(width: 32),
              Text('✦', style: ts(12, c: C.orange)),
            ]),
          ),
        ),
      ),
    ),
  );
}

// Trader / Traveler / Biker / Dreamer badalta rehta hai
class RoleTicker extends StatefulWidget {
  const RoleTicker({super.key});
  @override
  State<RoleTicker> createState() => _RoleTickerState();
}

class _RoleTickerState extends State<RoleTicker> {
  static const roles = ['Trader', 'Traveler', 'Biker', 'Dreamer'];
  int i = 0;
  Timer? t;

  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(milliseconds: 2200), (_) {
      if (mounted) setState(() => i = (i + 1) % roles.length);
    });
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Text('I’m a ', style: ts(19, w: FontWeight.w600, c: C.mut)),
    AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      transitionBuilder: (c, a) => FadeTransition(
        opacity: a,
        child: SlideTransition(position: Tween<Offset>(begin: const Offset(0, .5), end: Offset.zero).animate(a), child: c),
      ),
      child: KeyedSubtree(key: ValueKey(i), child: gtxt(roles[i], 19, w: FontWeight.w800)),
    ),
  ]);
}

// ============================ INTRO ANIMATION ============================
class RingPainter extends CustomPainter {
  final double t;
  RingPainter(this.t);
  @override
  void paint(Canvas c, Size s) {
    final r = Rect.fromCircle(center: s.center(Offset.zero), radius: s.width / 2 - 2);
    c.drawArc(r, 0, 6.2832, false, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = Colors.white.withValues(alpha: .08));
    c.drawArc(
      r,
      -1.5708,
      6.2832 * t,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..shader = const SweepGradient(
          colors: [C.a1, C.a2, C.orange, C.a1],
          transform: GradientRotation(-1.5708),
        ).createShader(r),
    );
  }

  @override
  bool shouldRepaint(RingPainter o) => o.t != t;
}

class Intro extends StatefulWidget {
  const Intro({super.key});
  @override
  State<Intro> createState() => _IntroState();
}

class _IntroState extends State<Intro> with SingleTickerProviderStateMixin {
  late final AnimationController ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600));
  bool done = false;

  @override
  void initState() {
    super.initState();
    ac.addStatusListener((s) {
      if (s == AnimationStatus.completed) _finish();
    });
    ac.forward();
  }

  void _finish() {
    if (mounted && !done) setState(() => done = true);
  }

  @override
  void dispose() {
    ac.dispose();
    super.dispose();
  }

  Animation<double> _iv(double a, double b, [Curve c = Curves.easeOut]) =>
      CurvedAnimation(parent: ac, curve: Interval(a, b, curve: c));

  Widget _splash() {
    final ring = _iv(0, .7, Curves.easeInOutCubic);
    final word = _iv(.3, .62, Curves.easeOutCubic);
    final sub = _iv(.55, .85);
    return Scaffold(
      key: const ValueKey('splash'),
      backgroundColor: const Color(0xFF07080C),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _finish, // tap karke skip
        child: Stack(children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(center: const Alignment(0, -.15), radius: .8, colors: [C.a1.withValues(alpha: .20), Colors.transparent]),
              ),
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: ac,
              builder: (_, __) => Column(mainAxisSize: MainAxisSize.min, children: [
                SizedBox(
                  width: 156,
                  height: 156,
                  child: Stack(alignment: Alignment.center, children: [
                    CustomPaint(size: const Size(156, 156), painter: RingPainter(ring.value)),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [BoxShadow(color: C.a2.withValues(alpha: .35), blurRadius: 40)],
                      ),
                      child: logo(108),
                    ),
                  ]),
                ),
                const SizedBox(height: 30),
                ClipRect(
                  child: SlideTransition(
                    position: Tween<Offset>(begin: const Offset(0, 1.1), end: Offset.zero).animate(word),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      gtxt('AP', 40, w: FontWeight.w800),
                      const SizedBox(width: 10),
                      Text('Atlas', style: ts(40, w: FontWeight.w800, c: Colors.white, h: 1.05)),
                    ]),
                  ),
                ),
                const SizedBox(height: 10),
                FadeTransition(
                  opacity: sub,
                  child: Text('ANURAG PRATAP SINGH', style: ts(11.5, w: FontWeight.w600, c: Colors.white54, ls: 3.5)),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: const Duration(milliseconds: 800),
    switchInCurve: Curves.easeOutCubic,
    switchOutCurve: Curves.easeInCubic,
    transitionBuilder: (c, a) => FadeTransition(
      opacity: a,
      child: ScaleTransition(scale: Tween<double>(begin: 1.05, end: 1).animate(a), child: c),
    ),
    child: done ? const Home(key: ValueKey('home')) : _splash(),
  );
}

// ============================ RIDE VIDEO ============================
class RideVideo extends StatefulWidget {
  const RideVideo({super.key});
  @override
  State<RideVideo> createState() => _RideVideoState();
}

class _RideVideoState extends State<RideVideo> {
  late final VideoPlayerController vc;
  bool ready = false, failed = false, muted = false;

  @override
  void initState() {
    super.initState();
    vc = VideoPlayerController.asset(kRideVideo);
    vc.initialize().then((_) {
      if (!mounted) return;
      vc.setLooping(true);
      setState(() => ready = true);
    }).catchError((_) {
      if (mounted) setState(() => failed = true);
    });
  }

  @override
  void dispose() {
    vc.dispose();
    super.dispose();
  }

  void toggle() => vc.value.isPlaying ? vc.pause() : vc.play();

  void mute() {
    setState(() => muted = !muted);
    vc.setVolume(muted ? 0 : 1);
  }

  Widget round(IconData i, double size) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.black.withValues(alpha: .5), border: Border.all(color: Colors.white.withValues(alpha: .3))),
    child: Icon(i, color: Colors.white, size: size * .5),
  );

  @override
  Widget build(BuildContext context) {
    if (failed) return const SizedBox.shrink();
    final vertical = ready && vc.value.aspectRatio < 1;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: vertical ? 380 : 860),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: AspectRatio(
            aspectRatio: ready ? vc.value.aspectRatio : 16 / 9,
            child: Stack(fit: StackFit.expand, children: [
              const ColoredBox(color: Colors.black),
              if (ready) VideoPlayer(vc) else const Center(child: CircularProgressIndicator(color: C.orange, strokeWidth: 2)),
              if (ready)
                ValueListenableBuilder<VideoPlayerValue>(
                  valueListenable: vc,
                  builder: (_, v, __) => Stack(fit: StackFit.expand, children: [
                    Tap(
                      onTap: toggle,
                      child: Container(
                        color: v.isPlaying ? Colors.transparent : Colors.black.withValues(alpha: .35),
                        alignment: Alignment.center,
                        child: v.isPlaying ? null : round(Icons.play_arrow_rounded, 68),
                      ),
                    ),
                    Positioned(top: 12, right: 12, child: Tap(onTap: mute, child: round(muted ? Icons.volume_off_rounded : Icons.volume_up_rounded, 40))),
                    Positioned(top: 14, left: 14, child: glass(Icons.two_wheeler_rounded, 'Bike ride · Rishikesh', iconColor: C.amber)),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: VideoProgressIndicator(
                        vc,
                        allowScrubbing: true,
                        colors: VideoProgressColors(playedColor: C.orange, bufferedColor: Colors.white24, backgroundColor: Colors.white10),
                      ),
                    ),
                  ]),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

// ============================ PAGE ============================
class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final sc = ScrollController();
  final keys = List.generate(5, (_) => GlobalKey());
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

  Widget shareBtn() => Tap(
    onTap: () async {
      await Clipboard.setData(const ClipboardData(text: kSiteUrl));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Link copied!')));
    },
    child: Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(shape: BoxShape.circle, color: C.card2),
      child: Icon(Icons.share_rounded, size: 17, color: C.ink),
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
                    shareBtn(),
                    const SizedBox(width: 8),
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
      const SizedBox(height: 12),
      const RoleTicker(),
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
      const SizedBox(height: 28),
      ConstrainedBox(constraints: const BoxConstraints(maxWidth: 520), child: stats()),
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
      const SizedBox(height: 16),
      const RoleTicker(),
      const SizedBox(height: 10),
      Text(kTagline, style: ts(14, c: C.mut, h: 1.65)),
      const SizedBox(height: 18),
      btn(Icons.chat_rounded, 'Message on WhatsApp', kWhatsapp, style: 0, full: true),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: btn(Icons.mail_outline_rounded, 'Email', kEmail, full: true)),
        const SizedBox(width: 10),
        Expanded(child: btn(Icons.alternate_email, 'X', kX, full: true)),
      ]),
      const SizedBox(height: 18),
      stats(),
    ]),
  );

  Widget hero(bool w, double width) {
    if (!w) return Reveal(child: mobileHero());
    return Padding(
      padding: const EdgeInsets.only(top: 130, bottom: 24),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Expanded(flex: 11, child: Reveal(child: heroText(width))),
        const SizedBox(width: 56),
        Expanded(flex: 9, child: Reveal(delay: 250, child: Align(alignment: Alignment.centerRight, child: Float(child: photoCard())))),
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
    Align(alignment: Alignment.centerLeft, child: eyebrow('About me')),
    const SizedBox(height: 12),
    Text('The story so far', style: ts(w ? 34 : 26, w: FontWeight.w900, h: 1.1)),
    SizedBox(height: w ? 24 : 18),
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

  // ---------- travel ----------
  Widget placeTile(int i, bool w) {
    final p = places[i];
    return ClipRRect(
      borderRadius: BorderRadius.circular(w ? 24 : 20),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Stack(fit: StackFit.expand, children: [
          Image.asset(
            p.$3,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              decoration: BoxDecoration(gradient: i.isOdd ? C.warm : C.grad),
              alignment: Alignment.center,
              child: const Icon(Icons.landscape_rounded, color: Colors.white54, size: 44),
            ),
          ),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.center,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withValues(alpha: .82)],
              ),
            ),
          ),
          Positioned(top: 12, left: 12, child: glass(Icons.place_rounded, (i + 1).toString().padLeft(2, '0'), iconColor: C.amber)),
          Positioned(
            left: w ? 16 : 12,
            right: w ? 16 : 12,
            bottom: w ? 14 : 12,
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(p.$1, style: ts(w ? 17 : 15, w: FontWeight.w800, c: Colors.white, h: 1.2)),
              const SizedBox(height: 3),
              Text(p.$2, maxLines: 2, overflow: TextOverflow.ellipsis, style: ts(w ? 12 : 11, c: Colors.white70, h: 1.35)),
            ]),
          ),
        ]),
      ),
    );
  }

  Widget travelBlock(bool w) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    eyebrow('Travel'),
    const SizedBox(height: 12),
    Text('Wandering the hills', style: ts(w ? 34 : 26, w: FontWeight.w900, h: 1.1)),
    const SizedBox(height: 6),
    Text('Uttarakhand, one prayag at a time.', style: ts(13.5, c: C.mut)),
    const SizedBox(height: 18),
    const RideVideo(),
    SizedBox(height: w ? 28 : 20),
    SizedBox(
      height: (w ? 270.0 : 210.0) * 1.25,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {PointerDeviceKind.touch, PointerDeviceKind.mouse, PointerDeviceKind.trackpad},
        ),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: places.length,
          separatorBuilder: (_, __) => SizedBox(width: w ? 14 : 12),
          itemBuilder: (_, i) => SizedBox(width: w ? 270 : 210, child: placeTile(i, w)),
        ),
      ),
    ),
    const SizedBox(height: 10),
    Text('Drag or swipe to explore  →', style: ts(12, c: C.mut)),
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
          const Positioned.fill(child: IgnorePointer(child: Blobs())),
          SingleChildScrollView(
            controller: sc,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(pad, 0, pad, w ? 40 : 120),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    section(0, 0, hero(w, width)),
                    Padding(padding: EdgeInsets.only(top: w ? 36 : 28), child: const Marquee()),
                    section(1, gap, Reveal(child: about(w))),
                    section(2, gap, Reveal(child: galleryBlock(w))),
                    section(3, gap, Reveal(child: travelBlock(w))),
                    section(4, gap, Reveal(child: contact(w))),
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