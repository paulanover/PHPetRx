import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
import '../../models/pet.dart';
import '../../constants/api_constants.dart';

part 'pet_service.g.dart';

@RestApi()
abstract class PetService {
  factory PetService(Dio dio) = _PetService;

  @GET(ApiConstants.pets)
  Future<List<Pet>> getPets();

  @GET('${ApiConstants.pets}/{id}')
  Future<Pet> getPet(@Path('id') String id);

  @POST(ApiConstants.pets)
  Future<Pet> createPet(@Body() CreatePetRequest request);

  @PUT('${ApiConstants.pets}/{id}')
  Future<Pet> updatePet(@Path('id') String id, @Body() CreatePetRequest request);

  @DELETE('${ApiConstants.pets}/{id}')
  Future<void> deletePet(@Path('id') String id);
}

class PetRepository {
  final PetService _petService;

  PetRepository(this._petService);

  Future<List<Pet>> getPets() async {
    try {
      return await _petService.getPets();
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Pet> getPet(String id) async {
    try {
      return await _petService.getPet(id);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Pet> createPet(CreatePetRequest request) async {
    try {
      return await _petService.createPet(request);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<Pet> updatePet(String id, CreatePetRequest request) async {
    try {
      return await _petService.updatePet(id, request);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> deletePet(String id) async {
    try {
      await _petService.deletePet(id);
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic error) {
    if (error is DioException) {
      if (error.response?.data != null && error.response?.data is Map) {
        final errorData = error.response?.data as Map<String, dynamic>;
        return errorData['message'] ?? 'An error occurred';
      }
      return error.message ?? 'Network error occurred';
    }
    return error.toString();
  }
}
