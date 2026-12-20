/// Phone -> synthetic e-mail mapping used for student phone + password login.
///
/// Must stay identical to `phoneToEmail()` in `functions/src/scoring.ts`:
/// `digitsOnly(phone) + "@phone.transcript.ao"`, valid for 6–16 digits.
library;

const String phoneEmailDomain = 'phone.transcript.ao';
const int phoneMinDigits = 6;
const int phoneMaxDigits = 16;

final RegExp _nonDigits = RegExp(r'\D');

/// Removes every non-digit character (`+244 923-000 001` -> `244923000001`).
String normalizePhone(String phone) => phone.replaceAll(_nonDigits, '');

/// True when [phone] has between [phoneMinDigits] and [phoneMaxDigits] digits.
bool isValidPhone(String phone) {
  final digits = normalizePhone(phone);
  return digits.length >= phoneMinDigits && digits.length <= phoneMaxDigits;
}

/// Maps a phone number to the synthetic Firebase Auth e-mail.
///
/// Throws a [FormatException] when the phone is not valid.
String phoneToEmail(String phone) {
  final digits = normalizePhone(phone);
  if (digits.length < phoneMinDigits || digits.length > phoneMaxDigits) {
    throw const FormatException('Invalid phone number');
  }
  return '$digits@$phoneEmailDomain';
}

/// True when [login] should be treated as a real e-mail (contains `@`).
bool isEmailLogin(String login) => login.contains('@');

/// Resolves the login field (phone or e-mail) to the Firebase Auth e-mail.
///
/// Throws a [FormatException] when a phone login is not valid.
String loginToEmail(String login) {
  final value = login.trim();
  if (isEmailLogin(value)) return value.toLowerCase();
  return phoneToEmail(value);
}
