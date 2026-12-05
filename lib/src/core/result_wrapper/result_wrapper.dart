sealed class Result<T> {
  const Result();

  bool get success => this is Success<T>;
  bool get failure => this is Failure<T>;
}

final class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

final class Failure<T> extends Result<T> {
  final String error;
  const Failure(this.error);
}
