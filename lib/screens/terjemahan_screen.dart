import 'package:flutter/material.dart';
import '../widgets/header_appbar.dart';
import '../widgets/input.dart';

class TerjemahanScreen extends StatefulWidget {
  const TerjemahanScreen({super.key});

  @override
  State<TerjemahanScreen> createState() => _TerjemahanScreenState();
}

class _TerjemahanScreenState extends State<TerjemahanScreen> {
  final TextEditingController _jawaController = TextEditingController();
  final TextEditingController _indoController = TextEditingController();

  bool isSwap = false;

  @override
  void dispose() {
    _jawaController.dispose();
    _indoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HeaderAppbar(),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isSwap ? 'BAHASA INDONESIA' : 'BAHASA JAWA',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.close,
                            size: 28,
                            color: Colors.black54,
                          ),
                          onPressed: () {
                            if (isSwap) {
                              _indoController.clear();
                            } else {
                              _jawaController.clear();
                            }
                          },
                        ),
                      ],
                    ),
                    Input(
                      controller: isSwap ? _indoController : _jawaController,
                      placeholder: "Ketik atau ucapkan",
                      showMic: true,
                      showCamera: true,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: FloatingActionButton(
                  onPressed: () {
                    setState(() {
                      final temp = _jawaController.text;
                      _jawaController.text = _indoController.text;
                      _indoController.text = temp;
                      isSwap = !isSwap;
                    });
                  },
                  backgroundColor: const Color(0xFF1E88A1),
                  elevation: 4,
                  mini: false,
                  child: const Icon(Icons.import_export, color: Colors.white),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isSwap ? 'BAHASA JAWA' : 'BAHASA INDONESIA',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),

                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                Icons.copy,
                                size: 24,
                                color: Colors.black54,
                              ),
                              onPressed: () {},
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.share,
                                size: 24,
                                color: Colors.black54,
                              ),
                              onPressed: () {},
                            ),
                          ],
                        ),
                      ],
                    ),

                    Input(
                      controller: isSwap ? _jawaController : _indoController,
                      placeholder: "Hasil Terjemahan akan tampil disini",
                      showMic: false,
                      showCamera: false,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
