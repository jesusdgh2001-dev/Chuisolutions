import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const ChuiApp());
}

class ChuiApp extends StatelessWidget {
  const ChuiApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF2A4C70);
    const accentOrange = Color(0xFFE1974E);
    const backgroundGrey = Color(0xFF9FA0A1);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chui Solutions',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryBlue,
          primary: primaryBlue,
          secondary: accentOrange,
          background: backgroundGrey.withOpacity(0.06),
        ),
        scaffoldBackgroundColor: backgroundGrey.withOpacity(0.06),
        useMaterial3: true,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 0.2,
          ),
          titleLarge: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: const [
            HeroSection(),
            ServicesSection(),
            AboutSection(),
            ContactSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }
}

/// ================= HERO =================

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF101822), Color(0xFF2A4C70)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: isMobile
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        _HeroLogo(),
                        SizedBox(height: 32),
                        _HeroText(),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Expanded(child: _HeroText()),
                        SizedBox(width: 32),
                        _HeroLogo(),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}

class _HeroLogo extends StatelessWidget {
  const _HeroLogo();

  @override
  Widget build(BuildContext context) {
    const accentOrange = Color(0xFFE1974E);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: accentOrange.withOpacity(0.6),
            blurRadius: 40,
            spreadRadius: 5,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 90,
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Image.asset('assets/logo.png', fit: BoxFit.contain),
        ),
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText();

