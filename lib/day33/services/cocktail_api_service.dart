import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/cokctail_model.dart';

part 'cocktail_api_service.g.dart';

@RestApi(baseUrl: "https://www.thecocktaildb.com/api/json/v1/1/")
abstract class CocktailApiService {
  factory CocktailApiService(Dio dio, {String baseUrl}) = _CocktailApiService;

  @GET("/search.php")
  Future<CocktailResponse> searchCocktails(@Query("s") String query);
}
