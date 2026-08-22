import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geolocator_platform_interface/src/models/position.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

import 'convert_long_lat/convert_address.dart';
import 'get_loaction/get_current_location.dart';

class MapLayer extends StatefulWidget {
  const MapLayer({super.key});

  @override
  State<MapLayer> createState() => _MapLayerState();
}

class _MapLayerState extends State<MapLayer> {
  YandexMapController? controller;
  final TextEditingController searchController = TextEditingController();
  final MapObjectId targetMapObjectId = const MapObjectId('target_placemark');

  // static const Point _point = Point(latitude: 45.0382, longitude: 40.0691);
  final animation =
      const MapAnimation(type: MapAnimationType.smooth, duration: 1.0);
  Point? userPoint;
  List<SuggestItem> searchResults = [];
  bool isSearching = false;

  // final List<MapObject> mapObjects = [
  //   PlacemarkMapObject(   mapId: const MapObjectId('restaurant'),
  //     point:userPoint ,)
  // ];

  Future<void> getLocation() async {
    final Position position = await determinePosition();
    final Point point = Point(
      latitude: position.latitude,
      longitude: position.longitude,
    );
    if (!mounted) return;
    setState(() {
      userPoint = point;
    });
  }

  Future<void> suggest(String query) async {
    print('Suggest query: $query');
    try {
      final resultWithSession = await YandexSuggest.getSuggestions(
          text: query,
          boundingBox: const BoundingBox(
            northEast: Point(
              latitude: 41.3,
              longitude: 46.7,
            ),
            southWest: Point(
              latitude: 38.8,
              longitude: 43.4,
            ),
          ),
          suggestOptions: SuggestOptions(
            suggestType: SuggestType.geo,
            suggestWords: true,
            userPosition: userPoint,
          ));
      final SuggestSession searchSession = resultWithSession.$1;

      final SuggestSessionResult response = await resultWithSession.$2;

      if (!mounted) return;

      setState(() {
        isSearching = false;

        if (response.error != null) {
          print('Search error: ${response.error}');
          searchResults = [];
        } else {
          searchResults = response.items!;
        }
      });
    } catch (e) {
      print('Search exception: $e');

      if (!mounted) return;

      setState(() {
        isSearching = false;
        searchResults = [];
      });
    }
    //
    // await Navigator.push(
    //     context,
    //     MaterialPageRoute(
    //         builder: (BuildContext context) => _SessionPage(query, resultWithSession.$1, resultWithSession.$2)
    //     )
    // );
  }
  Future<void> selectSearchResult(SuggestItem result) async {
    if (result.geometry.isEmpty) {
      return;
    }

    Point? point;

    for (final geometry in result.geometry) {
      if (geometry.point != null) {
        point = geometry.point;
        break;
      }
    }

    if (point == null) {
      return;
    }

    setState(() {
      userPoint = point;

      searchResults = [];

      searchController.text = result.displayText ?? '';
    });

    await controller?.moveCamera(
      animation: animation,
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: point,
          zoom: 16,
        ),
      ),
    );
  }


  @override
  void initState() {
    super.initState();
    getLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(children: [
        YandexMap(
          onMapCreated: (YandexMapController value) async {
            controller = value;

            await controller!.toggleUserLayer(
              visible: true,
              headingEnabled: true,
              autoZoomEnabled: true,
            );
          },
          cameraBounds: CameraBounds(
            minZoom: 1,
            maxZoom: 20,
            latLngBounds: BoundingBox(
              northEast: Point(
                latitude: 41.3,
                longitude: 46.7,
              ),
              southWest: Point(
                latitude: 38.8,
                longitude: 43.4,
              ),
            ),
          ),
          onMapTap: (Point point) async {
            print(point.longitude);
            print(point.latitude);
            await getAddressFromPoint(point);
          },
          mapObjects: userPoint == null
              ? []
              : [
                  PlacemarkMapObject(
                    mapId: const MapObjectId('user_location'),
                    point: userPoint!,
                    icon: PlacemarkIcon.single(
                      PlacemarkIconStyle(
                        image: BitmapDescriptor.fromAssetImage(
                          'assets/location_marker.png',
                        ),
                        scale: 0.8,
                      ),
                    ),
                  )
                ],
          mapType: MapType.map,
          tiltGesturesEnabled: true,
          zoomGesturesEnabled: true,
          rotateGesturesEnabled: true,
          scrollGesturesEnabled: true,
          fastTapEnabled: false,
          mode2DEnabled: false,
          nightModeEnabled: false,
        ),
        Padding(
          padding: const EdgeInsets.only(top: 50.0, left: 25.0, right: 25.0),
          child: Column(
            children: [
              Positioned(
                top: 50,
                left: 20,
                right: 20,
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  child: TextField(
                    onChanged: (value) async {
                      await suggest(value);
                    },
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: 'Search',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ),
              searchResults.isNotEmpty
                  ? Container(
                      margin: const EdgeInsets.only(
                        top: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(
                            blurRadius: 8,
                            color: Colors.black26,
                          ),
                        ],
                      ),
                      constraints: const BoxConstraints(
                        maxHeight: 300,
                      ),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: searchResults.length,
                        itemBuilder: (
                          context,
                          index,
                        ) {
                          final SuggestItem item = searchResults[index];

                          return ListTile(
                            leading: const Icon(
                              Icons.location_on,
                            ),
                            title: Text(
                              item.title ?? '',
                            ),
                            subtitle: Text(
                              item.displayText ?? '',
                            ),
                            onTap: () {
                              // selectSearchResult(
                              //   item,
                              // );
                            },
                          );
                        },
                      ),
                    )
                  : Text('2'),
            ],
          ),
        ),
        Positioned(
          right: 16,
          bottom: 20,
          child: FloatingActionButton(
            onPressed: () async {
              if (controller == null || userPoint == null) {
                return;
              }
              await controller!.moveCamera(
                  animation: animation,
                  CameraUpdate.newCameraPosition(CameraPosition(
                    target: userPoint!,
                    zoom: 15,
                  )));
            },
            shape: const CircleBorder(),
            child: const Icon(Icons.my_location),
          ),
        ),
      ]),
    );
  }
}
