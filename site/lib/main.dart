// tastemaker: mood=elegant/editorial (bold variant) · palette=hand-picked, Raf's
// locked orange kept as primary, gold accent added · contrast matrix clean for all
// shipped pairings (see site/DESIGN.md) · type=Gloock + Inter + DM Mono ·
// structure=long-scroll narrative: editorial hero > skills marquee > stat band >
// about > work ledger > writing > instagram wall > contact.

import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart' show rootBundle;
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'data/models.dart';
import 'data/profile.dart';

void main() => runApp(const RafSite());

// ------------------------------------------------------------------ tokens
// One place for every colour. Pairings used on the page are all >= 4.5:1
// except hairline borders, which are decorative only.
abstract final class Tk {
  static const ink = Color(0xFF0B0A08); // page background
  static const surface = Color(0xFF17130F);
  static const border = Color(0xFF2C251E);
  static const cream = Color(0xFFF4EDE1); // main text
  static const muted = Color(0xFFA39A8E); // secondary text
  static const orange = Color(0xFFFF6B1A); // primary, Raf's colour
  static const gold = Color(0xFFFFC93C); // accent

  static const maxWidth = 1200.0;
}

TextStyle serif(double size, {Color color = Tk.cream, double height = 0.95}) =>
    TextStyle(
      fontFamily: 'Gloock',
      fontSize: size,
      height: height,
      letterSpacing: -0.02 * size,
      color: color,
    );

TextStyle sans(
  double size, {
  double weight = 400,
  Color color = Tk.cream,
  double height = 1.6,
}) => TextStyle(
  fontFamily: 'Inter',
  fontSize: size,
  height: height,
  color: color,
  fontVariations: [FontVariation('wght', weight)],
);

TextStyle mono(double size, {Color color = Tk.muted, double spacing = 1.6}) =>
    TextStyle(
      fontFamily: 'DMMono',
      fontSize: size,
      letterSpacing: spacing,
      color: color,
      fontWeight: FontWeight.w500,
    );

Future<void> _open(String url) =>
    launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');

bool _reduceMotion(BuildContext c) => MediaQuery.of(c).disableAnimations;

// --------------------------------------------------------------------- app

class RafSite extends StatelessWidget {
  const RafSite({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '${profile.name} · ${profile.role}',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Tk.ink,
        fontFamily: 'Inter',
        colorScheme: const ColorScheme.dark(
          primary: Tk.orange,
          onPrimary: Tk.ink,
          secondary: Tk.gold,
          surface: Tk.surface,
          onSurface: Tk.cream,
        ),
        textSelectionTheme: TextSelectionThemeData(
          selectionColor: Tk.orange.withValues(alpha: 0.35),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();
  final _keys = {
    for (final s in ['About', 'Work', 'Writing', 'Contact']) s: GlobalKey(),
  };

  void _goTo(String section) {
    final ctx = _keys[section]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: _reduceMotion(context)
          ? Duration.zero
          : const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final wide = w >= 900;
    return Scaffold(
      body: RevealScope(
        controller: _scroll,
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scroll,
              child: Column(
                children: [
                  const SizedBox(height: 72),
                  _Hero(wide: wide, onContact: () => _goTo('Contact')),
                  const _SkillBands(),
                  _Stats(wide: wide),
                  KeyedSubtree(
                    key: _keys['About'],
                    child: _About(wide: wide),
                  ),
                  KeyedSubtree(
                    key: _keys['Work'],
                    child: _Work(wide: wide),
                  ),
                  KeyedSubtree(
                    key: _keys['Writing'],
                    child: _Writing(wide: wide),
                  ),
                  _Instagram(wide: wide),
                  KeyedSubtree(
                    key: _keys['Contact'],
                    child: _Contact(wide: wide),
                  ),
                  const _Footer(),
                ],
              ),
            ),
            _NavBar(
              sections: _keys.keys.toList(),
              onTap: _goTo,
              wide: wide,
              scroll: _scroll,
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------------- layout helpers

class _Frame extends StatelessWidget {
  const _Frame({required this.child, this.vertical = 0});
  final Widget child;
  final double vertical;
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final side = w < 600 ? 20.0 : 40.0;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Tk.maxWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: side, vertical: vertical),
          child: child,
        ),
      ),
    );
  }
}

/// "01 / About" style section label.
class _Index extends StatelessWidget {
  const _Index(this.number, this.label);
  final String number;
  final String label;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Text(number, style: mono(13, color: Tk.orange)),
      const SizedBox(width: 10),
      Container(width: 32, height: 1, color: Tk.border),
      const SizedBox(width: 10),
      Text(label.toUpperCase(), style: mono(13)),
    ],
  );
}

