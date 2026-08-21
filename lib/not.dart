import 'package:flutter/material.dart';
import 'package:geolocator_platform_interface/src/models/position.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

import 'core/map/convert_long_lat/convert_address.dart';
import 'core/map/get_loaction/get_current_location.dart';


class MapLayer extends StatefulWidget {
  const MapLayer({super.key});

  @override
  State<MapLayer> createState() => _MapLayerState();
}

class _MapLayerState extends State<MapLayer> {
  YandexMapController? controller;

  final TextEditingController searchController =
  TextEditingController();

  final animation = const MapAnimation(
    type: MapAnimationType.smooth,
    duration: 1.0,
  );

  Point? userPoint;

  // Search sonuçları
  List<SearchItem> searchResults = [];

  bool isSearching = false;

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

  // =========================
  // SEARCH
  // =========================

  Future<void> searchAddress(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        searchResults = [];
      });
      return;
    }

    setState(() {
      isSearching = true;
    });

    try {
      final result = await YandexSearch.searchByText(
        searchText: query,

        geometry: Geometry.fromPoint(
          userPoint ??
              const Point(
                latitude: 40.1792,
                longitude: 44.4991,
              ),
        ),

        searchOptions: const SearchOptions(
          searchType: SearchType.geo,
          resultPageSize: 10,
          geometry: true,
        ),
      );

      // 4.3.0:
      // result = (SearchSession, Future<SearchSessionResult>)

      final SearchSession searchSession = result.$1;

      final SearchSessionResult response = await result.$2;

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
  }

  // =========================
  // SELECT SEARCH RESULT
  // =========================

  Future<void> selectSearchResult(SearchItem result) async {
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

      searchController.text = result.name ?? '';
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
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // =========================
          // MAP
          // =========================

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
                northEast: const Point(
                  latitude: 41.3,
                  longitude: 46.7,
                ),
                southWest: const Point(
                  latitude: 38.8,
                  longitude: 43.4,
                ),
              ),
            ),

            onMapTap: (Point point) async {
              print(
                'Longitude: ${point.longitude}',
              );

              print(
                'Latitude: ${point.latitude}',
              );

              await getAddressFromPoint(point);
            },

            mapObjects: userPoint == null
                ? []
                : [
              PlacemarkMapObject(
                mapId: const MapObjectId(
                  'user_location',
                ),

                point: userPoint!,

                icon: PlacemarkIcon.single(
                  PlacemarkIconStyle(
                    image:
                    BitmapDescriptor.fromAssetImage(
                      'assets/location_marker.png',
                    ),
                    scale: 0.8,
                  ),
                ),
              ),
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

          // =========================
          // SEARCH
          // =========================

          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Column(
              children: [

                Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,

                  child: TextField(
                    controller: searchController,

                    onChanged: searchAddress,

                    decoration: InputDecoration(
                      hintText: 'Search',

                      prefixIcon: const Icon(
                        Icons.search,
                      ),

                      suffixIcon: isSearching
                          ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: SizedBox(
                          width: 18,
                          height: 18,
                          child:
                          CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        ),
                      )
                          : null,

                      filled: true,
                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),

                      contentPadding:
                      const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),

                // =========================
                // RESULTS
                // =========================

                if (searchResults.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(
                      top: 8,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                      BorderRadius.circular(12),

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

                      itemCount:
                      searchResults.length,

                      itemBuilder: (
                          context,
                          index,
                          ) {
                        final SearchItem item =
                        searchResults[index];

                        return ListTile(
                          leading: const Icon(
                            Icons.location_on,
                          ),

                          title: Text(
                            item.name ?? '',
                          ),

                          subtitle: Text(
                            item.name ?? '',
                          ),

                          onTap: () {
                            selectSearchResult(
                              item,
                            );
                          },
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),

          // =========================
          // CURRENT LOCATION
          // =========================

          Positioned(
            right: 16,
            bottom: 20,

            child: FloatingActionButton(
              onPressed: () async {
                if (controller == null ||
                    userPoint == null) {
                  return;
                }

                await controller!.moveCamera(
                  animation: animation,

                  CameraUpdate.newCameraPosition(
                    CameraPosition(
                      target: userPoint!,
                      zoom: 15,
                    ),
                  ),
                );
              },

              shape: const CircleBorder(),

              child: const Icon(
                Icons.my_location,
              ),
            ),
          ),
        ],
      ),
    );
  }
}