class Transaction {
  final int id;
  final String title;
  final String category;
  final double amount;
  final String type;
  final DateTime date;

  const Transaction({
    required this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.type,
    required this.date,
  });

  bool get isIncome => type == 'income';
}
