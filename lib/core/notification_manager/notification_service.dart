import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:googleapis_auth/auth_io.dart' as auth;
import 'package:googleapis/servicecontrol/v1.dart' as servicecontrol;

class NotificationService {
  static Future<String> getAccessToken() async {
    final serviceAccountJson = {
      "type": "service_account",
      "project_id": "fooddel99",
      "private_key_id": "7994e50737e18f58a97213ed1dcd6c01fc0cdb50",
      "private_key": "-----BEGIN PRIVATE KEY-----\nMIIEvgIBADANBgkqhkiG9w0BAQEFAASCBKgwggSkAgEAAoIBAQC8Gi3aXny3gfe8\nH88pFTpNJXJKGyYtKUhFSzaJwILD6feJlr5gNXNUgpZStXqkhoblqaLXYuk+mH4a\nAqbLI/K+Mg3iZqmoappwpfbXSwjI1Mn9SflZAbVoM3by2jbQLKM5lXvqfhjx0emD\nsfy30GOqabTVv99qNSicNU9iRofygcHD6aaeKR5BmdBYd0MmdkU5jwkhzCaHhiN7\nud1NGTTP6z5mUCvcHobRqsoEIG0cCUCd27nxXJlLgUQxZC5F6dgM4vVyydMyGH4k\nfteYWWQOoJnXaI7CtFCyTKEtMVD70kTZoupX1iPxDMJQiugmwyB2uPSBhLVa/04L\np09QunUhAgMBAAECggEAAmknu6nsuWWdlyQ1eYxhiZf0dLePvAIQoH45+AafCmuh\nCfr0DEu9E1kD3BIiPPHyMEb1/MKSVJR738GXUYjPuXEu6T8ZdyyMF4vh+7EFDx1e\njBvuyZ2ubXQk5vCF5bG/wwr72kXU1CMVhgQBxhmSMG6/xAJMNspQ/50FjB/1KbYL\nOPdTii5ad4uYAf81vPtuco6mgTwbAcIf94XfQwbIXd5uA8fBuwUTuZ0X+3s9Rzig\nTsG0YtwvzA9xyfCetOHvku9OgzMEQpzbVOEG6//r70g4lYr2YYeUa9IxerfcHZK/\nnWhxEhck9U/ozWAPl2KbnvBp6XbODOhxx3acnkdeMQKBgQD6le8aSsGd1YVEVMw0\nshmw+1IIWNimUOzzV+M86Z0fZlpWYFGhc3Vg5HFkIZWpCbmddpWsOJt0kptCGlrO\nTURy8lALwwqYGPrXQTOJcnY/6ljxJiNMWq8GLVQSpTRhKQR3g3Nc4cj/1SbLOn9r\noCf2dfv+dLUyN0aHJdFS9Q6hcQKBgQDAKqFW95n5fZscuKTU+3Gcki02KEIK5Mfd\nobTSq75BJA+eLrbumUGeQil2eQm+bQ0+HWvq6x3wxsTLZbfIBC86W+3tGC8ZYUap\nk/9+XzwGYdZIIPDbd7+Cqwi7qpKswM5Q9LaxZZqG97n3E1fwvcmfceXd4D72uKry\njFaxvP82sQKBgQDczM5xmVt/iswxyJJjAGfY5aqDxl2oNviC93c4jhSvvU1ufNKQ\n856C8OflNh6cYwBV+k6qAPshvajmlzhaPgVJT7AunP6xxJkKoN4bh2sgqIsUeely\ndxlv1PMWttEvp6fS81XsitrEanoTawkpuWZdKdsQfJ/IjqIrpawLb/kjUQKBgCNT\nsvVZ72R+QtW03BiLYQd3l/gszndSN6v23lccW41+I6Dg1aBnbDi70QOGnNP1GEoi\n/oPhVU++Os9pk6+hlU0VOVgs6fuwdl0WaBHDUDWcJth7tcui6AINjz1wziYUC9m2\nIx/Znd7SC83wMGqBeV9mgOuZHfodWM/eHNHv/LsBAoGBAINZ/mBXLl/TFZJSUOhA\n4TSojG+2sqWoFME30ckBfwD/l4kawkmjlWmVw+4uVmwM94oSXWf8cLyWHlxsKQ5h\n/SPypD8TjGkWkkCKQq43pcZs0og2P0maF0ZypYLMIC8T/wSxd3CeQvm9+B9pj0m8\nwgRwQx0XOCN7RiL6WbE2SXPZ\n-----END PRIVATE KEY-----\n",
      "client_email": "fcm-service@fooddel99.iam.gserviceaccount.com",
      "client_id": "106867419745716836001",
      "auth_uri": "https://accounts.google.com/o/oauth2/auth",
      "token_uri": "https://oauth2.googleapis.com/token",
      "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
      "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/fcm-service%40fooddel99.iam.gserviceaccount.com",
      "universe_domain": "googleapis.com"
    }
    ;
    List<String> scopes = [
      "https://www.googleapis.com/auth/userinfo.email",
      "https://www.googleapis.com/auth/firebase.database",
      "https://www.googleapis.com/auth/firebase.messaging"
    ];
    http.Client client = await auth.clientViaServiceAccount(
      auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
      scopes,
    );
    auth.AccessCredentials credentials =
    await auth.obtainAccessCredentialsViaServiceAccount(
        auth.ServiceAccountCredentials.fromJson(serviceAccountJson),
        scopes,
        client);
    client.close();
    return credentials.accessToken.data;
  }

  static Future<void> sendNotification(
      String deviceToken, String title, String body) async {
    final String accessToken = await getAccessToken();
    String endpointFCM =
        'https://fcm.googleapis.com/v1/projects/fooddel99/messages:send';
    final Map<String, dynamic> message = {
      "message": {
        "token": deviceToken,
        "notification": {"title": title, "body": body},
        "data": {
          "route": "serviceScreen",
        }
      }
    };

    final http.Response response = await http.post(
      Uri.parse(endpointFCM),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $accessToken'
      },
      body: jsonEncode(message),
    );

    if (response.statusCode == 200) {
      print('Notification sent successfully');
    } else {
      print('Failed to send notification :$deviceToken');
      print('Response Code: ${response.statusCode}');
      print('Response Body: ${response.body}');
    }

  }
}