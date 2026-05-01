import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/operation_model.dart';
import '../../providers/operation_provider.dart';
import '../widgets/back_button.dart';
import '../widgets/result_box.dart';


class OperationScreen extends StatelessWidget {
  final OperationModel model;

  const OperationScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<OperationProvider>(context);

    final firstController = TextEditingController();
    final secondController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 110,
        backgroundColor: Colors.blue,
        title: Text(model.title,style: const TextStyle(color: Colors.white)),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        centerTitle: true,
      ),


      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              buildInput(
                firstController,
                "Enter first Number",
                    (val) => provider.setFirst(val),
              ),

              const SizedBox(height: 10),

              buildInput(
                secondController,
                "Enter Second Number",
                    (val) => provider.setSecond(val),
              ),

              const SizedBox(height: 20),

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
                    provider.calculate(
                        model.numberType, model.operationType
                    );
                  },
                  child: const Text(
                    "Calculate",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
        
              const SizedBox(height: 20),
        
              ResultBox(
                result: provider.result,
                error: provider.error,
              ),
        
              const SizedBox(height: 20),
        
              Row(
                children: [
                  CustomBackButton(),
                  const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                firstController.clear();
                secondController.clear(); // clear input field
                provider.reset();
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Reset"),
            ),
          ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInput(TextEditingController controller, String hint,
      Function(String) onChanged) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(),
      ),
    );
  }
}