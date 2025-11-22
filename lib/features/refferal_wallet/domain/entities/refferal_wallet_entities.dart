class TransactionEntry {
  final String title;
  final String date;
  final String amount;
  final bool isCredit;
  final String status; // Used for "Pending" on credits

  TransactionEntry({
    required this.title,
    required this.date,
    required this.amount,
    this.isCredit = true,
    this.status = '',
  });
}