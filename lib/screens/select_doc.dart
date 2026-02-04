import 'package:flutter/material.dart';

class DocSelect extends StatefulWidget {
  const DocSelect({super.key});

  @override
  State<DocSelect> createState() => _DocSelectState();
}

class _DocSelectState extends State<DocSelect> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Document Selection')),
      body: const Center(child: Text('This is the Document Selection Screen')),
    );
  }
}
