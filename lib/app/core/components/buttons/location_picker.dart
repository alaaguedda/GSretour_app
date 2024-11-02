// import 'package:flutter/material.dart';
// import 'package:location_picker_flutter_map/location_picker_flutter_map.dart';

// class LocationPickerScreen extends StatelessWidget {
//   const LocationPickerScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Pick a Location'),
//       ),
//       body: FlutterLocationPicker(
//         initZoom: 11,
//         minZoomLevel: 5,
//         maxZoomLevel: 16,
//         trackMyPosition: true,
//         searchBarBackgroundColor: Colors.white,
//         selectedLocationButtonTextStyle: const TextStyle(fontSize: 18),
//         mapLanguage: 'en',
//         onError: (e) => print(e),
//         selectLocationButtonLeadingIcon: const Icon(Icons.check),
//         onPicked: (pickedData) {
//           Navigator.pop(context, pickedData); // Pass selected data back
//         },
//         showContributorBadgeForOSM: true,
//       ),
//     );
//   }
// }
