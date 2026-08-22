// Future<void> searchAddress(String query) async {
//   if (query.trim().isEmpty) {
//     setState(() {
//       searchResults = [];
//     });
//     return;
//   }
//
//   setState(() {
//     isSearching = true;
//   });
//
//   try {
//     final result = await YandexSearch.searchByText(
//       searchText: query,
//
//       geometry: Geometry.fromPoint(
//         userPoint ??
//             const Point(
//               latitude: 40.1792,
//               longitude: 44.4991,
//             ),
//       ),
//
//       searchOptions: const SearchOptions(
//         searchType: SearchType.geo,
//         resultPageSize: 10,
//         geometry: true,
//       ),
//     );
//
//     print("this is Result:$result");
//     // 4.3.0:
//     // result = (SearchSession, Future<SearchSessionResult>)
//
//     final SearchSession searchSession = result.$1;
//
//     final SearchSessionResult response = await result.$2;
//
//     if (!mounted) return;
//
//     setState(() {
//       isSearching = false;
//
//       if (response.error != null) {
//         print('Search error: ${response.error}');
//         searchResults = [];
//       } else {
//         searchResults = response.items!;
//       }
//     });
//   } catch (e) {
//     print('Search exception: $e');
//
//     if (!mounted) return;
//
//     setState(() {
//       isSearching = false;
//       searchResults = [];
//     });
//   }
// }
