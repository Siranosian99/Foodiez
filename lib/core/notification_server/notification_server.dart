import 'package:dio/dio.dart';

void sendNotification(String title,String body) async {
  final dio = Dio();

  const String apiUrl = "http://10.0.2.2:3000/";
  try {
    final response = await dio.post(
      apiUrl,
      data: {
        "title": title,
        "body": body,
      },
      options: Options(
        headers: {
          "Content-Type": "application/json",
        },
      ),
    );

    print("📩 Response: ${response.data}");
  } catch (e) {
    print("❌ Error: $e");
  }
}

