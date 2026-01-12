import 'package:xiaoshuang_medical_assistant/constains/index.dart';
import 'package:xiaoshuang_medical_assistant/utils/DioUtils.dart';
import 'package:xiaoshuang_medical_assistant/viewmodels/home.dart';

Future<List<BannerItem>> getBannerListApi() async{
  return(await dioRequest.get(HttpConstants.BANNER_LIST) as List).map((item){
    return BannerItem.fromJson(item);
  }).toList();
}