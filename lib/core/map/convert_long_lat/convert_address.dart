import 'package:dio/dio.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

Future<String?> getAddressFromPoint(Point point) async {
  const apiKey = '22e983bf-f7aa-4db9-9b1d-4f91ee168de0';

  final dio = Dio();

  try {
    final response = await dio.get(
      'https://geocode-maps.yandex.ru/v1/',
      queryParameters: {
        'apikey': apiKey,
        'geocode': '${point.longitude},${point.latitude}',
        'format': 'json',
        'lang': 'en_US',
        'results': 1,
      },
    );

    print('STATUS: ${response.statusCode}');
    print('DATA: ${response.data}');

    final data = response.data;

    final geoObject = data['response']['GeoObjectCollection']
    ['featureMember'][0]['GeoObject'];

    return geoObject['metaDataProperty']['GeocoderMetaData']['Address']
    ['formatted'];
  } on DioException catch (e) {
    print('STATUS: ${e.response?.statusCode}');
    print('DATA: ${e.response?.data}');
    print('URL: ${e.requestOptions.uri}');

    return null;
  } catch (e) {
    print('ERROR: $e');
    return null;
  }
}