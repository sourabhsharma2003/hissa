sealed class Result<T> {
  final T? data;
  final String? error;
  final Status status;
  const Result(this.data, this.error,this.status);

  bool get success => this is Success<T>;
  bool get failure => this is Failure<T>;

  const factory Result.success(T? data) = Success<T>;
  const factory Result.failure(String? error,{Status? status}) = Failure<T>;
}

final class Success<T> extends Result<T> {
  const Success(T? data) : super(data, null,Status.succes);
}

final class Failure<T> extends Result<T> {
  const Failure(String? error,{Status? status}) : super(null,error, status??Status.failure);
}

enum Status { succes, failure, socketfailure }

// here Status enum is used for diffrent error type.
// like socketError or postgressError(supabase).
