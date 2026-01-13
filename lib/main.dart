
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';



void main() {
runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'تطبيق الماس',
theme: ThemeData(
primarySwatch: Colors.blue,
useMaterial3: true,
),
home: const MainPage(),
);
}
}

class MainPage extends StatefulWidget {
const MainPage({super.key});

@override
State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
// متغيرات Image Picker
File? _selectedImage;
final ImagePicker _picker = ImagePicker();
double _sliderValue = 50.0;

// دالة لالتقاط صورة من الكاميرا
Future<void> _takePhoto() async {
final XFile? image = await _picker.pickImage(source: ImageSource.camera);
if (image != null) {
setState(() {
_selectedImage = File(image.path);
});
}
}

// دالة لاختيار صورة من المعرض
Future<void> _pickFromGallery() async {
final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
if (image != null) {
setState(() {
_selectedImage = File(image.path);
});
}
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text('تطبيق الماس'),
centerTitle: true,
),
body: SingleChildScrollView(
padding: const EdgeInsets.all(20.0),
child: Column(
crossAxisAlignment: CrossAxisAlignment.center,
children: [
// قسم Image Picker
_buildImagePickerSection(),
const SizedBox(height: 30),

// قسم Slider
_buildSliderSection(),
const SizedBox(height: 20),

// عرض القيمة الحالية للـ Slider
Text(
'القيمة الحالية: ${_sliderValue.toStringAsFixed(1)}',
style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
),
],
),
),
);
}

// واجهة اختيار الصور
Widget _buildImagePickerSection() {
return Column(
children: [
const Text(
'اختيار الصور',
style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
),
const SizedBox(height: 15),

// عرض الصورة المختارة
Container(
width: 200,
height: 200,
decoration: BoxDecoration(
border: Border.all(color: Colors.grey),
borderRadius: BorderRadius.circular(10),
),
child: _selectedImage == null
? const Center(
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Icon(Icons.image, size: 50, color: Colors.grey),
SizedBox(height: 10),
Text('لا توجد صورة'),
],
),
)
    : ClipRRect(
borderRadius: BorderRadius.circular(10),
child: Image.file(_selectedImage!, fit: BoxFit.cover),
),
),
const SizedBox(height: 20),

// أزرار الاختيار
Row(
mainAxisAlignment: MainAxisAlignment.spaceEvenly,
children: [
ElevatedButton.icon(
onPressed: _takePhoto,
icon: const Icon(Icons.camera_alt),
label: const Text('التقاط صورة'),
style: ElevatedButton.styleFrom(
padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
),
),
ElevatedButton.icon(
onPressed: _pickFromGallery,
icon: const Icon(Icons.photo_library),
label: const Text('المعرض'),
style: ElevatedButton.styleFrom(
padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
),
),
],
),
],
);
}

// واجهة الـ Slider
Widget _buildSliderSection() {
return Column(
children: [
const Text(
'متحكم Slider',
style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
),
const SizedBox(height: 15),

Slider(
value: _sliderValue,
min: 0,
max: 100,
divisions: 10,
label: _sliderValue.toStringAsFixed(1),
onChanged: (double value) {
setState(() {
_sliderValue = value;
});
},
activeColor: Colors.blue,
inactiveColor: Colors.grey[300],
),

// مؤشرات القيم
Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: const [
Text('0'),
Text('50'),
Text('100'),
],
),
],
);
}
}







