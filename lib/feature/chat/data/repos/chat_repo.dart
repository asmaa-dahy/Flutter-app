import 'package:acne_detection/core/utils/failure/server_failure.dart';
import 'package:acne_detection/feature/chat/data/model/chat_model.dart';
import 'package:dartz/dartz.dart';


abstract class ChatRepo {
  Future<Either<ServerFail,ChatModel>>sendMessage({required String message});
}