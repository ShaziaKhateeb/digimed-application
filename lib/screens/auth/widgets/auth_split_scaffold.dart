import 'package:flutter/material.dart';

class AuthSplitScaffold extends StatelessWidget {
  const AuthSplitScaffold({
    super.key,
    required this.formCard,
    this.heading,
    this.subheading,
    this.illustration,
    this.accentColor = const Color(0xFF6C63FF), // soft purple
  });

  final Widget formCard;
  final String? heading;
  final String? subheading;
  final Widget? illustration;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 900;

    // Whole-page background tint to match inspiration
    return Scaffold(
      backgroundColor: const Color(0xFFE9E9F5),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: isWide
                  ? Row(
                      children: [
                        // LEFT PANEL
                        Expanded(
                          child: _LeftPanel(
                            heading: heading,
                            subheading: subheading,
                            accentColor: accentColor,
                            illustration: illustration,
                          ),
                        ),
                        const SizedBox(width: 20),
                        // RIGHT CARD (FORM)
                        Expanded(child: _RightCard(child: formCard)),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          _LeftPanel(
                            heading: heading,
                            subheading: subheading,
                            accentColor: accentColor,
                            illustration: illustration,
                          ),
                          const SizedBox(height: 16),
                          _RightCard(child: formCard),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LeftPanel extends StatelessWidget {
  const _LeftPanel({
    required this.heading,
    required this.subheading,
    required this.accentColor,
    required this.illustration,
  });

  final String? heading;
  final String? subheading;
  final Color accentColor;
  final Widget? illustration;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 520,
      decoration: BoxDecoration(
        color: accentColor,
        borderRadius: BorderRadius.circular(28),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 28),
      child: Row(
        children: [
          // copy block
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _PillIcon(),
                const SizedBox(height: 20),
                Text(
                  heading ?? "We at MediCare are\nalways fully focused on\nhelping your child.",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subheading != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    subheading!,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
                const Spacer(),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // illustration placeholder
          Expanded(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: illustration ??
                  const _Stethoscope(),
            ),
          ),
        ],
      ),
    );
  }
}

class _RightCard extends StatelessWidget {
  const _RightCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 520,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(color: Color(0x22000000), blurRadius: 20, offset: Offset(0, 10)),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 28),
      child: child,
    );
  }
}

class _PillIcon extends StatelessWidget {
  const _PillIcon();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Padding(
        padding: EdgeInsets.all(8),
        child: Icon(Icons.medication_liquid, color: Colors.white, size: 20),
      ),
    );
  }
}

/// simple vector-ish placeholder. Swap with your SVG/PNG later.
class _Stethoscope extends StatelessWidget {
  const _Stethoscope();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 180,
            height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFF574FE8).withOpacity(0.25),
              borderRadius: BorderRadius.circular(60),
            ),
          ),
          Icon(Icons.medical_services, size: 140, color: const Color(0xFF3B2FA4).withOpacity(0.9)),
        ],
      ),
    );
  }
}
