import 'package:flutter/material.dart';

class Input extends StatefulWidget {
  final String placeholder;
  final bool showMic;
  final bool showCamera;
  final TextEditingController? controller;

  const Input({
    super.key,
    required this.placeholder,
    this.showMic = false,
    this.showCamera = false,
    this.controller,
  });

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!_focusNode.hasFocus) {
          _focusNode.requestFocus();
        }
      },
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 80.0),
              child: TextField(
                controller: widget.controller,
                focusNode: _focusNode,
                maxLines: null,
                keyboardType: TextInputType.multiline,
                decoration: InputDecoration(
                  hintText: widget.placeholder,
                  hintStyle: TextStyle(fontSize: 16, color: Colors.grey[800]),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.showMic)
                    IconButton(
                      icon: Icon(Icons.mic, color: Colors.grey[500], size: 24),
                      onPressed: () {},
                    ),
                  if (widget.showCamera)
                    IconButton(
                      icon: Icon(
                        Icons.camera_alt,
                        color: Colors.grey[500],
                        size: 24,
                      ),
                      onPressed: () {},
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
