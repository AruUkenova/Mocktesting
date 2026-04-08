import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:mocktesting/di/locator.dart';
import 'package:mocktesting/main.dart' as app;

import 'fakes/fake_api_client.dart';
import 'fakes/fake_db.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login -> list -> add -> logout', (tester) async {
    final fakeApi = FakeApiClient();
    final fakeDb = FakeDb();

    await setupTestDependencies(
      apiClient: fakeApi,
      localDb: fakeDb,
    );

    runApp(const app.MyApp());
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('loginButton')), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('emailField')),
      'test@mail.com',
    );
    await tester.enterText(
      find.byKey(const Key('passwordField')),
      '1234',
    );
    await tester.tap(find.byKey(const Key('loginButton')));
    await tester.pumpAndSettle();

    expect(find.text('Milk'), findsOneWidget);
    expect(find.text('Bread'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('addTodoField')),
      'Eggs',
    );
    await tester.tap(find.byKey(const Key('addTodoButton')));
    await tester.pumpAndSettle();

    expect(find.text('Eggs'), findsOneWidget);

    await tester.tap(find.byKey(const Key('logoutButton')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('loginButton')), findsOneWidget);

    expect(fakeApi.loginCalled, true);
    expect(fakeApi.fetchTodosCalled, true);
    expect(fakeApi.addTodoCalled, true);
  });
}