// ------------------------------------------------------------- reveal motion

/// Gives descendants access to the page scroll so they can animate in once
/// when they first enter the viewport.
class RevealScope extends InheritedWidget {
  const RevealScope({
    super.key,
    required this.controller,
    required super.child,
  });
  final ScrollController controller;
  static ScrollController? of(BuildContext c) =>
      c.dependOnInheritedWidgetOfExactType<RevealScope>()?.controller;
  @override
  bool updateShouldNotify(RevealScope old) => old.controller != controller;
}

class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delay = 0, this.dy = 32});
  final Widget child;
  final int delay; // ms
  final double dy;
  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  );
  late final _a = CurvedAnimation(parent: _c, curve: Curves.easeOutQuart);
  ScrollController? _scroll;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_reduceMotion(context)) {
      _c.value = 1;
      _started = true;
      return;
    }
    final s = RevealScope.of(context);
    if (s != _scroll) {
      _scroll?.removeListener(_check);
      _scroll = s?..addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_started || !mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height * 0.92) {
      _started = true;
      _scroll?.removeListener(_check);
      Future.delayed(Duration(milliseconds: widget.delay), () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _scroll?.removeListener(_check);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _a,
    child: widget.child,
    builder: (_, child) => Opacity(
      opacity: _a.value,
      child: Transform.translate(
        offset: Offset(0, widget.dy * (1 - _a.value)),
        child: child,
      ),
    ),
  );
}

// ---------------------------------------------------------------------- nav

class _NavBar extends StatelessWidget {
  const _NavBar({
    required this.sections,
    required this.onTap,
    required this.wide,
    required this.scroll,
  });
  final List<String> sections;
  final ValueChanged<String> onTap;
  final bool wide;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: scroll,
      builder: (context, _) {
        final scrolled = scroll.hasClients && scroll.offset > 24;
        return Container(
          height: 72,
          decoration: BoxDecoration(
            color: scrolled ? Tk.ink.withValues(alpha: 0.97) : Tk.ink,
            border: Border(
              bottom: BorderSide(
                color: scrolled ? Tk.border : Colors.transparent,
              ),
            ),
          ),
          child: _Frame(
            child: Row(
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: profile.name.toLowerCase(),
                        style: serif(30),
                      ),
                      TextSpan(
                        text: '.',
                        style: serif(30, color: Tk.orange),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (wide) ...[
                  for (final s in sections)
                    _NavLink(label: s, onTap: () => onTap(s)),
                  const SizedBox(width: 16),
                  _Pill(label: 'Say hi', onTap: () => onTap('Contact')),
                ] else
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.menu_rounded, color: Tk.cream),
                    tooltip: 'Menu',
                    color: Tk.surface,
                    onSelected: onTap,
                    itemBuilder: (_) => [
                      for (final s in sections)
                        PopupMenuItem(
                          value: s,
                          child: Text(s, style: sans(15)),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: GestureDetector(
      onTap: widget.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.label,
              style: sans(15, weight: 500, color: _hover ? Tk.cream : Tk.muted),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              height: 2,
              width: _hover ? 20 : 0,
              color: Tk.orange,
            ),
          ],
        ),
      ),
    ),
  );
}

class _Pill extends StatefulWidget {
  const _Pill({required this.label, required this.onTap, this.big = false});
  final String label;
  final VoidCallback onTap;
  final bool big;
  @override
  State<_Pill> createState() => _PillState();
}

