import 'package:flutter_test/flutter_test.dart';
import 'package:transcriptapp/src/utils/phone_email.dart';

void main() {
  group('normalizePhone', () {
    test('keeps digits only', () {
      expect(normalizePhone('+244 923-000 001'), '244923000001');
      expect(normalizePhone('(923) 000.001'), '923000001');
    });
  });

  group('phoneToEmail', () {
    test('matches the backend contract example', () {
      expect(phoneToEmail('+244 923 000 001'), '244923000001@phone.transcript.ao');
    });

    test('maps seed students', () {
      expect(phoneToEmail('923000001'), '923000001@phone.transcript.ao');
    });

    test('accepts 6 and 16 digits', () {
      expect(phoneToEmail('123456'), '123456@phone.transcript.ao');
      expect(phoneToEmail('1234567890123456'), '1234567890123456@phone.transcript.ao');
    });

    test('rejects fewer than 6 or more than 16 digits', () {
      expect(() => phoneToEmail('12345'), throwsFormatException);
      expect(() => phoneToEmail('12345678901234567'), throwsFormatException);
      expect(() => phoneToEmail('abc'), throwsFormatException);
    });
  });

  group('isValidPhone', () {
    test('validates digit count after normalisation', () {
      expect(isValidPhone('+244 923 000 001'), isTrue);
      expect(isValidPhone('12-34'), isFalse);
    });
  });

  group('loginToEmail', () {
    test('treats values with @ as e-mail (trimmed, lower-cased)', () {
      expect(loginToEmail('  Professor@Transcript.ao '), 'professor@transcript.ao');
    });

    test('treats other values as phone numbers', () {
      expect(loginToEmail(' 923 000 002 '), '923000002@phone.transcript.ao');
    });

    test('throws for invalid phone logins', () {
      expect(() => loginToEmail('123'), throwsFormatException);
    });
  });
}
