sealed class Result<T> {
  final T? data;
  final String? error;
  const Result(this.data, this.error);

  bool get success => this is Success<T>;
  bool get failure => this is Failure<T>;

  const factory Result.success(T? data) = Success<T>;
  const factory Result.failure(String? error) = Failure<T>;
}

final class Success<T> extends Result<T> {
  const Success(T? data) : super(data, null);
}

final class Failure<T> extends Result<T> {
  const Failure(String? error) : super(null, error);
}
