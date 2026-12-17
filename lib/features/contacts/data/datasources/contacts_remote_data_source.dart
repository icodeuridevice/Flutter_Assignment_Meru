import 'package:contacts_manager/core/network/api_exception.dart';
import 'package:contacts_manager/features/contacts/data/models/user_dto.dart';
import 'package:dio/dio.dart';

abstract interface class ContactsRemoteDataSource {
  Future<UserPageDto> fetchUsers({required int skip, required int limit});

  Future<UserPageDto> searchUsers(String query);

  Future<UserDto> fetchUser(int id);

  Future<UserDto> createUser(Map<String, Object?> values);

  Future<UserDto> updateUser(int id, Map<String, Object?> values);

  Future<void> deleteUser(int id);
}

class DioContactsRemoteDataSource implements ContactsRemoteDataSource {
  DioContactsRemoteDataSource({Dio? dio}) : _dio = dio ?? _createDio();

  final Dio _dio;

  static Dio _createDio() => Dio(
    BaseOptions(
      baseUrl: 'https://dummyjson.com',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 10),
      responseType: ResponseType.json,
    ),
  );

  @override
  Future<UserPageDto> fetchUsers({required int skip, required int limit}) =>
      _request(() async {
        final response = await _dio.get<Map<String, dynamic>>(
          '/users',
          queryParameters: {'skip': skip, 'limit': limit},
        );
        return UserPageDto.fromJson(response.data!);
      });

  @override
  Future<UserPageDto> searchUsers(String query) => _request(() async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/users/search',
      queryParameters: {'q': query},
    );
    return UserPageDto.fromJson(response.data!);
  });

  @override
  Future<UserDto> fetchUser(int id) => _request(() async {
    final response = await _dio.get<Map<String, dynamic>>('/users/$id');
    return UserDto.fromJson(response.data!);
  });

  @override
  Future<UserDto> createUser(Map<String, Object?> values) => _request(() async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/users/add',
      data: values,
    );
    return UserDto.fromJson(response.data!);
  });

  @override
  Future<UserDto> updateUser(int id, Map<String, Object?> values) =>
      _request(() async {
        final response = await _dio.put<Map<String, dynamic>>(
          '/users/$id',
          data: values,
        );
        return UserDto.fromJson(response.data!);
      });

  @override
  Future<void> deleteUser(int id) => _request(() async {
    await _dio.delete<Map<String, dynamic>>('/users/$id');
  });

  Future<T> _request<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final type = switch (error.type) {
        DioExceptionType.connectionTimeout ||
        DioExceptionType.sendTimeout ||
        DioExceptionType.receiveTimeout => ApiFailureType.timeout,
        DioExceptionType.connectionError => ApiFailureType.connection,
        DioExceptionType.badResponse => ApiFailureType.badResponse,
        _ => ApiFailureType.unknown,
      };
      throw ApiException(
        message:
            error.response?.statusMessage ?? error.message ?? 'Request failed',
        type: type,
        statusCode: error.response?.statusCode,
      );
    } on TypeError catch (error) {
      throw ApiException(
        message: 'The server returned an unexpected response: $error',
        type: ApiFailureType.badResponse,
      );
    }
  }
}
