// ignore_for_file: constant_identifier_names

abstract class Secrets {
  static const url = String.fromEnvironment('url');
  static const publishable_key = String.fromEnvironment('publishable_key');
  static const web_client_id = String.fromEnvironment('web_client_id');
}
