import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagesScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _ImagesScreenState();
  }
}

class _ImagesScreenState extends State<ImagesScreen> {
  File? _localImage;
  Uint8List? _memoryImage;

  void _pickImage(ImageSource source) async {
    // source = camera / photo library
    final pickedFile = await ImagePicker().pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _localImage = File(pickedFile.path);
      });
    }
  }

  void _loadMemoryImage() async {
    final response = await http.get(Uri.parse(
        "https://images.freeimages.com/images/large-previews/56d/peacock-1169961.jpg"));
    if (response.statusCode == 200) {
      setState(() {
        _memoryImage = response.bodyBytes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Assets Image"),
        Image.asset(
          "assets/summer.jpg",
          height: 150,
          fit: BoxFit.cover,
        ),
        Text("Network Image"),
        Image.network(
          "https://media.istockphoto.com/id/1138506941/photo/portrait-of-four-young-kids-posing-on-a-sandy-lake-shore.webp?s=612x612&w=0&k=20&c=R5VnrLO0brjalu_8CG8is0Ek68fKXXlsMu6mXkZxBXU=",
          height: 150,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
        Text("File Image"),
        if (_localImage != null)
          Image.file(
            _localImage!,
            width: 150,
            height: 150,
          )
        else
          Image.asset(
            "assets/empty.jpg",
            height: 150,
            fit: BoxFit.cover,
          ),
        Row(
          children: [
            ElevatedButton(
                onPressed: () {
                  _pickImage(ImageSource.camera);
                },
                child: Text("Take A Photo")),
            ElevatedButton(
                onPressed: () {
                  _pickImage(ImageSource.gallery);
                },
                child: Text("Pick A Photo")),
          ],
        ),
        Text("Memory Image"),
        if (_memoryImage != null)
          Image.memory(
            _memoryImage!,
            height: 150,
            width: 150,
          )
        else
          Image.asset(
            "assets/empty.jpg",
            height: 150,
            fit: BoxFit.cover,
          ),
        ElevatedButton(
            onPressed: () {
              _loadMemoryImage();
            },
            child: Text("Load Image from API"))
      ],
    );
  }
}