  @override
  Widget build(BuildContext context) {
    const accentOrange = Color(0xFFE1974E);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Chui Solutions',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(color: Colors.white),
        ),
        const SizedBox(height: 12),
        const Text(
          'Soluciones digitales a la medida: Apps móviles, páginas web, diseño gráfico y marketing digital.',
          style: TextStyle(color: Colors.white70, fontSize: 18),
        ),
        const SizedBox(height: 24),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          children: [
            FilledButton(
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 16,
                ),
                backgroundColor: accentOrange,
              ),
              onPressed: () {},
              child: const Text(
                'Quiero un proyecto',
                style: TextStyle(fontSize: 16),
              ),
            ),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: accentOrange.withOpacity(0.7)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
              ),
              onPressed: () {},
              child: const Text(
                'Ver servicios',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// ================= SERVICIOS =================

class Service {
  final IconData icon;
  final String title;
  final String description;
  final String imagePath;
  final Color tint; // tono sutil opcional como tu marca

  const Service(
    this.icon,
    this.title,
    this.description, {
    required this.imagePath,
    required this.tint,
  });
}

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF2A4C70);
    const mutedText = Color(0xFF757575);

    const services = [
      Service(
        Icons.phone_iphone,
        'Desarrollo de Apps Móviles',
        'Creamos aplicaciones móviles nativas e híbridas, intuitivas y de alto rendimiento.',
        imagePath: 'assets/autolavado.png',
        tint: Color(0xFFFFF1E5),
      ),
      Service(
        Icons.language,
        'Desarrollo Web',
        'Construimos sitios y plataformas web responsivas, rápidas y optimizadas para SEO.',
        imagePath: 'assets/ferreteria.png',
        tint: Color(0xFFEAF3FF),
      ),
      Service(
        Icons.brush,
        'Diseño Gráfico y Branding',
        'Creamos identidades visuales memorables que conectan con tu audiencia objetivo.',
        imagePath: 'assets/diseño grafico.png',
        tint: Color(0xFFF9ECFF),
      ),
      Service(
        Icons.campaign,
        'Marketing Digital',
        'Estrategias basadas en datos que aumentan visibilidad online e impulsan conversiones.',
        imagePath: 'assets/diseño grafico2.png',
        tint: Color(0xFFEAF9F1),
      ),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Nuestros Servicios Digitales',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: primaryBlue,
                  fontWeight: FontWeight.w800,
                  fontSize: 34,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Construimos soluciones digitales potentes para elevar tu marca.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: mutedText),
              ),
              const SizedBox(height: 36),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 800;
                  final crossAxisCount = isMobile ? 1 : 2;

                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: isMobile ? 0.85 : 1.15,
                    children: services
                        .map((service) => ServiceCard(service: service))
                        .toList(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Card estilo Tailwind (img 16:9 + texto abajo + hover sombra)
class ServiceCard extends StatefulWidget {
  final Service service;

  const ServiceCard({super.key, required this.service});

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF2A4C70);
    const mutedText = Color(0xFF757575);

    final s = widget.service;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(_hovered ? 0.18 : 0.06),
              blurRadius: _hovered ? 26 : 10,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Imagen superior 16:9 (como aspect-video bg-cover)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: s.tint.withOpacity(0.35), // tinte sutil de marca
                  child: Image.asset(
                    s.imagePath,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),

              // Contenido inferior
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.title,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: primaryBlue,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        s.description,
                        style: const TextStyle(
                          fontSize: 15,
                          color: mutedText,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 14),

                      InkWell(
                        onTap: () {
                          // luego aquí navegas a detalle del servicio
                        },
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Ver más',
                              style: TextStyle(
                                color: primaryBlue,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(width: 6),
                            AnimatedSlide(
                              duration: const Duration(milliseconds: 220),
                              curve: Curves.easeOut,
                              offset: _hovered
                                  ? const Offset(0.15, 0)
                                  : Offset.zero,
                              child: const Icon(
                                Icons.arrow_forward,
                                size: 16,
                                color: primaryBlue,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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

/// ================= ABOUT =================

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF2A4C70);

    return Container(
      color: primaryBlue.withOpacity(0.02),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '¿Quiénes somos?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: primaryBlue,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'En Chui Solutions combinamos tecnología y diseño para crear soluciones digitales '
                'que realmente aportan valor a tu negocio. Trabajamos contigo desde la idea hasta '
                'el lanzamiento, cuidando cada detalle del proceso.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ================= CONTACTO =================

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(
      uri,
      mode: LaunchMode.platformDefault,
      webOnlyWindowName: '_blank',
    );
    if (!ok) {
      debugPrint('No se pudo abrir: $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF2A4C70);
    const accentOrange = Color(0xFFE1974E);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 72),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Contáctanos',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: primaryBlue,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Comunicate con nosotros por cualquiera de estas opciones:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 28),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 18,
                runSpacing: 18,
                children: [
                  _ContactButton(
                    assetIcon: 'assets/instagram.png',
                    label: 'Instagram',
                    color: const Color(0xFFE1306C),
                    onTap: () =>
                        _openUrl('https://instagram.com/CHUISOLUTIONS'),
                  ),
                  _ContactButton(
                    assetIcon: 'assets/whatsapp.png',
                    label: 'WhatsApp',
                    color: const Color(0xFF25D366),
                    onTap: () => _openUrl(
                      'https://wa.me/584124338810?text=Hola%20Chui%20Solutions',
                    ),
                  ),
                  _ContactButton(
                    assetIcon: 'assets/gmail.png',
                    label: 'Gmail',
                    color: accentOrange,
                    onTap: () => _openUrl(
                      'mailto:chuisolutions01@gmail.com?subject=Proyecto%20Chui%20Solutions&body=Hola,%20quisiera%20cotizar...',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactButton extends StatefulWidget {
  final String assetIcon; // <-- ahora es un asset
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ContactButton({
    required this.assetIcon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  State<_ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<_ContactButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovered ? 1.06 : 1.0,
        duration: const Duration(milliseconds: 160),
        curve: Curves.easeOut,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: 180,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: widget.color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: widget.color.withOpacity(0.55)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  widget.assetIcon,
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 10),
                Text(
                  widget.label,
                  style: TextStyle(
                    color: widget.color,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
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

/// ================= FOOTER =================

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryBlue = Color(0xFF2A4C70);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      color: primaryBlue,
      child: const Center(
        child: Text(
          '© 2025 Chui Solutions · Servicios digitales',
          style: TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
