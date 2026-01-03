// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:salontreand/Variables/variables.dart';
//
// class PhotoSelectFromGallary extends StatefulWidget {
//   const PhotoSelectFromGallary({super.key});
//
//   @override
//   State<PhotoSelectFromGallary> createState() => _PhotoSelectFromGallaryState();
// }
//
// class _PhotoSelectFromGallaryState extends State<PhotoSelectFromGallary> {
//
//   List<int> selectedIndices = [];
//
//
//   @override
//   Widget build(BuildContext context) {
//     notifier = Provider.of(context,listen: true);
//     return Scaffold(
//       backgroundColor: notifier.getBackgroundColor,
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(80),
//         child: Padding(
//           padding: const EdgeInsets.only(top: 40),
//           child: Row(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.all(10.0),
//                 child: GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       Navigator.pop(context);
//                     });
//                   },
//                   child: Container(
//                     width: 45,
//                     height: 45,
//                     decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border: Border.all(color: notifier.borderColor)),
//                     child: Center(
//                       child: SvgPicture.asset(
//                         "Assets/Svgs/arrow_left.svg",
//                         height: 25,
//                         width: 25,
//                         colorFilter:  ColorFilter.mode(
//                           notifier.mainTextColor,
//                           BlendMode.srcIn,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 3),
//               Text(
//                 "Payment",
//                 style: GoogleFonts.manrope(
//                   color: notifier.mainTextColor,
//                   fontWeight: FontWeight.w700,
//                   fontSize: 18,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
//         child: GridView.builder(
//           shrinkWrap: true,
//           physics: const BouncingScrollPhysics(),
//           itemCount: gridListForGirls.length,
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: 6,
//             mainAxisSpacing: 6,
//           ),
//           itemBuilder: (context, index) {
//             return GestureDetector(
//               onTap: () {
//                 setState(() {
//                   if (selectedIndices.contains(index)) {
//                     // If the index is already selected, remove it
//                     selectedIndices.remove(index);
//                   } else {
//                     // If the index is not selected, add it
//                     selectedIndices.add(index);
//                   }
//                 });
//               },
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(20),
//                   image: DecorationImage(
//                     image: AssetImage(gridListForGirls[index]),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//                 child: Stack(
//                   children: [
//                     // Display the circular container with count of selected items
//                     if (selectedIndices.contains(index))
//                       Positioned(
//                         top: 8,
//                         right: 8,
//                         child: Container(
//                           height: 30,
//                           width: 30,
//                           decoration: BoxDecoration(
//                             shape: BoxShape.circle,
//                             color: notifier
//                                 .primaryColor, // Green circle when selected
//                           ),
//                           child: Center(
//                             child: Text(
//                               (selectedIndices.length).toString(),
//                               // Display number of selected items
//                               style: const TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
