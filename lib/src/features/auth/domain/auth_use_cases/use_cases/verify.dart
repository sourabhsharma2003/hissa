import 'package:hissa/src/core/result_wrapper/result_wrapper.dart';
import 'package:hissa/src/features/auth/domain/auth_repo.dart';

class Verify {
  final AuthRepo authRepo;
  Verify(this.authRepo);
  Future<Result<bool>> call() async {
    return await authRepo.verify();
  }
}
