class Result<T> {
  final T? data;
  final String? error;
  Result._(this.data, this.error);

  factory Result.success(T? result) {
    return Result._(result, null);
  }
  factory Result.failure(String? error) {
    return Result._(null, error);
  }
  bool get success => error == null && data != null;
  bool get failure => data == null && error != null;
}
