import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 500,
                child: Image.asset('assets/doc.jpg', fit: BoxFit.fill),
              ),
              SizedBox(height: 20),
              SizedBox(height: 20),
              Text(
                'hope you are having a great day!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Roboto',
                ),
              ),
              Text(
                'let me help you view you some more',
                style: TextStyle(fontSize: 18, fontFamily: 'Roboto'),
              ),
              Expanded(child: Container()),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: Builder(
                  builder: (context) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 207, 62, 62),
                      ),
                      onPressed: () async {
                        final result = await FilePicker.platform.pickFiles(
                          type: FileType.any,
                        );
                        if (result == null) return;
                        final file = result.files.first;
                        openFile(file);
                      },
                      child: Text(
                        'View Documents Now →',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

void openFile(PlatformFile file) {
  OpenFile.open(file.path!);
}