class _PillState extends State<_Pill> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Semantics(
        button: true,
        label: widget.label,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: EdgeInsets.symmetric(
              horizontal: widget.big ? 28 : 20,
              vertical: widget.big ? 18 : 11,
            ),
            decoration: BoxDecoration(
              color: _hover ? Tk.gold : Tk.orange,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: sans(widget.big ? 17 : 14, weight: 650, color: Tk.ink),
                ),
                const SizedBox(width: 8),
                AnimatedSlide(
                  duration: const Duration(milliseconds: 180),
                  offset: Offset(_hover ? 0.25 : 0, 0),
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: widget.big ? 20 : 16,
                    color: Tk.ink,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------- hero

class _Hero extends StatefulWidget {
  const _Hero({required this.wide, required this.onContact});
  final bool wide;
  final VoidCallback onContact;
  @override
  State<_Hero> createState() => _HeroState();
}

class _HeroState extends State<_Hero> with TickerProviderStateMixin {
  late final _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );
  late final _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 40),
  );
  Offset? _mouse;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_reduceMotion(context)) {
      _intro.value = 1;
    } else {
      if (!_intro.isAnimating && _intro.value == 0) _intro.forward();
      if (!_spin.isAnimating) _spin.repeat();
    }
  }

  @override
  void dispose() {
    _intro.dispose();
    _spin.dispose();
    super.dispose();
  }

  Animation<double> _step(double from, double to) => CurvedAnimation(
    parent: _intro,
    curve: Interval(from, to, curve: Curves.easeOutQuart),
  );

  Widget _in(Widget child, double from, {double dy = 40}) {
    final a = _step(from, math.min(1, from + 0.45));
    return AnimatedBuilder(
      animation: a,
      child: child,
      builder: (_, c) => Opacity(
        opacity: a.value,
        child: Transform.translate(
          offset: Offset(0, dy * (1 - a.value)),
          child: c,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final wide = widget.wide;

    // Size the display type from the column it sits in, so each line of the
    // motto stays on one line at every width.
    final headline = LayoutBuilder(
      builder: (context, c) {
        final display = (c.maxWidth / 7.4).clamp(40.0, 150.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _in(Text("Everyone's a", style: serif(display), maxLines: 1), 0.05),
            _in(Text('genius until', style: serif(display), maxLines: 1), 0.12),
            _in(
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'they ', style: serif(display)),
                    TextSpan(
                      text: 'execute.',
                      style: serif(display, color: Tk.orange),
                    ),
                  ],
                ),
                maxLines: 1,
              ),
              0.19,
            ),
          ],
        );
      },
    );

    final meta = _in(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${profile.role.toUpperCase()}  ·  ${profile.location.toUpperCase()}',
            style: mono(13, color: Tk.gold),
          ),
          const SizedBox(height: 20),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              'Hi, I\'m ${profile.fullName}. ${profile.heroIntro}',
              style: sans(wide ? 19 : 17, color: Tk.muted),
            ),
          ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _Pill(label: 'Get in touch', onTap: widget.onContact, big: true),
              _TextLink(
                label: 'Read the blog',
                onTap: () => _open(profile.blogUrl),
              ),
            ],
          ),
        ],
      ),
      0.38,
      dy: 24,
    );

    final ball = _in(
      _Ball(spin: _spin, size: wide ? 380 : math.min(w - 80, 300)),
      0.25,
      dy: 0,
    );

    return MouseRegion(
      onHover: wide ? (e) => setState(() => _mouse = e.localPosition) : null,
      onExit: (_) => setState(() => _mouse = null),
      child: CustomPaint(
        painter: _GlowPainter(_mouse),
        child: _Frame(
          vertical: wide ? 72 : 40,
          child: wide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 7,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [headline, const SizedBox(height: 48), meta],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(flex: 5, child: Center(child: ball)),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    headline,
                    const SizedBox(height: 36),
                    Center(child: ball),
                    const SizedBox(height: 36),
                    meta,
                  ],
                ),
        ),
      ),
    );
  }
}

/// Soft orange light that follows the pointer on desktop.
class _GlowPainter extends CustomPainter {
  _GlowPainter(this.pos);
  final Offset? pos;
  @override
  void paint(Canvas canvas, Size size) {
    final c = pos ?? Offset(size.width * 0.72, size.height * 0.4);
    final r = size.shortestSide * 0.9;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = RadialGradient(
          colors: [
            Tk.orange.withValues(alpha: 0.13),
            Tk.orange.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );
  }

  @override
  bool shouldRepaint(_GlowPainter old) => old.pos != pos;
}

/// Raf's avatar set into a slowly turning basketball.
class _Ball extends StatelessWidget {
  const _Ball({required this.spin, required this.size});
  final Animation<double> spin;
  final double size;

