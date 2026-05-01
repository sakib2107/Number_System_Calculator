import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/converter_provider.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/input_field.dart';
import '../widgets/result_box.dart';
import '../widgets/back_button.dart';
import '../widgets/reset_button.dart';

class ConverterScreen extends StatefulWidget {
  final String title;
  final int fromBase;
  final int toBase;

  const ConverterScreen({
    super.key,
    required this.title,
    required this.fromBase,
    required this.toBase,
  });

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  final TextEditingController controller = TextEditingController();

  /// 🔥 MAP-BASED TIPS (CLEAN ARCHITECTURE)
  final Map<String, String> tipsMap = {
    "2-10": "Multiply each bit by 2^position (right to left) and sum all values.",
    "2-8": "Split binary into groups of 3 bits from right, then convert each group.",
    "2-16": "Split binary into groups of 4 bits from right, then convert each group.",

    "10-2": "Continuously divide by 2, record remainders, read bottom to top.",
    "10-8": "Continuously divide by 8, record remainders, read bottom to top.",
    "10-16": "Divide by 16 and convert remainders (10–15 = A–F).",

    "8-10": "Multiply each digit by 8^position and sum all values.",
    "8-2": "Convert each octal digit into 3-bit binary.",
    "8-16": "Octal → Binary → group into 4 bits for hex.",

    "16-10": "Multiply each digit by 16^position and sum values (A=10 to F=15).",
    "16-2": "Convert each hex digit into 4-bit binary.",
    "16-8": "Hex → Binary → group into 3 bits for octal.",
  };

  /// 🔹 Hint Generator
  String getHint() {
    switch (widget.fromBase) {
      case 2:
        return "Enter binary number";
      case 8:
        return "Enter octal number";
      case 10:
        return "Enter decimal number";
      case 16:
        return "Enter hexadecimal number";
      default:
        return "Enter number in base ${widget.fromBase}";
    }
  }

  /// 🔹 Tip Generator (MAP BASED)
  String getTip() {
    String key = "${widget.fromBase}-${widget.toBase}";
    return tipsMap[key] ?? "Select a valid conversion to see tips.";
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ConverterProvider>();

    return Scaffold(
      appBar: CustomAppBar(
        title: widget.title,
        subtitle: "Convert to Base ${widget.toBase}",
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// 🔹 INPUT FIELD
              InputField(
                controller: controller,
                hint: getHint(),
                onClear: () {
                  controller.clear();
                  provider.clear();
                },
              ),

              const SizedBox(height: 20),

              /// 🔹 CONVERT BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    provider.convert(
                      controller.text,
                      widget.fromBase,
                      widget.toBase,
                    );
                  },
                  child: const Text(
                    "Convert",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 RESULT BOX
              ResultBox(
                result: provider.result,
                error: provider.error,
              ),

              const SizedBox(height: 20),

              /// 🔹 TIP CARD (MAP BASED)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb, color: Colors.blue),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        getTip(),
                        style: const TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// 🔹 BOTTOM BUTTONS
              Row(
                children: [
                  CustomBackButton(),
                  const SizedBox(width: 12),
                  ResetButton(
                    controller: controller,
                    provider: provider,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}