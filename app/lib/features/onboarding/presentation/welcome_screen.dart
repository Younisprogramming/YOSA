import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/slide_deck.dart';

/// Value proposition carousel.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SlideDeck(
      onDone: () => context.go('/name'),
      slides: [
        Slide(
          icon: Icons.local_fire_department_outlined,
          title: l10n.slide1Title,
          body: l10n.slide1Body,
        ),
        Slide(
          icon: Icons.fitness_center,
          title: l10n.slide2Title,
          body: l10n.slide2Body,
        ),
        Slide(
          icon: Icons.event_available_outlined,
          title: l10n.slide3Title,
          body: l10n.slide3Body,
        ),
      ],
    );
  }
}