  @override
  Widget build(BuildContext context) {
    final avatar = size * 0.5;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: AnimatedBuilder(
              animation: spin,
              builder: (_, _) => Transform.rotate(
                angle: spin.value * 2 * math.pi,
                child: CustomPaint(painter: _BallPainter()),
              ),
            ),
          ),
          // orbiting gold dot
          Positioned.fill(
            child: AnimatedBuilder(
              animation: spin,
              builder: (_, _) {
                final t = -spin.value * 2 * math.pi * 3;
                final r = size * 0.56;
                return Transform.translate(
                  offset: Offset(math.cos(t) * r, math.sin(t) * r),
                  child: Center(
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: Tk.gold,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            right: -size * 0.04,
            bottom: -size * 0.04,
            child: Container(
              width: avatar,
              height: avatar,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Tk.ink, width: 8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: ClipOval(
                child: profile.avatarUrl.isEmpty
                    ? Container(
                        color: Tk.surface,
                        alignment: Alignment.center,
                        child: Text(
                          profile.name[0],
                          style: serif(avatar * 0.5),
                        ),
                      )
                    : Image.network(
                        profile.avatarUrl,
                        fit: BoxFit.cover,
                        semanticLabel: 'Photo of ${profile.name}',
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BallPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size s) {
    final c = s.center(Offset.zero);
    final r = s.shortestSide / 2;
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.35, -0.4),
          colors: [Color(0xFFFF8A45), Tk.orange, Color(0xFFB8430A)],
          stops: [0, 0.55, 1],
        ).createShader(rect),
    );
    final seam = Paint()
      ..color = Tk.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.035
      ..strokeCap = StrokeCap.round;
    canvas.save();
    canvas.clipPath(Path()..addOval(rect));
    canvas.drawLine(Offset(c.dx, c.dy - r), Offset(c.dx, c.dy + r), seam);
    canvas.drawLine(Offset(c.dx - r, c.dy), Offset(c.dx + r, c.dy), seam);
    // the two curved seams
    canvas.drawArc(
      Rect.fromCircle(center: Offset(c.dx - r * 1.32, c.dy), radius: r * 0.98),
      -math.pi / 2.6,
      math.pi / 1.3,
      false,
      seam,
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(c.dx + r * 1.32, c.dy), radius: r * 0.98),
      math.pi - math.pi / 2.6,
      math.pi / 1.3,
      false,
      seam,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TextLink extends StatefulWidget {
  const _TextLink({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  State<_TextLink> createState() => _TextLinkState();
}

class _TextLinkState extends State<_TextLink> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.click,
    onEnter: (_) => setState(() => _hover = true),
    onExit: (_) => setState(() => _hover = false),
    child: GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: _hover ? Tk.gold : Tk.cream, width: 1.5),
          ),
        ),
        child: Text(
          widget.label,
          style: sans(17, weight: 550, color: _hover ? Tk.gold : Tk.cream),
        ),
      ),
    ),
  );
}

// --------------------------------------------------------------- skill bands

class _SkillBands extends StatelessWidget {
  const _SkillBands();
  @override
  Widget build(BuildContext context) {
    final all = [for (final g in profile.skillGroups) ...g.skills];
    final half = (all.length / 2).ceil();
    return Semantics(
      label: 'Skills: ${all.join(', ')}',
      child: ExcludeSemantics(
        child: SizedBox(
          height: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Transform.translate(
                offset: const Offset(0, -46),
                child: Transform.rotate(
                  angle: 0.045,
                  child: _Band(
                    items: all.sublist(half),
                    color: Tk.gold,
                    reverse: true,
                    seconds: 46,
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, 40),
                child: Transform.rotate(
                  angle: -0.035,
                  child: _Band(
                    items: all.sublist(0, half),
                    color: Tk.orange,
                    seconds: 38,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Band extends StatefulWidget {
  const _Band({
    required this.items,
    required this.color,
    this.reverse = false,
    this.seconds = 40,
  });
  final List<String> items;
  final Color color;
  final bool reverse;
  final int seconds;
  @override
  State<_Band> createState() => _BandState();
}

class _BandState extends State<_Band> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(
    vsync: this,
    duration: Duration(seconds: widget.seconds),
  );
  final _key = GlobalKey();
  double _copyWidth = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_reduceMotion(context) && !_c.isAnimating) _c.repeat();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final w = _key.currentContext?.size?.width ?? 0;
      if (mounted && w != _copyWidth) setState(() => _copyWidth = w);
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _copy({Key? key}) => Row(
    key: key,
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final s in widget.items) ...[
        Text(s.toUpperCase(), style: serif(46, color: Tk.ink, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text('✦', style: sans(26, color: Tk.ink)),
        ),
      ],
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.color,
      height: 84,
      width: MediaQuery.sizeOf(context).width * 1.2,
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, child) {
            final t = widget.reverse ? 1 - _c.value : _c.value;
            return OverflowBox(
              alignment: Alignment.centerLeft,
              maxWidth: double.infinity,
              child: Transform.translate(
                offset: Offset(-t * _copyWidth, 0),
                child: child,
              ),
            );
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _copy(key: _key),
              _copy(),
              _copy(),
              _copy(),
            ],
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------------------------- stats

class _Stats extends StatelessWidget {
  const _Stats({required this.wide});
  final bool wide;
  @override
  Widget build(BuildContext context) {
    final cols = wide ? 4 : 2;
    return _Frame(
      vertical: wide ? 96 : 56,
      child: LayoutBuilder(
        builder: (context, c) {
          final itemW = c.maxWidth / cols;
          return Wrap(
            children: [
              for (var i = 0; i < profile.stats.length; i++)
                SizedBox(
                  width: itemW,
                  child: Reveal(
                    delay: i * 90,
                    child: Container(
                      padding: EdgeInsets.fromLTRB(
                        i % cols == 0 ? 0 : 20,
                        24,
                        16,
                        24,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          left: BorderSide(
                            color: i % cols == 0
                                ? Colors.transparent
                                : Tk.border,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              profile.stats[i].value,
                              style: serif(
                                wide ? 72 : 52,
                                color: i.isEven ? Tk.orange : Tk.gold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            profile.stats[i].unit.toUpperCase(),
                            style: mono(12, color: Tk.cream),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            profile.stats[i].label,
                            style: sans(14, color: Tk.muted, height: 1.45),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

// --------------------------------------------------------------------- about

class _About extends StatelessWidget {
  const _About({required this.wide});
  final bool wide;
  @override
  Widget build(BuildContext context) {
    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Reveal(child: _Index('01', 'About')),
        const SizedBox(height: 28),
        Reveal(
          delay: 80,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: 'Mad curious about ',
                  style: serif(wide ? 64 : 42),
                ),
                TextSpan(
                  text: 'how things work.',
                  style: serif(wide ? 64 : 42, color: Tk.gold),
                ),
              ],
            ),
          ),
        ),
      ],
    );
    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < profile.about.length; i++)
          Reveal(
            delay: 120 + i * 90,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 22),
              child: Text(
                profile.about[i],
                style: sans(
                  i == 0 ? 20 : 17,
                  color: i == 0 ? Tk.cream : Tk.muted,
                  height: 1.7,
                ),
              ),
            ),
          ),
      ],
    );
    return _Frame(
      vertical: wide ? 128 : 72,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: left),
                const SizedBox(width: 64),
                Expanded(
                  flex: 6,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 56),
                    child: right,
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [left, const SizedBox(height: 36), right],
            ),
    );
  }
}

// ---------------------------------------------------------------------- work

class _Work extends StatelessWidget {
  const _Work({required this.wide});
  final bool wide;
  @override
  Widget build(BuildContext context) {
    final rows = [...profile.experience, ...profile.education];
    return Container(
      color: Tk.surface,
      child: _Frame(
        vertical: wide ? 128 : 72,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Reveal(child: _Index('02', 'Work')),
            const SizedBox(height: 28),
            Reveal(
              delay: 80,
              child: Text('Where I\'ve shipped.', style: serif(wide ? 64 : 42)),
            ),
            const SizedBox(height: 48),
            for (var i = 0; i < rows.length; i++)
              Reveal(
                delay: 60 * i,
                child: _WorkRow(job: rows[i], wide: wide, n: i + 1),
              ),
            Container(height: 1, color: Tk.border),
          ],
        ),
      ),
    );
  }
}

class _WorkRow extends StatefulWidget {
  const _WorkRow({required this.job, required this.wide, required this.n});
  final Job job;
  final bool wide;
  final int n;
  @override
  State<_WorkRow> createState() => _WorkRowState();
}

class _WorkRowState extends State<_WorkRow> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final j = widget.job;
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: serif(
            widget.wide ? 36 : 28,
            color: _hover ? Tk.orange : Tk.cream,
            height: 1.05,
          ),
          child: Text(j.title),
        ),
        const SizedBox(height: 8),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: j.company,
                style: sans(16, weight: 550, color: Tk.gold),
              ),
              if (j.location.isNotEmpty)
                TextSpan(
                  text: '  ·  ${j.location}',
                  style: sans(15, color: Tk.muted),
                ),
            ],
          ),
        ),
      ],
    );
    final period = Text(j.period.toUpperCase(), style: mono(12));
    final summary = j.summary.isEmpty
        ? const SizedBox.shrink()
        : Text(j.summary, style: sans(15, color: Tk.muted, height: 1.6));
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 32),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Tk.border)),
        ),
        child: widget.wide
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 64,
                    child: Text(
                      widget.n.toString().padLeft(2, '0'),
                      style: mono(14, color: Tk.orange),
                    ),
                  ),
                  SizedBox(
                    width: 220,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: period,
                    ),
                  ),
                  Expanded(flex: 5, child: title),
                  const SizedBox(width: 32),
                  Expanded(flex: 4, child: summary),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  period,
                  const SizedBox(height: 10),
                  title,
                  const SizedBox(height: 12),
                  summary,
                ],
              ),
      ),
    );
  }
}

