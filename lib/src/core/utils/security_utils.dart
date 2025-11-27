import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:encrypt/encrypt.dart';

class SecurityUtils {
  static String generateSalt([int length = 32]) {
    final random = Random.secure();
    final saltBytes = List.generate(length, (i) => random.nextInt(256));
    return base64Url.encode(saltBytes);
  }

  static String hashPassword(String password, String salt) {
    final bytes = utf8.encode(password + salt);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  static String encrypt(String plainText, String key) {
    final encrypter = Encrypter(AES(Key.fromUtf8(key)));
    final iv = IV.fromLength(16);
    return encrypter.encrypt(plainText, iv: iv).base64;
  }

  static String decrypt(String encryptedText, String key) {
    final encrypter = Encrypter(AES(Key.fromUtf8(key)));
    final iv = IV.fromLength(16);
    return encrypter.decrypt64(encryptedText, iv: iv);
  }
}
