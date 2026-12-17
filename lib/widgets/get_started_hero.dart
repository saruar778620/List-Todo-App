import 'package:material_ui/material_ui.dart';

class GetStartedHero extends StatelessWidget {
  const GetStartedHero({super.key});

  @override
  Widget build(BuildContext context) => Image.asset(
        'assets/get_started_character.png',
        fit: BoxFit.contain,
        alignment: Alignment.topCenter,
        filterQuality: FilterQuality.high,
      );
}
