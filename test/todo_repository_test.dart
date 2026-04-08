import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:mocktesting/repositories/todo_repository.dart';
import 'package:mocktesting/repositories/todo_repository_impl.dart';
import 'package:mocktesting/services/api_client.dart';
import 'package:mocktesting/services/local_db.dart';

class MockApiClient extends Mock implements ApiClient {}

class MockLocalDb extends Mock implements LocalDb {}

void main() {
  late MockApiClient mockApiClient;
  late MockLocalDb mockLocalDb;
  late TodoRepository repository;

  setUp(() {
    mockApiClient = MockApiClient();
    mockLocalDb = MockLocalDb();

    repository = TodoRepositoryImpl(
      apiClient: mockApiClient,
      localDb: mockLocalDb,
    );
  });

  test('login saves token to db', () async {
    when(() => mockApiClient.login('test@mail.com', '1234'))
        .thenAnswer((_) async => {'token': 'fake-token'});

    when(() => mockLocalDb.saveToken('fake-token'))
        .thenAnswer((_) async {});

    await repository.login('test@mail.com', '1234');

    verify(() => mockApiClient.login('test@mail.com', '1234')).called(1);
    verify(() => mockLocalDb.saveToken('fake-token')).called(1);
  });

  test('loadTodos returns list from api', () async {
    when(() => mockLocalDb.getToken()).thenAnswer((_) async => 'fake-token');
    when(() => mockApiClient.fetchTodos('fake-token')).thenAnswer(
      (_) async => [
        {'id': 1, 'title': 'Milk'},
        {'id': 2, 'title': 'Bread'},
      ],
    );

    final result = await repository.loadTodos();

    expect(result.length, 2);
    expect(result[0].title, 'Milk');
    expect(result[1].title, 'Bread');

    verify(() => mockLocalDb.getToken()).called(1);
    verify(() => mockApiClient.fetchTodos('fake-token')).called(1);
  });

  test('addTodo returns created item', () async {
    when(() => mockLocalDb.getToken()).thenAnswer((_) async => 'fake-token');
    when(() => mockApiClient.addTodo('fake-token', 'Eggs')).thenAnswer(
      (_) async => {'id': 3, 'title': 'Eggs'},
    );

    final result = await repository.addTodo('Eggs');

    expect(result.id, 3);
    expect(result.title, 'Eggs');

    verify(() => mockLocalDb.getToken()).called(1);
    verify(() => mockApiClient.addTodo('fake-token', 'Eggs')).called(1);
  });

  test('logout clears token', () async {
    when(() => mockLocalDb.clearToken()).thenAnswer((_) async {});

    await repository.logout();

    verify(() => mockLocalDb.clearToken()).called(1);
  });
}