// ------------------------------------------------------------------- writing

class _Writing extends StatefulWidget {
  const _Writing({required this.wide});
  final bool wide;
  @override
  State<_Writing> createState() => _WritingState();
}

class _WritingState extends State<_Writing> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    final wide = widget.wide;
    return _Frame(
      vertical: wide ? 128 : 72,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(child: _Index('03', 'Writing')),
          const SizedBox(height: 28),
          Reveal(
            delay: 80,
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => _hover = true),
              onExit: (_) => setState(() => _hover = false),
              child: Semantics(
                link: true,
                label: 'Open the blog',
                child: GestureDetector(
                  onTap: () => _open(profile.blogUrl),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOutCubic,
                    width: double.infinity,
                    padding: EdgeInsets.all(wide ? 56 : 28),
                    decoration: BoxDecoration(
                      color: _hover ? Tk.orange : Tk.surface,
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: _hover ? Tk.orange : Tk.border),
                    ),
                    child: Flex(
                      direction: wide ? Axis.horizontal : Axis.vertical,
                      crossAxisAlignment: wide
                          ? CrossAxisAlignment.center
                          : CrossAxisAlignment.start,
                      children: [
                        Text(
                          '160+',
                          style: serif(
                            wide ? 140 : 88,
                            color: _hover ? Tk.ink : Tk.orange,
                            height: 0.9,
                          ),
                        ),
                        SizedBox(width: wide ? 48 : 0, height: wide ? 0 : 16),
                        Flexible(
                          fit: wide ? FlexFit.tight : FlexFit.loose,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'posts on the blog.',
                                style: serif(
                                  wide ? 44 : 32,
                                  color: _hover ? Tk.ink : Tk.cream,
                                  height: 1.05,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Text(
                                profile.blogBlurb,
                                style: sans(
                                  16,
                                  color: _hover ? Tk.ink : Tk.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (wide)
                          AnimatedRotation(
                            duration: const Duration(milliseconds: 250),
                            turns: _hover ? 0 : -0.125,
                            child: Icon(
                              Icons.arrow_forward_rounded,
                              size: 56,
                              color: _hover ? Tk.ink : Tk.cream,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------------------- instagram
// Latest posts, downloaded at build time by .github/scripts/fetch_instagram.py
// into assets/instagram/. Shown as a pinned-polaroid wall; hidden when empty.

class _Post {
  const _Post(this.file, this.permalink, this.caption, this.video);
  final String file;
  final String permalink;
  final String caption;
  final bool video;
}

Future<List<_Post>> _loadPosts() async {
  try {
    final raw = await rootBundle.loadString('assets/instagram/feed.json');
    return [
      for (final m in (jsonDecode(raw) as List).cast<Map<String, dynamic>>())
        _Post(
          m['file'] as String,
          (m['permalink'] ?? '') as String,
          (m['caption'] ?? '') as String,
          (m['video'] ?? false) as bool,
        ),
    ];
  } catch (_) {
    return const [];
  }
}

class _Instagram extends StatefulWidget {
  const _Instagram({required this.wide});
  final bool wide;
  @override
  State<_Instagram> createState() => _InstagramState();
}

class _InstagramState extends State<_Instagram> {
  late final Future<List<_Post>> _posts = _loadPosts();

  Link? get _ig {
    for (final l in profile.links) {
      if (l.kind == LinkKind.instagram) return l;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<_Post>>(
      future: _posts,
      builder: (context, snap) {
        final posts = snap.data ?? const <_Post>[];
        if (posts.isEmpty) return const SizedBox.shrink();
        return _wall(context, posts);
      },
    );
  }

  Widget _wall(BuildContext context, List<_Post> posts) {
    final wide = widget.wide;
    final w = MediaQuery.sizeOf(context).width;
    final ig = _ig;
    final handle = ig == null
        ? ''
        : '@${Uri.parse(ig.url).pathSegments.where((s) => s.isNotEmpty).last}';
    final cols = wide ? 3 : 2;
    final headline = (w * 0.105).clamp(52.0, 150.0);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Giant ghost handle behind the wall.
        if (handle.isNotEmpty)
          Positioned(
            left: 0,
            right: 0,
            top: wide ? 300 : 220,
            child: IgnorePointer(
              child: FittedBox(
                fit: BoxFit.fitWidth,
                child: Text(
                  handle,
                  maxLines: 1,
                  style: serif(200, color: Tk.surface, height: 1),
                ),
              ),
            ),
          ),
        _Frame(
          vertical: wide ? 128 : 72,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Reveal(child: _Index('04', 'Instagram')),
              const SizedBox(height: 28),
              Reveal(
                delay: 80,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: 'Off the ', style: serif(headline)),
                      TextSpan(
                        text: 'keyboard.',
                        style: serif(headline, color: Tk.orange),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Reveal(
                delay: 140,
                child: Text(
                  'Courts, campsites and everything in between. '
                  'Fresh from the feed.',
                  style: sans(wide ? 20 : 17, color: Tk.muted),
                ),
              ),
              SizedBox(height: wide ? 72 : 48),
              LayoutBuilder(
                builder: (context, c) {
                  final gap = wide ? 36.0 : 18.0;
                  final cardW = (c.maxWidth - gap * (cols - 1)) / cols;
                  final rows = <Widget>[];
                  for (var r = 0; r * cols < posts.length; r++) {
                    final cells = <Widget>[];
                    for (var k = 0; k < cols; k++) {
                      final i = r * cols + k;
                      if (k > 0) cells.add(SizedBox(width: gap));
                      cells.add(
                        SizedBox(
                          width: cardW,
                          child: i < posts.length
                              ? Padding(
                                  // Stagger columns so it reads as a wall,
                                  // not a grid.
                                  padding: EdgeInsets.only(
                                    top: k.isOdd ? (wide ? 56 : 28) : 0,
                                  ),
                                  child: Reveal(
                                    delay: 70 * i,
                                    dy: 60,
                                    child: _Polaroid(
                                      post: posts[i],
                                      index: i,
                                      total: posts.length,
                                      wide: wide,
                                    ),
                                  ),
                                )
                              : null,
                        ),
                      );
                    }
                    rows.add(
                      Padding(
                        padding: EdgeInsets.only(bottom: gap),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: cells,
                        ),
                      ),
                    );
                  }
                  return Column(children: rows);
                },
              ),
              if (ig != null) ...[
                SizedBox(height: wide ? 40 : 24),
                Reveal(child: _FollowButton(url: ig.url, handle: handle)),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Polaroid extends StatefulWidget {
  const _Polaroid({
    required this.post,
    required this.index,
    required this.total,
    required this.wide,
  });
  final _Post post;
  final int index;
  final int total;
  final bool wide;
  @override
  State<_Polaroid> createState() => _PolaroidState();
}

class _PolaroidState extends State<_Polaroid> {
  bool _hover = false;

  // Hand-pinned tilt per card (degrees), repeats after six.
  static const _tilts = [-4.0, 3.0, -2.0, 2.5, -3.0, 4.0];
  static const _tapes = [Tk.gold, Tk.orange, Tk.gold, Tk.orange, Tk.gold, Tk.orange];

  @override
  Widget build(BuildContext context) {
    final i = widget.index;
    final wide = widget.wide;
    final calm = _reduceMotion(context);
    final tilt = (_hover ? 0.0 : _tilts[i % 6] * (wide ? 1 : 0.6)) * math.pi / 180;
    final pad = wide ? 14.0 : 8.0;
    final post = widget.post;
    final label = post.caption.isEmpty
        ? 'Instagram post ${i + 1}'
        : 'Instagram post: ${post.caption}';

    final card = Container(
      padding: EdgeInsets.fromLTRB(pad, pad, pad, 0),
      decoration: BoxDecoration(
        color: Tk.cream,
        borderRadius: BorderRadius.circular(6),
        boxShadow: [
          BoxShadow(
            color: _hover
                ? Tk.orange.withValues(alpha: 0.55)
                : Colors.black.withValues(alpha: 0.6),
            blurRadius: _hover ? 60 : 28,
            spreadRadius: _hover ? 4 : 0,
            offset: Offset(0, _hover ? 24 : 14),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    post.file,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(color: Tk.surface),
                  ),
                  // Orange wash on hover.
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 250),
                    opacity: _hover ? 1 : 0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Tk.orange.withValues(alpha: 0.85),
                          ],
                        ),
                      ),
                      child: Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'VIEW POST',
                                style: mono(12, color: Tk.ink),
                              ),
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.arrow_outward_rounded,
                                size: 16,
                                color: Tk.ink,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (post.video)
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: const BoxDecoration(
                          color: Tk.orange,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          size: 22,
                          color: Tk.ink,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: wide ? 56 : 40,
            child: Row(
              children: [
                Text(
                  (i + 1).toString().padLeft(2, '0'),
                  style: serif(wide ? 30 : 20, color: Tk.orange, height: 1),
                ),
                const Spacer(),
                Text(
                  '/ ${widget.total.toString().padLeft(2, '0')}',
                  style: mono(wide ? 12 : 10, color: Tk.ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    // Strip of tape pinning the card to the wall.
    final tape = Positioned(
      top: wide ? -14 : -9,
      left: 0,
      right: 0,
      child: Center(
        child: Transform.rotate(
          angle: (i.isEven ? -6 : 5) * math.pi / 180,
          child: Container(
            width: wide ? 92 : 56,
            height: wide ? 28 : 18,
            color: _tapes[i % 6].withValues(alpha: 0.88),
          ),
        ),
      ),
    );

    return Semantics(
      link: true,
      label: label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: post.permalink.isEmpty ? null : () => _open(post.permalink),
          child: AnimatedScale(
            duration: Duration(milliseconds: calm ? 0 : 300),
            curve: Curves.easeOutBack,
            scale: _hover ? 1.06 : 1,
            child: TweenAnimationBuilder<double>(
              duration: Duration(milliseconds: calm ? 0 : 300),
              curve: Curves.easeOutBack,
              tween: Tween(end: tilt),
              builder: (_, a, child) =>
                  Transform.rotate(angle: a, child: child),
              child: Stack(clipBehavior: Clip.none, children: [card, tape]),
            ),
          ),
        ),
      ),
    );
  }
}

class _FollowButton extends StatefulWidget {
  const _FollowButton({required this.url, required this.handle});
  final String url;
  final String handle;
  @override
  State<_FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<_FollowButton> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: 'Follow ${widget.handle} on Instagram',
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: () => _open(widget.url),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
            decoration: BoxDecoration(
              color: _hover ? Tk.gold : Tk.orange,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Follow ${widget.handle}',
                  style: sans(17, weight: 650, color: Tk.ink, height: 1.2),
                ),
                const SizedBox(width: 10),
                AnimatedRotation(
                  duration: const Duration(milliseconds: 220),
                  turns: _hover ? 0.125 : 0,
                  child: const Icon(
                    Icons.arrow_outward_rounded,
                    size: 20,
                    color: Tk.ink,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------------- contact

class _Contact extends StatelessWidget {
  const _Contact({required this.wide});
  final bool wide;
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return _Frame(
      vertical: wide ? 128 : 72,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Reveal(child: _Index('05', 'Contact')),
          const SizedBox(height: 28),
          Reveal(
            delay: 80,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "Let's ",
                    style: serif((w * 0.12).clamp(56.0, 168.0)),
                  ),
                  TextSpan(
                    text: 'execute.',
                    style: serif(
                      (w * 0.12).clamp(56.0, 168.0),
                      color: Tk.orange,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Reveal(
            delay: 140,
            child: Text(
              'Open to networking, side projects and a good pickup game.',
              style: sans(wide ? 20 : 17, color: Tk.muted),
            ),
          ),
          const SizedBox(height: 48),
          for (var i = 0; i < profile.links.length; i++)
            Reveal(
              delay: 60 * i,
              child: _LinkRow(link: profile.links[i], wide: wide),
            ),
          Container(height: 1, color: Tk.border),
        ],
      ),
    );
  }
}

class _LinkRow extends StatefulWidget {
  const _LinkRow({required this.link, required this.wide});
  final Link link;
  final bool wide;
  @override
  State<_LinkRow> createState() => _LinkRowState();
}

class _LinkRowState extends State<_LinkRow> {
  bool _hover = false;

  String get _handle {
    final u = Uri.parse(widget.link.url);
    final path = u.pathSegments.where((s) => s.isNotEmpty).join('/');
    return path.isEmpty ? u.host : '${u.host}/$path';
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: Semantics(
        link: true,
        label: widget.link.label,
        child: GestureDetector(
          onTap: () => _open(widget.link.url),
          child: Container(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: Tk.border)),
            ),
            padding: const EdgeInsets.symmetric(vertical: 22),
            child: Row(
              children: [
                AnimatedPadding(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  padding: EdgeInsets.only(left: _hover ? 16 : 0),
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 220),
                    style: serif(
                      widget.wide ? 44 : 30,
                      color: _hover ? Tk.orange : Tk.cream,
                      height: 1.1,
                    ),
                    child: Text(widget.link.label),
                  ),
                ),
                const Spacer(),
                if (widget.wide)
                  Text(
                    _handle,
                    style: mono(13, color: _hover ? Tk.cream : Tk.muted),
                  ),
                const SizedBox(width: 20),
                AnimatedRotation(
                  duration: const Duration(milliseconds: 220),
                  turns: _hover ? 0 : -0.125,
                  child: Icon(
                    Icons.arrow_forward_rounded,
                    size: 28,
                    color: _hover ? Tk.orange : Tk.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------- footer

class _Footer extends StatelessWidget {
  const _Footer();
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return Container(
      width: double.infinity,
      color: Tk.orange,
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        children: [
          _Frame(
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: 8,
              spacing: 24,
              children: [
                Text(
                  '© ${DateTime.now().year} ${profile.name}',
                  style: mono(13, color: Tk.ink),
                ),
                Text(
                  'BUILT WITH FLUTTER IN JOHOR & SINGAPORE',
                  style: mono(13, color: Tk.ink),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // giant wordmark bleeding off the bottom edge
          ClipRect(
            child: Align(
              alignment: Alignment.topCenter,
              heightFactor: 0.72,
              child: Text(
                'raf.',
                maxLines: 1,
                style: serif(
                  (w * 0.42).clamp(140.0, 520.0),
                  color: Tk.ink,
                  height: 1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
