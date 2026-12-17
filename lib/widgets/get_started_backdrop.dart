import 'package:material_ui/material_ui.dart';

class GetStartedBackdrop extends StatelessWidget {
  const GetStartedBackdrop({super.key});

  @override
  Widget build(BuildContext context) => Image.asset(
        'assets/get_started_bands.png',
        fit: BoxFit.fill,
        filterQuality: FilterQuality.high,
      );
}
