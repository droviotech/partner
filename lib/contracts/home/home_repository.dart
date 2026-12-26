import 'package:partner/contracts/home/home_models.dart';

abstract class HomeRepository {
  Future<PartnerHomeDto> loadHome();
}
