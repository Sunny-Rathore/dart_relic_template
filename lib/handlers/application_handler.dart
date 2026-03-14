import 'package:dart_server/models/applications_model.dart';
import 'package:dart_server/repositories/applications_repository.dart';
import 'package:dart_server/utils/response_util.dart';
import 'package:relic/relic.dart';

class ApplicationHandler {
  static ApplicationsRepository repository = ApplicationsRepository();
  static Future<Response> fetchApplications(Request req) async {
    // MailerService.sendMail('sunny@mailinator.com');
    final result = await repository.getApplications();
    List<Applications> applications = List<Applications>.from(
      result.map((item) => Applications.fromJson(item)),
    );
    return Response.ok(
      body: responseBody<List<Applications>>(
        success: true,
        message: 'applications fetched successfully',
        data: applications,
      ),
    );
  }
}
