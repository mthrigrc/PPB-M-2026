import 'package:flutter/material.dart';

import '../models/transaction.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;

  const TransactionTile({super.key, required this.transaction});

  // Menentukan warna berdasarkan jenis transaksi
  Color get transactionColor {
    return transaction.isIncome ? Colors.green : Colors.red;
  }

  // Menentukan ikon berdasarkan kategori
  IconData get transactionIcon {
    if (transaction.isIncome) {
      return Icons.account_balance_wallet_rounded;
    }

    final category = transaction.category.toLowerCase();

    if (category.contains('belanja')) {
      return Icons.shopping_bag_rounded;
    } else if (category.contains('makanan')) {
      return Icons.restaurant_rounded;
    } else if (category.contains('transportasi')) {
      return Icons.directions_car_rounded;
    } else if (category.contains('pendidikan')) {
      return Icons.school_rounded;
    }

    return Icons.receipt_long_rounded;
  }

  // Format nominal Rupiah
  String formatRupiah(double value) {
    final digits = value.round().toString();
    final buffer = StringBuffer();

    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write('.');
      }

      buffer.write(digits[i]);
    }

    return 'Rp ${buffer.toString()}';
  }

  // Format tanggal
  String formatDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];

    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final isIncome = transaction.isIncome;
    final color = transactionColor;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),

      child: Row(
        children: [
          // Ikon transaksi
          Container(
            width: 46,
            height: 46,

            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(transactionIcon, color: color, size: 22),
          ),

          const SizedBox(width: 12),

          // Informasi transaksi
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  transaction.category,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_rounded,
                      size: 12,
                      color: Colors.grey.shade500,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      formatDate(transaction.date),
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Nominal transaksi
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 125),

            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerRight,
              child: Text(
                '${isIncome ? '+' : '-'}${formatRupiah(transaction.amount)}',

                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
