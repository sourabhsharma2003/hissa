import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/requests/domain/request_entity.dart';

abstract class RequestsRepo {
  Future<Result<void>> sendInvitation(Request request);
  Future<Result<void>> revertInvitation(Request request);

}
