import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:dio/dio.dart';

import '../../../../core/network/dio_client.dart';
import '../../data/datasources/auth_remote_ds.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';

// ⇢ Cambia esta URL por la de tu backend
// Emulador Android: http://10.0.2.2:8080/api
// Dispositivo físico: http://IP_DE_TU_PC:8080/api
final baseUrlProvider = Provider<String>((_) => 'http://192.168.2.87:8080/api');

// Storage seguro (único, sin ciclo)
final secureStorageProvider =
    Provider<FlutterSecureStorage>((_) => const FlutterSecureStorage());

// Token directo de storage (⚠️ ya NO usa repo)
const _kToken = 'ACCESS_TOKEN';
final tokenProvider = FutureProvider<String?>((ref) async {
    final storage = ref.read(secureStorageProvider);
    return storage.read(key: _kToken);
});

// Dio con o sin token (lee tokenProvider, pero tokenProvider ya no depende de Dio/repo)
final dioProvider = Provider<Dio>((ref) {
  final tokenAsync = ref.watch(tokenProvider);
  final baseUrl = ref.watch(baseUrlProvider);
  final token = tokenAsync.asData?.value;
  return DioFactory.create(baseUrl: baseUrl, token: token);
});

// DataSource remoto
final authRemoteDSProvider = Provider<AuthRemoteDataSource>(
  (ref) => AuthRemoteDataSourceImpl(ref.watch(dioProvider)),
);

// Repository (ya no participa del tokenProvider)
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(
    ref.watch(authRemoteDSProvider),
    ref.watch(secureStorageProvider),
  ),
);
