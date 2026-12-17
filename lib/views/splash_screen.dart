import 'package:material_ui/material_ui.dart';

import '../controllers/splash_controller.dart';
import '../services/local_app_storage.dart';
import '../theme/app_colors.dart';
import '../views/get_started_screen.dart';
import '../views/home_screen.dart';
import '../widgets/splash_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final SplashController _controller;
  late final LocalAppStorage _storage;
  late final Future<AppSnapshot> _snapshotFuture;
  bool _isOpeningNextScreen = false;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _storage = LocalAppStorage();
    _snapshotFuture = _storage.load();
    _controller = SplashController()..addListener(_openGetStartedScreen);
    _controller.start();
  }

  void _openGetStartedScreen() {
    if (!_controller.isComplete || _isOpeningNextScreen) return;
    _isOpeningNextScreen = true;
    _openSavedApp();
  }

  Future<void> _openSavedApp() async {
    try {
      final snapshot = await _snapshotFuture;
      if (!mounted) return;
      final nextScreen = snapshot.profile == null
          ? GetStartedScreen(storage: _storage, initialData: snapshot)
          : HomeScreen(
              profile: snapshot.profile!,
              initialTasks: snapshot.tasks,
              initialCategories: snapshot.categories,
              storage: _storage,
            );
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute<void>(builder: (_) => nextScreen));
    } catch (error, stackTrace) {
      if (!mounted) return;
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'todo app persistence',
          context: ErrorDescription('while loading saved app data'),
        ),
      );
      setState(() => _loadError = error);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.background,
    body: SafeArea(
      child: Center(
        child: _loadError == null
            ? const SplashLogo()
            : const Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Could not load your saved app data.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.white),
                ),
              ),
      ),
    ),
  );
}
