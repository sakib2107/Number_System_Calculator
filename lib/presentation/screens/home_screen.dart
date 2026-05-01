import 'package:flutter/material.dart';
import '../../data/models/conversion_model.dart';
import '../../data/models/operation_model.dart';
import '../../data/operation_data.dart';
import '../widgets/feature_card.dart';
import 'operation_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  bool showAllConversions = false;
  bool showAllOperations = false;


  final List<OperationItem> operations = [
    OperationItem(
      title: "Binary Add",
      icon: Icons.add,
      model: OperationModel(
        title: "Binary Addition",
        subtitle: "Add Binary Numbers",
        numberType: NumberType.binary,
        operationType: OperationType.addition,
      ),
    ),
    OperationItem(
      title: "Binary Sub",
      icon: Icons.remove,
      model: OperationModel(
        title: "Binary Subtraction",
        subtitle: "Subtract Binary Numbers",
        numberType: NumberType.binary,
        operationType: OperationType.subtraction,
      ),
    ),
    OperationItem(
      title: "Hex Add",
      icon: Icons.add_circle,
      model: OperationModel(
        title: "Hex Addition",
        subtitle: "Add Hex Numbers",
        numberType: NumberType.hex,
        operationType: OperationType.addition,
      ),
    ),
    OperationItem(
      title: "Hex Sub",
      icon: Icons.remove_circle,
      model: OperationModel(
        title: "Hex Subtraction",
        subtitle: "Subtract Hex Numbers",
        numberType: NumberType.hex,
        operationType: OperationType.subtraction,
      ),
    ),
    OperationItem(
      title: "Octal Add",
      icon: Icons.add_circle,
      model: OperationModel(
        title: "Octal Addition",
        subtitle: "Add Octal Numbers",
        numberType: NumberType.octal,
        operationType: OperationType.addition,
      ),
    ),
    OperationItem(
      title: "Octal Sub",
      icon: Icons.remove_circle,
      model: OperationModel(
        title: "Octal Subtraction",
        subtitle: "Subtract Octal Numbers",
        numberType: NumberType.octal,
        operationType: OperationType.subtraction,
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {

    final List<ConversionModel> conversions = [
      ConversionModel(title: "Binary → Decimal", fromBase: 2, toBase: 10),
      ConversionModel(title: "Binary → Octal", fromBase: 2, toBase: 8),
      ConversionModel(title: "Binary → Hex", fromBase: 2, toBase: 16),
      ConversionModel(title: "Decimal → Binary", fromBase: 10, toBase: 2),
      ConversionModel(title: "Decimal → Octal", fromBase: 10, toBase: 8),
      ConversionModel(title: "Decimal → Hex", fromBase: 10, toBase: 16),
      ConversionModel(title: "Octal → Decimal", fromBase: 8, toBase: 10),
      ConversionModel(title: "Octal → Binary", fromBase: 8, toBase: 2),
      ConversionModel(title: "Octal → Hex", fromBase: 8, toBase: 16),
      ConversionModel(title: "Hex → Decimal", fromBase: 16, toBase: 10),
      ConversionModel(title: "Hex → Binary", fromBase: 16, toBase: 2),
      ConversionModel(title: "Hex → Octal", fromBase: 16, toBase: 8),
    ];

    final visibleConversions =
    showAllConversions ? conversions : conversions.take(4).toList();

    final visibleOperations =
    showAllOperations ? operations : operations.take(4).toList();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 🔷 Header
                const Center(
                  child: Text(
                    "Number System\n\t\t\t\t Calculator",
                    style:
                    TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "All Conversions & Operations in One Place",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 10),


                const Text(
                  "Conversions",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleConversions.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2,
                  ),
                  itemBuilder: (context, index) {
                    final item = visibleConversions[index];

                    return InkWell(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          '/converter',
                          arguments: {
                            "title": item.title,
                            "from": item.fromBase,
                            "to": item.toBase,
                          },
                        );
                      },
                      child: FeatureCard(item.title, Icons.calculate),
                    );
                  },
                ),


                if (conversions.length > 4)
                  Center(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          showAllConversions = !showAllConversions;
                        });
                      },
                      child: Text(
                        showAllConversions ? "Show Less" : "See More",
                      ),
                    ),
                  ),

                //const SizedBox(height: 10),


                const Text(
                  "Operations",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: visibleOperations.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2,
                  ),
                  itemBuilder: (context, index) {
                    final op = visibleOperations[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                OperationScreen(model: op.model),
                          ),
                        );
                      },
                      child: FeatureCard(op.title, op.icon),
                    );
                  },
                ),


                if (operations.length > 4)
                  Center(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          showAllOperations = !showAllOperations;
                        });
                      },
                      child: Text(
                        showAllOperations ? "Show Less" : "See More",
                      ),
                    ),
                  ),

                //const SizedBox(height: 20),

                // 🔷 Extra Section
                // const Text(
                //   "2's Complement",
                //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}