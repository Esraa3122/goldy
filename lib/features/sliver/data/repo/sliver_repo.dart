import 'package:dartz/dartz.dart';
import 'package:goldy/core/networking/api_constants.dart';
import 'package:goldy/core/networking/dio_helper.dart';
import 'package:goldy/features/sliver/data/model/sliver_model.dart';

class SliverRepo {
  Future<Either<String, SliverModel>> getSliver() async {
    try {
      final res = await DioHelper.getData(endPoint: ApiConstants.sliverEndpoint);
      return right(SliverModel.fromJson(res.data));
    } catch (e) {
      return left(e.toString());
    }
  }
}
