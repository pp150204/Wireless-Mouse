import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wifi_mouse/app/controllers/touchpad_controller.dart';
import 'package:wifi_mouse/app/view/widgets/status_indicator.dart';

class KeyboardScreen extends StatefulWidget {
  const KeyboardScreen({super.key});

  @override
  State<KeyboardScreen> createState() => _KeyboardScreenState();
}

class _KeyboardScreenState extends State<KeyboardScreen> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        FocusScope.of(context).requestFocus(_focusNode);
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<TouchpadController>();
    return Scaffold(
      body: Column(
        children: [
          const StatusIndicator(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: TextField(
                focusNode: _focusNode,
                controller: controller.textController,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(fontSize: 18),
                maxLines: null,
                decoration: const InputDecoration(
                  hintText: 'Type here and it will appear on your PC…',
                  border: OutlineInputBorder(),
                ),
                onChanged: controller.onTextChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

