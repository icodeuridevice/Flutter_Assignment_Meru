import 'package:contacts_manager/core/network/api_exception.dart';
import 'package:contacts_manager/features/contacts/data/datasources/contacts_remote_data_source.dart';
import 'package:contacts_manager/features/contacts/data/models/user_dto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fetchUsers parses its page and sends skip/limit parameters', () async {
    RequestOptions? request;
    final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            request = options;
            handler.resolve(
              Response<Map<String, dynamic>>(
                requestOptions: options,
                data: {
                  'users': [
                    {
                      'id': 4,
                      'firstName': 'Lin',
                      'lastName': 'Chen',
                      'email': 'lin@example.com',
                      'phone': '+1 555 123 4567',
                    },
                  ],
                  'total': 50,
                  'skip': 20,
                  'limit': 1,
                },
              ),
            );
          },
        ),
      );

    final page = await DioContactsRemoteDataSource(dio: dio)
        .fetchUsers(skip: 20, limit: 1);

    expect(page.users.single.firstName, 'Lin');
    expect(page.total, 50);
    expect(request?.path, '/users');
    expect(request?.queryParameters, {'skip': 20, 'limit': 1});
  });

  test('maps Dio connection failures to a typed API exception', () async {
    final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'))
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) => handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.connectionError,
              message: 'offline',
            ),
          ),
        ),
      );

    await expectLater(
      DioContactsRemoteDataSource(dio: dio).fetchUsers(skip: 0, limit: 20),
      throwsA(
        isA<ApiException>().having(
          (error) => error.type,
          'failure type',
          ApiFailureType.connection,
        ),
      ),
    );
  });

  test(
    'create, update and delete target DummyJSON mutation endpoints',
    () async {
      final requests = <RequestOptions>[];
      final dio = Dio(BaseOptions(baseUrl: 'https://dummyjson.com'))
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              requests.add(options);
              final responseData = options.method == 'DELETE'
                  ? {'id': 9, 'isDeleted': true}
                  : {
                      'id': 9,
                      'firstName': 'Lin',
                      'lastName': 'Chen',
                      'email': 'lin@example.com',
                      'phone': '+1 555 123 4567',
                    };
              handler.resolve(
                Response<Map<String, dynamic>>(
                  requestOptions: options,
                  data: responseData,
                ),
              );
            },
          ),
        );
      final source = DioContactsRemoteDataSource(dio: dio);

      const values = <String, Object?>{
        'firstName': 'Lin',
        'email': 'lin@example.com',
      };
      final created = await source.createUser(values);
      final updated = await source.updateUser(9, values);
      await source.deleteUser(9);

      expect(created, isA<UserDto>());
      expect(updated.id, 9);
      expect(requests.map((request) => request.path), [
        '/users/add',
        '/users/9',
        '/users/9',
      ]);
      expect(requests.map((request) => request.method), [
        'POST',
        'PUT',
        'DELETE',
      ]);
      expect(requests.first.data, values);
    },
  );
}
