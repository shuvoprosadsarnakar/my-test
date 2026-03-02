import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
import 'package:tsl_flutter_template/data/models/response_model/base/base_response.dart';
import 'package:tsl_flutter_template/domain/enum/dio_client_type.dart';

part 'transaction_remote_data_source.g.dart';

@RestApi()
@singleton
abstract class TransactionRemoteDataSource {
  @factoryMethod
  factory TransactionRemoteDataSource(
    @Named(DioClientType.unauthenticated) Dio dio,
  ) = _TransactionRemoteDataSource;

  @GET('/posts')
  Future<List<TransactionResponseModel>> getAll();
}
