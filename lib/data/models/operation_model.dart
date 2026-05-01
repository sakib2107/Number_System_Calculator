enum NumberType { binary, octal, decimal, hex }
enum OperationType { addition, subtraction }

class OperationModel {
  final String title;
  final String subtitle;
  final NumberType numberType;
  final OperationType operationType;

  OperationModel({
    required this.title,
    required this.subtitle,
    required this.numberType,
    required this.operationType,
  });
}

