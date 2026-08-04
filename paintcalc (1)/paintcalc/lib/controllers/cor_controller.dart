import '../models/cor_model.dart';
import '../services/color_api_service.dart';


class CorController {
  final ColorApiService _service = ColorApiService();

  Future<CorModel> buscarCor(String hex) => _service.buscarCor(hex);
}
