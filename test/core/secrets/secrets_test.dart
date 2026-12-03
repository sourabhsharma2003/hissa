import 'package:flutter_test/flutter_test.dart';
import 'package:hissa/src/core/secrets/secrets.dart';

void main() {
  test('reading environment value', () {
    
    expect(Secrets.url,isNotEmpty);
    expect(Secrets.publishable_key,isNotEmpty);

    
    expect(Secrets.web_client_id,isNotEmpty);
  });
}
