import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';

class MailerService {
  static void sendMail(String mail) async {
    String username = 'vanshofficeuse@gmail.com';
    String password =
        'ozaq khjy ufud drey'; // Use an App Password if 2FA is enabled

    final smtpServer = gmail(username, password);
    // Use the SmtpServer class to configure any other SMTP server:
    // final smtpServer = SmtpServer('smtp.domain.com');

    final message = Message()
      ..from = Address(username, 'Your Name')
      ..recipients.add(mail)
      // ..ccRecipients.addAll(['destCc1@example.com', 'destCc2@example.com'])
      // ..bccRecipients.add(Address('bccAddress@example.com'))
      ..subject = 'Test Dart Mailer library :: 😀 :: ${DateTime.now()}'
      ..text = 'This is the plain text.\nThis is line 2 of the text part.'
      ..html = "<h1>Test 1234</h1>\n<p>Hey! Here's some HTML content</p>";

    try {
      final sendReport = await send(message, smtpServer);
      print('Message sent: $sendReport');
    } on MailerException catch (e) {
      print('Message not sent.');
      for (var p in e.problems) {
        print('Problem: ${p.code}: ${p.msg}');
      }
    }
  }
}
