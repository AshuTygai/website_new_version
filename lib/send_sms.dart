import 'package:http/http.dart' as https;

Future<bool> sendSms({
  required String number,
  required String name,
  required String courseName,
}) async {
  final otpMessage = Uri.encodeComponent(
    "Thank you $name , Your 2-day free demo for our $courseName is confirmed. We will contact you shortly. - Team Flutter Sikho",
  );
  final uri = Uri.parse(
    "https://trigger.macrodroid.com/d2f1077b-65dc-490e-84ed-4e3fa789c403/sendmsg?phone=$number&msg=$otpMessage",
  );

  try {
    final res = await https.get(uri);
    if (res.statusCode == 200) {
      return true;
    } else {
      print("${res.statusCode}");

      return false;
    }
  } catch (e) {
    return false;
  }
}

 