import 'package:test/test.dart';
import 'package:cypher_encrypt/cypher_encrypt.dart';

void main() {
  group('Cypher Encrypt', () {
    test('encrypt and decrypt with same steps', () {
      const text = "Cypher the like button!";
      final encrypted = cypherEncrypt(text, steps: 3);
      final decrypted = cypherDecrypt(encrypted, steps: 3);

      expect(decrypted, equals(text));
    });

    test('wrong steps should not return original', () {
      const text = "Cypher the like button!";
      final encrypted = cypherEncrypt(text, steps: 3);
      final wrongDecrypted = cypherDecrypt(encrypted, steps: 2);

      expect(wrongDecrypted, isNot(equals(text)));
    });

    test('custom sequence works correctly', () {
      const text = "Hello";
      const customSeq = "zyxwvutsrqponmlkjihgfedcba";

      final encrypted = cypherEncrypt(text, sequence: customSeq, steps: 1);
      final decrypted = cypherDecrypt(encrypted, sequence: customSeq, steps: 1);

      expect(decrypted, equals(text));
    });

    test('characters not in sequence remain unchanged', () {
      const text = "Hello 🚀 World!";
      final encrypted = cypherEncrypt(text, steps: 5);
      final decrypted = cypherDecrypt(encrypted, steps: 5);

      expect(decrypted, equals(text));
    });
  });
}
