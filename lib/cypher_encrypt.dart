/// Default substitution sequence (can be overridden by user).
const String defaultSequence =
    'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789=+!@#%&*()_ -';

/// Encrypts a plain string using substitution cipher with step control.
/// Works directly on UTF-8, no Base64 involved.
String cypherEncrypt(
    String input, {
      String sequence = defaultSequence,
      int steps = 1,
    }) {
  final encrypted = input.split('').map((char) {
    final idx = sequence.indexOf(char);
    if (idx == -1) {
      // char not in sequence -> leave unchanged
      return char;
    }
    return sequence[(idx + steps) % sequence.length];
  }).join();

  return encrypted;
}

/// Decrypts a string encrypted with [cypherEncrypt].
String cypherDecrypt(
    String encoded, {
      String sequence = defaultSequence,
      int steps = 1,
    }) {
  final decrypted = encoded.split('').map((char) {
    final idx = sequence.indexOf(char);
    if (idx == -1) {
      // char not in sequence -> leave unchanged
      return char;
    }
    return sequence[(idx - steps + sequence.length) % sequence.length];
  }).join();

  return decrypted;
}
