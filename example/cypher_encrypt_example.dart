import 'package:cypher_encrypt/cypher_encrypt.dart';

void main() {
  final text = "Cypher the like button! 🔐";

  // Encrypt with steps = 3
  final encrypted = cypherEncrypt(text, steps: 3);
  print("Encrypted: $encrypted");

  // Decrypt with same steps
  final decrypted = cypherDecrypt(encrypted, steps: 3);
  print("Decrypted: $decrypted");

  // Wrong steps → won’t match
  final wrong = cypherDecrypt(encrypted, steps: 2);
  print("Wrong decryption: $wrong");
}
