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

  // Kullanıcının gerçek GPS konumu
  Point? currentLocation;

  // Ortadaki marker'ın seçtiği konum
  Point? selectedPoint;

  // Marker'ın bulunduğu noktadaki adres
  String selectedAddress = '';

  List<SuggestItem> searchResults = [];

  bool isSearching = false;

  // --------------------------------------------------
  // CURRENT LOCATION
  // --------------------------------------------------

  Future<void> getLocation() async {
    final Position position = await determinePosition();

    final Point point = Point(
      latitude: position.latitude,
      longitude: position.longitude,
    );

    if (!mounted) return;

    setState(() {
      currentLocation = point;
      selectedPoint = point;
    });
  }

  // --------------------------------------------------
  // SEARCH / SUGGEST
  // --------------------------------------------------

  Future<void> suggest(String query) async {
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
      final resultWithSession =
      await YandexSuggest.getSuggestions(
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
          userPosition: currentLocation,
        ),
      );

      final SuggestSessionResult response =
      await resultWithSession.$2;

      if (!mounted) return;

      setState(() {
        isSearching = false;

        if (response.error != null) {
          searchResults = [];
        } else {
          searchResults = response.items ?? [];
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

  // --------------------------------------------------
  // SELECT SEARCH RESULT
  // --------------------------------------------------

  Future<void> selectSuggestResult(
      SuggestItem result,
      ) async {
    final Point point = result.props[5] as Point;

    setState(() {
      selectedPoint = point;
      searchResults = [];
      searchController.text = result.displayText;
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

  // --------------------------------------------------
  // CAMERA MOVED
  // --------------------------------------------------

  Future<void> onCameraChanged(
      CameraPosition cameraPosition,
      bool finished,
      ) async {
    if (!finished) return;

    final Point point = cameraPosition.target;

    setState(() {
      selectedPoint = point;
    });

    try {
      final address = await getAddressFromPoint(point);

      if (!mounted) return;

      setState(() {
        selectedAddress = address!;
      });
    } catch (e) {
      print('Address error: $e');
    }
  }

  // --------------------------------------------------
  // CONFIRM LOCATION
  // --------------------------------------------------

  Future<void> confirmLocation() async {
    if (selectedPoint == null) {
      return;
    }

    // Kameranın ortasındaki noktanın adresini al
    final address =
    await getAddressFromPoint(selectedPoint!);

    if (!mounted) return;

    setState(() {
      selectedAddress = address!;
    });

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Confirm Delivery Address',
          ),
          content: Text(
            selectedAddress.isEmpty
                ? 'Address not found'
                : selectedAddress,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                // Önceki sayfaya seçilen bilgileri gönder
                Navigator.pop(
                  context,
                  {
                    'point': selectedPoint,
                    'address': selectedAddress,
                  },
                );
              },
              child: const Text('Confirm'),
            ),
          ],
        );
      },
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

  // --------------------------------------------------
  // BUILD
  // --------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          // ============================================
          // MAP
          // ============================================

          YandexMap(
            onMapCreated:
                (YandexMapController value) async {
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

            // ÖNEMLİ:
            // Artık onMapTap kullanmıyoruz.
            //
            // Kullanıcı haritayı sürüklüyor.
            // Harita durduğu zaman kameranın
            // center Point'ini alıyoruz.

            onCameraPositionChanged: (
                CameraPosition cameraPosition,
                CameraUpdateReason reason,
                bool finished,
                ) async {
              await onCameraChanged(
                cameraPosition,
                finished,
              );
            },

            mapType: MapType.map,

            tiltGesturesEnabled: true,
            zoomGesturesEnabled: true,
            rotateGesturesEnabled: true,
            scrollGesturesEnabled: true,

            fastTapEnabled: false,
            mode2DEnabled: false,
            nightModeEnabled: false,
          ),

          // ============================================
          // CENTER MARKER
          // ============================================

          const Center(
            child: Icon(
              Icons.location_pin,
              size: 50,
              color: Colors.red,
            ),
          ),

          // ============================================
          // SEARCH BAR
          // ============================================

          Positioned(
            top: 50,
            left: 25,
            right: 25,
            child: Column(
              children: [

                Material(
                  elevation: 4,
                  borderRadius:
                  BorderRadius.circular(12),
                  color: Colors.white,

                  child: TextField(
                    controller: searchController,

                    onChanged: (value) async {
                      await suggest(value);
                    },

                    decoration: InputDecoration(
                      hintText: 'Search',

                      prefixIcon:
                      const Icon(Icons.search),

                      filled: true,
                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),

                      contentPadding:
                      const EdgeInsets.symmetric(
                        vertical: 20,
                      ),
                    ),
                  ),
                ),

                // ======================================
                // SEARCH RESULTS
                // ======================================

                if (searchResults.isNotEmpty)
                  Container(
                    margin:
                    const EdgeInsets.only(top: 8),

                    constraints:
                    const BoxConstraints(
                      maxHeight: 300,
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

                    child: ListView.builder(
                      shrinkWrap: true,

                      itemCount:
                      searchResults.length,

                      itemBuilder:
                          (context, index) {
                        final SuggestItem item =
                        searchResults[index];

                        return ListTile(
                          leading: const Icon(
                            Icons.location_on,
                          ),

                          title: Text(
                            item.title,
                          ),

                          subtitle: Text(
                            item.displayText,
                          ),

                          onTap: () {
                            selectSuggestResult(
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

          // ============================================
          // CONFIRM BUTTON
          // ============================================

          Positioned(
            left: 25,
            right: 25,
            bottom: 30,
            child: ElevatedButton(
              onPressed: selectedPoint == null
                  ? null
                  : confirmLocation,

              style: ElevatedButton.styleFrom(
                padding:
                const EdgeInsets.symmetric(
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(12),
                ),
              ),

              child: const Text(
                'Set this location',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // ============================================
          // MY LOCATION
          // ============================================

          Positioned(
            right: 16,
            bottom: 100,
            child: FloatingActionButton(
              onPressed: () async {
                if (controller == null ||
                    currentLocation == null) {
                  return;
                }

                setState(() {
                  selectedPoint =
                      currentLocation;
                });

                await controller!.moveCamera(
                  animation: animation,

                  CameraUpdate
                      .newCameraPosition(
                    CameraPosition(
                      target:
                      currentLocation!,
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