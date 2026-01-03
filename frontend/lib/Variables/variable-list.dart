import 'dart:ui';

import 'dark_light_color.dart';

late ColorProvider notifier;

final List<String> storyImages = [
  "Assets/Png/Grid-Photo1.jpg",
  "Assets/Png/Grid-Photo2.jpg",
  "Assets/Png/Grid-Photo3.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo5.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Png/Grid-Photo8.jpg",
  "Assets/Png/Grid-Photo9.jpg",
  "Assets/Png/Grid-Photo10.jpg",
  "Assets/Png/Grid-Photo11.jpg",
  "Assets/Png/Grid-Photo12.jpg",
];

final List<String> storyNames = [
  'My Story',
  'Olivia',
  'Sophia',
  'tokyo',
  'Ava',
  'Alexa',
  'Isabella',
  'Mia',
  'Amelia',
  'Harper',
  'Evelyn',
  'Abigail',
  'Emma',
  'Angel',
];

final List<String> categoryName = [
  "Haircut",
  "Make up",
  "Hair Styling",
  "Nails",
  "Massage",
  "Skincare",
];

final List<String> categoryImages = [
  'Assets/Image/category-01.png',
  'Assets/Image/category-02.png',
  'Assets/Image/category-03.png',
  'Assets/Image/category-04.png',
  'Assets/Image/category-05.png',
  'Assets/Image/category-01.png', // Reusing category-01 for Skincare (add category-06.png later if needed)
];

final List<String> tabIcons = [
  "Assets/Svgs/tab-1.svg",
  "Assets/Svgs/Search.svg", // Replaced location icon with search icon
  "Assets/Svgs/tab-3.svg",
  "Assets/Svgs/heart-icon.svg", // Replaced messages (tab-4) with favorites (heart-icon)
  "Assets/Svgs/tab-5.svg",
];

final List<String> salonNames = [
  'Salon de Luxe',
  'The Hair Studio',
  'Glamour & Glow',
  'Chic Cuts',
  'Blissful Beauty',
  'Urban Oasis Salon',
  'Style & Shine',
  'Shear Perfection',
  'Lavish Locks',
  'Elegance Hair Spa',
];

final List<String> salonsAddress = [
  '123 Luxes St, NY',
  '456 Studio Ave, CA',
  '789 Glow Rd, TX',
  '101 Chic Blvd, FL',
  '202 Bliss Ln, WA',
  '303 Oasis Ct, IL',
  '404 Style Dr, NV',
  '505 Shear St, AZ',
  '606 Lavish Pl, CO',
  '707 Elegance St, MA',
];

final List<String> salonImages = [
  "Assets/Image/salon-10.jpg",
  "Assets/Image/saloon1.jpg",
  "Assets/Image/salon-2.jpg",
  "Assets/Image/salon-9.jpg",
  "Assets/Image/salon-8.jpg",
  "Assets/Image/salon-9.jpg",
  "Assets/Image/saloon1.jpg",
  "Assets/Image/salon-3.jpeg",
  "Assets/Image/salon-8.jpg",
  "Assets/Image/salon-9.jpg",
];

final List<String> salonerImages = [
  "Assets/Image/saloner-1.jpg",
  "Assets/Image/saloner-2.jpeg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Image/saloner-5.jpg",
];

final List<String> salonerNames = [
  "Mason William",
  "Liam James",
  "Grace Johnson",
  "Noah Alexander ",
  "Olivia Marie",
  "Sophia David",
];

List<String> expertListImage = [
  "Assets/Image/Expert02.jpg",
  "Assets/Image/Expert04.jpg",
  "Assets/Image/Expert05.jpg",
  "Assets/Image/Expert03-removebg-preview.png",
];

List<String> gridListForGirls = [
  "Assets/Png/Grid-Photo1.jpg",
  "Assets/Png/Grid-Photo2.jpg",
  "Assets/Png/Grid-Photo3.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo5.jpg",
  "Assets/Png/Grid-Photo6.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Png/Grid-Photo8.jpg",
  "Assets/Png/Grid-Photo9.jpg",
  "Assets/Png/Grid-Photo10.jpg",
  "Assets/Png/Grid-Photo12.jpg",
  "Assets/Png/Grid-Photo11.jpg",
  "Assets/Png/Grid-Photo16.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Png/Grid-Photo13.jpg",
  "Assets/Png/Grid-Photo14.jpg",
];

final List<String> girlsHaircuts = [
  'Bob Cut',
  'Lob (Long Bob)',
  'Pixie Cut',
  'Shag Cut',
  'Curtain Bangs',
  'Blunt Cut',
  'Layered Cut',
  'Bangs',
  'Side-Swept Haircut',
  'Beach Waves',
];

final List<String> maleHaircutsImage = [
  "Assets/Image/men2.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/image 10.jpg",
  "Assets/Image/saloner-2.jpeg",
  "Assets/Image/saloner-4.jpg",
];
final List<String> maleHaircuts = [
  'Buzz Cut',
  'Pompadour',
  'Crew Cut',
  'Fade Cut',
  'Undercut',
];
final List<String> servicesList = [
  "Hair Style",
  "Hair Cut",
  "Hair Coloring",
  "Eye Makeup",
  "Shaving",
  "Hair Wash",
];

final List<String> socialIConsList = [
  "Assets/Svgs/01facebook.svg",
  "Assets/Svgs/01instagram.svg",
  "Assets/Svgs/01massanger.svg",
  "Assets/Svgs/01twitter.svg",
  "Assets/Svgs/01pintrest.svg",
];

