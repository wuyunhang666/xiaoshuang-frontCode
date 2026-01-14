import 'package:xiaoshuang_medical_assistant/constains/index.dart';
import 'package:xiaoshuang_medical_assistant/utils/DioUtils.dart';
import 'package:xiaoshuang_medical_assistant/viewmodels/Assistant.dart';

Future<List<ChatMessage>> getMessageListApi() async{
  return(await dioRequest.get(HttpConstants.CHAT) as List).map((item){
    return ChatMessage.fromJson(item);
  }).toList();
}