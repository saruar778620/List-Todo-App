import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:list_todo_app/main.dart';
import 'package:list_todo_app/views/home_screen.dart';
import 'package:list_todo_app/models/task.dart';
import 'package:list_todo_app/views/search_results_screen.dart';
import 'package:list_todo_app/services/local_app_storage.dart';
import 'package:list_todo_app/views/splash_screen.dart';
import 'package:list_todo_app/models/user_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:list_todo_app/theme/app_colors.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('opens name entry after Get Started', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Start'));
    await tester.pumpAndSettle();

    expect(find.text('What is Your Name ?'), findsOneWidget);
    expect(
      find.text(
        "Please provide your name, which we'll use for\n"
        'display and personalize your to-do experience.',
      ),
      findsOneWidget,
    );
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Enter Your Name'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('name-entry-field')),
      'Listodo Asu',
    );
    await tester.pump();
    expect(find.text('Listodo Asu'), findsOneWidget);
    expect(
      tester
          .widget<FilledButton>(find.widgetWithText(FilledButton, 'Get Start'))
          .onPressed,
      isNotNull,
    );

    await tester.tap(find.text('Get Start'));
    await tester.pumpAndSettle();
    expect(find.text('Your task box is empty.'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('add-task-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('new-task-title')),
      'Finish project',
    );
    await tester.pump();
    await tester.tap(find.text('Add New task'));
    await tester.pumpAndSettle();

    expect(find.text('Your task box is empty.'), findsNothing);
    expect(find.text('Today task'), findsOneWidget);
    expect(find.text('Finish project'), findsOneWidget);
    await tester.enterText(
      find.descendant(
        of: find.byKey(const ValueKey('home-search-field')),
        matching: find.byType(TextField),
      ),
      'finish',
    );
    await tester.pumpAndSettle();
    expect(find.text('Finish project'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('search-results-input')), findsOneWidget);
    expect(find.text('Finish project'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Finish project'));
    await tester.pumpAndSettle();
    expect(find.text('Category'), findsOneWidget);
    expect(find.text('Work'), findsOneWidget);
    expect(find.text('Due Date'), findsOneWidget);
    expect(find.text('Time'), findsOneWidget);
    expect(find.text('Priority'), findsOneWidget);
    expect(find.text('High'), findsOneWidget);
    expect(find.text('Notify me'), findsOneWidget);
    expect(
      tester
          .widget<Switch>(
            find.byKey(const ValueKey('task-notification-switch')),
          )
          .value,
      isTrue,
    );
    await tester.tap(find.byKey(const ValueKey('task-info-title-edit')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('task-title-edit-field')),
      'Finish Flutter project',
    );
    await tester.tap(find.byKey(const ValueKey('task-title-edit-save')));
    await tester.pumpAndSettle();
    expect(find.text('Finish Flutter project'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('task-priority-menu')));
    await tester.pumpAndSettle();
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Low'), findsOneWidget);
    await tester.tap(find.text('Medium'));
    await tester.pumpAndSettle();
    expect(find.text('Medium'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('task-notification-switch')));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<Switch>(
            find.byKey(const ValueKey('task-notification-switch')),
          )
          .value,
      isFalse,
    );
    await tester.tap(find.byKey(const ValueKey('task-info-delete')));
    await tester.pumpAndSettle();
    expect(find.text('Are You Sure?'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('cancel-delete-task')));
    await tester.pumpAndSettle();
    expect(find.text('Are You Sure?'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('task-info-back')));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('add-category-button')));
    await tester.pumpAndSettle();
    expect(find.text('Add New Category'), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('new-category-name')),
      'Study',
    );
    await tester.pump();
    await tester.tap(find.text('Add New Category'));
    await tester.pumpAndSettle();
    await tester.pump();
    expect(find.text('Study'), findsOneWidget);
  });

  testWidgets('reopens with the saved profile and tasks', (
    WidgetTester tester,
  ) async {
    final storage = LocalAppStorage();
    await storage.saveProfile(
      const UserProfile(name: 'Saruar', avatarAsset: 'assets/mail.png'),
    );
    await storage.saveHomeState(const [], const ['Work', 'Personal']);

    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('What is Your Name ?'), findsNothing);
    expect(find.text('Your task box is empty.'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('add-task-button')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('new-task-title')),
      'Saved task',
    );
    await tester.pump();
    await tester.tap(find.text('Add New task'));
    await tester.pumpAndSettle();
    expect(find.text('Saved task'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('open-settings')));
    await tester.pumpAndSettle();
    expect(find.text('Saruar'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('edit-settings-name')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('edit-profile-name')),
      'Saru',
    );
    await tester.tap(find.byKey(const ValueKey('edit-profile-save')));
    await tester.pumpAndSettle();
    expect(find.text('Saru'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('settings-back')));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const MaterialApp(home: SplashScreen()));
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Saved task'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('open-settings')));
    await tester.pumpAndSettle();
    expect(find.text('Saru'), findsOneWidget);
  });

  testWidgets('shows the empty state when home has no tasks', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Your task box is empty.'), findsOneWidget);
    expect(
      find.text("Once you create a new task, you'll\nsee it listed here"),
      findsOneWidget,
    );
    expect(find.text('Future'), findsNothing);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('opens Calendar with a selectable month grid', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byKey(const ValueKey('calendar-tab')));
    await tester.pumpAndSettle();

    final calendarTab = tester.renderObject<RenderBox>(
      find.byKey(const ValueKey('calendar-tab')),
    );
    final indicator = tester.renderObject<RenderBox>(
      find.byKey(const ValueKey('navigation-indicator')),
    );
    final calendarTabCenter =
        calendarTab.localToGlobal(Offset.zero).dx + calendarTab.size.width / 2;
    final indicatorCenter =
        indicator.localToGlobal(Offset.zero).dx + indicator.size.width / 2;
    expect(indicatorCenter, closeTo(calendarTabCenter, 0.1));

    final today = DateTime.now();
    expect(
      find.byKey(
        ValueKey('calendar-date-${today.year}-${today.month}-${today.day}'),
      ),
      findsOneWidget,
    );
    expect(find.text('Your Task'), findsOneWidget);
    expect(find.text('No tasks for this date.'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('calendar-next-month')));
    await tester.pumpAndSettle();
    final nextMonth = DateTime(today.year, today.month + 1);
    final lastDayOfNextMonth = DateTime(
      nextMonth.year,
      nextMonth.month + 1,
      0,
    ).day;
    final selectedDay = today.day > lastDayOfNextMonth
        ? lastDayOfNextMonth
        : today.day;
    expect(
      find.byKey(
        ValueKey(
          'calendar-date-${nextMonth.year}-${nextMonth.month}-$selectedDay',
        ),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('home-tab')));
    await tester.pumpAndSettle();
    expect(find.text('Try to find task...'), findsOneWidget);
  });

  testWidgets('keeps today yellow and outlines the selected date white', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));
    await tester.tap(find.byKey(const ValueKey('calendar-tab')));
    await tester.pumpAndSettle();

    final today = DateTime.now();
    final otherDay = DateTime(today.year, today.month, today.day == 1 ? 2 : 1);
    Finder dateCell(DateTime date) => find.byKey(
      ValueKey('calendar-date-${date.year}-${date.month}-${date.day}'),
    );
    Material dateCircle(DateTime date) => tester.widget<Material>(
      find.ancestor(of: dateCell(date), matching: find.byType(Material)).first,
    );

    expect(dateCircle(today).color, AppColors.yellow);
    await tester.tap(dateCell(otherDay));
    await tester.pumpAndSettle();

    expect(dateCircle(today).color, AppColors.yellow);
    final selectedCircle = dateCircle(otherDay);
    expect(selectedCircle.color, Colors.transparent);
    expect((selectedCircle.shape as CircleBorder).side.color, AppColors.white);
  });

  testWidgets('shows scratch on a fully completed task date', (
    WidgetTester tester,
  ) async {
    final today = DateTime.now();
    final completedDate = DateTime(
      today.year,
      today.month,
      today.day - 1,
    );
    final completedDateOnly = DateTime(
      completedDate.year,
      completedDate.month,
      completedDate.day,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: HomeScreen(
          initialTasks: [
            Task(
              id: 'completed-task',
              title: 'Completed task',
              dueDate: completedDateOnly,
              section: TaskSection.previous,
              category: 'Work',
              isCompleted: true,
            ),
          ],
        ),
      ),
    );
    await tester.tap(find.byKey(const ValueKey('calendar-tab')));
    await tester.pumpAndSettle();

    expect(
      find.byKey(
        ValueKey(
          'calendar-scratch-${completedDateOnly.year}-${completedDateOnly.month}-${completedDateOnly.day}',
        ),
      ),
      findsOneWidget,
    );

    expect(
      find.byKey(
        ValueKey(
          'calendar-scratch-${today.year}-${today.month}-${today.day}',
        ),
      ),
      findsNothing,
    );
  });

  testWidgets('opens the Category management screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byKey(const ValueKey('category-tab')));
    await tester.pumpAndSettle();

    expect(find.text('Manage Categories'), findsOneWidget);
    expect(find.text('Categories display on homepage'), findsOneWidget);
    expect(find.text('Work'), findsOneWidget);
    expect(find.text('Personal'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('create-category-button')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('new-category-name')), findsOneWidget);
  });

  testWidgets('shows styled Edit and Delete category actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byKey(const ValueKey('category-tab')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('category-actions-Work')));
    await tester.pumpAndSettle();

    expect(find.text('Edit'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('Delete')).style?.color,
      const Color(0xFFFF5959),
    );

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('new-category-name')), findsOneWidget);
    expect(find.text('Save Category'), findsOneWidget);
  });

  testWidgets('opens Graph and switches the chart period', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byKey(const ValueKey('graph-tab')));
    await tester.pumpAndSettle();

    expect(find.text('Completed task'), findsOneWidget);
    expect(find.text('This week'), findsOneWidget);
    expect(find.text('Completed Tasks'), findsOneWidget);
    expect(find.text('Pending Task'), findsOneWidget);
    expect(find.text('Sun'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('graph-period-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('This month').last);
    await tester.pumpAndSettle();

    expect(find.text('This month'), findsOneWidget);
    expect(find.text('W1'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('graph-period-selector')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('This year').last);
    await tester.pumpAndSettle();
    expect(find.text('This year'), findsOneWidget);
    expect(find.text('Jan'), findsOneWidget);
  });

  testWidgets('opens Settings and toggles notification', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.tap(find.byKey(const ValueKey('open-settings')));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Customize'), findsOneWidget);
    expect(find.text('Edit Your Name'), findsOneWidget);
    expect(find.text('Notification'), findsOneWidget);
    expect(find.text('Import Data'), findsOneWidget);
    expect(find.text('Export data'), findsOneWidget);
    expect(find.text('Version: 0.10.10'), findsOneWidget);

    final notificationSwitch = tester.widget<Switch>(
      find.byKey(const ValueKey('settings-notification-switch')),
    );
    expect(notificationSwitch.value, isTrue);

    await tester.tap(
      find.byKey(const ValueKey('settings-notification-switch')),
    );
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<Switch>(
            find.byKey(const ValueKey('settings-notification-switch')),
          )
          .value,
      isFalse,
    );

    await tester.tap(find.byKey(const ValueKey('edit-settings-name')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('edit-profile-name')),
      'New Name',
    );
    await tester.tap(find.text('Fulan'));
    await tester.tap(find.byKey(const ValueKey('edit-profile-save')));
    await tester.pumpAndSettle();
    expect(find.text('New Name'), findsOneWidget);
    expect(find.text('Character'), findsNothing);
    expect(
      tester.widget<Image>(find.byType(Image)).image,
      isA<AssetImage>().having(
        (image) => image.assetName,
        'assetName',
        'assets/Fulan.png',
      ),
    );

    await tester.tap(find.byKey(const ValueKey('settings-back')));
    await tester.pumpAndSettle();
    expect(find.text('Try to find task...'), findsOneWidget);
  });

  testWidgets('searches and clears task results with keyboard input', (
    WidgetTester tester,
  ) async {
    final tasks = [
      Task(
        id: 'housework',
        title: 'Doing housework',
        dueDate: DateTime(2026, 12, 16),
        section: TaskSection.future,
        category: 'Work',
      ),
      Task(
        id: 'study',
        title: 'Make a studying plan',
        dueDate: DateTime(2026, 12, 16),
        section: TaskSection.future,
        category: 'Personal',
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: SearchResultsScreen(
          tasks: tasks,
          initialQuery: '',
          onTaskChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Doing housework'), findsOneWidget);
    expect(find.text('Make a studying plan'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('search-results-input')),
      'study',
    );
    await tester.pumpAndSettle();
    expect(find.text('Make a studying plan'), findsOneWidget);
    expect(find.text('Doing housework'), findsNothing);
    expect(find.text('Suggestions'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('clear-search-results')));
    await tester.pumpAndSettle();
    expect(find.text('Doing housework'), findsOneWidget);
    expect(find.text('Make a studying plan'), findsOneWidget);
    expect(find.text('Suggestions'), findsNothing);
  });
}