final List<String> messageNames = [
  "Aiden Harris",
  "Sophia Carter",
  "Ethan Moore",
  "Olivia Bennett",
  "Liam Jacobs",
  "Emma Foster",
  "Lucas Richardson",
  "Mia Hughes",
  "James Anderson",
  "Isabella King"
];

final List<String> messagesList = [
  "Hey, how are you doing today?",
  "Don't forget to check the new updates!",
  "Can we catch up tomorrow at 5 PM?",
  "Please let me know if you need any help.",
  "Hope everything is going well with you.",
  "Looking forward to our meeting next week!",
  "Are you free for a call later today?",
  "Let me know if you have any questions about the project.",
  "It was great meeting you last night!",
  "Just wanted to remind you about the deadline tomorrow."
];

final List<String> messageImages = [
  "Assets/Image/men2.jpg",
  "Assets/Image/saloner-5.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Png/Grid-Photo16.jpg",
];

final List<String> inviteFriendsImages = [
  "Assets/Image/men2.jpg",
  "Assets/Image/story-3.jpg",
  "Assets/Image/men3.jpg",
  "Assets/Image/story-5.jpg",
  "Assets/Png/Grid-Photo4.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Image/saloner-4.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Png/Grid-Photo5.jpg",
  "Assets/Png/Grid-Photo6.jpg",
  "Assets/Png/Grid-Photo7.jpg",
  "Assets/Png/Grid-Photo8.jpg",
  "Assets/Png/Grid-Photo9.jpg",
  "Assets/Image/saloner-3.jpg",
  "Assets/Png/Grid-Photo16.jpg",
  "Assets/Png/Grid-Photo15.jpg",
  "Assets/Png/Grid-Photo13.jpg",
  "Assets/Png/Grid-Photo14.jpg",
];

final List<String> inviteFriendsName = [
  "David Miller",
  "Sophia Davis",
  "Michael Wilson",
  "Olivia Brown",
  "William Taylor",
  "Ava Jones",
  "James Smith",
  "Isabella Garcia",
  "Robert Lee",
  "Sophia Martinez",
  "Joseph Anderson",
  "Mia Rodriguez",
  "Daniel Thomas",
  "Chloe Moore",
  "Matthew Jackson",
  "Abigail Clark",
  "Christopher Wright",
  "Emma Lewis",
  "Benjamin Hall",
  "Michael",
  "Alexander",
  "James",
];


List<String> hairStyleList = [
  "Assets/Png/hairstyle_01.jpg",
  "Assets/Png/hairstyle_02.jpg",
  "Assets/Png/hairstyle_03.jpg",
  "Assets/Png/hairstyle_04.jpg",
  "Assets/Png/hairstyle_05.jpg",
];
List<String> hairstyles = ['Straight', 'Wavy', 'Curly', 'Braids', 'Bun'];

List<String> shortHairstylesForGirls = [
  "Pixie Cut",
  "Bob Cut",
  "Lob (Long Bob)",
  "Buzz Cut",
  "Undercut",
  "Shag Cut",
  "Blunt Cut",
  "Asymmetrical Bob",
  "Curly Pixie",
  "Stacked Bob"
];

List<String> shortHairStyle = [
  "Assets/Png/short1.jpg",
  "Assets/Png/short2.jpg",
  "Assets/Png/short3.jpg",
  "Assets/Png/short4.jpg",
  "Assets/Png/short5.jpg",
  "Assets/Png/short1.jpg",
  "Assets/Png/short2.jpg",
  "Assets/Png/short3.jpg",
  "Assets/Png/short4.jpg",
  "Assets/Png/short5.jpg",
];

List<String> longHairStyle = [
  "Assets/Png/long1.jpg",
  "Assets/Png/long2.jpg",
  "Assets/Png/long3.jpg",
  "Assets/Png/long4.jpg",
  "Assets/Png/long5.jpg",
  "Assets/Png/long1.jpg",
  "Assets/Png/long2.jpg",
  "Assets/Png/long3.jpg",
  "Assets/Png/long4.jpg",
  "Assets/Png/long5.jpg",
];

List<String> mediumHairStyle = [
  "Assets/Png/medium2.jpg",
  "Assets/Png/medium5.jpg",
  "Assets/Png/medium1.jpg",
  "Assets/Png/medium3.jpg",
  "Assets/Png/medium4.jpg",
  "Assets/Png/medium2.jpg",
  "Assets/Png/medium1.jpg",
  "Assets/Png/medium5.jpg",
  "Assets/Png/medium3.jpg",
  "Assets/Png/medium4.jpg",
];

List<String> mediumHairstyleName = [
  "Wavy Hair",
  "Straight Hair",
  "Layered Bob",
  "Curly Hair",
  "Blunt Cut",
  "Side-Swept Waves",
  "Beachy Waves",
  "Textured Lob",
  "Shaggy Hair",
  "Pixie Cut"
];

List<String> longHairstyleName = [
  "Loose Waves",
  "Straight Hair",
  "Layered Hair",
  "Curls",
  "Braided Hair",
  "Ponytail",
  "Side Swept Curls",
  "Beachy Waves",
  "Fishtail Braid",
  "Straight with Fringe"
];


List<String> assetSvgIconsForPhotos = [
  "Assets/Svgs/assetIcon01.svg",
  "Assets/Svgs/assetIcon02.svg",
  "Assets/Svgs/google_photo_icon.svg",
  "Assets/Svgs/snapchat_icon.svg",
];
List<String> assetNamesForPhotos = [
  "Camera",
  "Gallery",
  "Google photo",
  "Snapchat",
];

List<Color> assetContainerColorForPhotos = [
  const Color(0XFFFF9B9B),
  const Color(0XFFB3FF78),
  const Color(0XFFF0B2FF),
  const Color(0XFFFFF7B2),
];