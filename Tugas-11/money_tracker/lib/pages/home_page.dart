import 'package:flutter/material.dart';

import '../models/transaction.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import '../widgets/header_dashboard.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  // DATA TRANSAKSI
  final List<Transaction> transactions = [
    // Transaksi Baru 1
    Transaction(
      id: 8,
      title: 'Bonus Proyek',
      category: 'Gaji',
      amount: 750000,
      type: 'income',
      date: DateTime(2026, 11, 24),
    ),

    // Transaksi Baru 2
    Transaction(
      id: 7,
      title: 'Kopi & Camilan',
      category: 'Makanan',
      amount: 35000,
      type: 'expense',
      date: DateTime(2026, 11, 23),
    ),

    // Transaksi Baru 3
    Transaction(
      id: 6,
      title: 'Pulsa Internet',
      category: 'Kebutuhan',
      amount: 100000,
      type: 'expense',
      date: DateTime(2026, 11, 22),
    ),

    Transaction(
      id: 1,
      title: 'Belanja Bulanan',
      category: 'Belanja',
      amount: 350000,
      type: 'expense',
      date: DateTime(2026, 11, 21),
    ),

    Transaction(
      id: 2,
      title: 'Makan Siang',
      category: 'Makanan',
      amount: 50000,
      type: 'expense',
      date: DateTime(2026, 11, 21),
    ),

    Transaction(
      id: 3,
      title: 'Freelance',
      category: 'Gaji',
      amount: 650000,
      type: 'income',
      date: DateTime(2026, 11, 20),
    ),

    Transaction(
      id: 4,
      title: 'Transportasi',
      category: 'Transportasi',
      amount: 150000,
      type: 'expense',
      date: DateTime(2026, 11, 19),
    ),

    Transaction(
      id: 5,
      title: 'Uang Saku',
      category: 'Pendidikan',
      amount: 2000000,
      type: 'income',
      date: DateTime(2026, 11, 18),
    ),
  ];

  // MENGHITUNG TOTAL PEMASUKAN
  double get totalIncome {
    return transactions
        .where((t) => t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  // MENGHITUNG TOTAL PENGELUARAN
  double get totalExpense {
    return transactions
        .where((t) => !t.isIncome)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  // MENGHITUNG SALDO
  double get balance => totalIncome - totalExpense;

  // FORMAT RUPIAH
  String rupiah(double value) {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APP BAR
      appBar: AppBar(
        title: const Text(
          'Money Tracker',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,

        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tidak ada notifikasi baru')),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      // BODY
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),

              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 900),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // HEADER DASHBOARD
                      const HeaderDashboard(
                        title: 'Halo, Mahasiswa! 👋',
                        subtitle: 'Kelola keuanganmu dengan lebih baik',
                        icon: Icons.waving_hand_rounded,
                        titleSize: 22,
                      ),

                      const SizedBox(height: 24),

                      // KARTU SALDO
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),

                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF0F766E), Color(0xFF115E59)],
                          ),

                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: Row(
                          children: [
                            // INFORMASI SALDO
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  const Text(
                                    'Saldo Saat Ini',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,

                                    child: Text(
                                      rupiah(balance),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 8),

                                  const Text(
                                    'Total saldo keuanganmu',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 12),

                            // IKON SALDO
                            Container(
                              width: 58,
                              height: 58,

                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.15),
                                borderRadius: BorderRadius.circular(18),
                              ),

                              child: const Icon(
                                Icons.account_balance_wallet_rounded,
                                color: Colors.white,
                                size: 32,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // RINGKASAN KEUANGAN
                      const Text(
                        'Ringkasan Keuangan',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // SUMMARY CARD RESPONSIVE
                      LayoutBuilder(
                        builder: (context, cardConstraints) {
                          final incomeCard = SummaryCard(
                            title: 'Pemasukan',
                            amount: rupiah(totalIncome),
                            icon: Icons.arrow_upward_rounded,
                            color: Colors.green,
                            backgroundColor: Colors.green.shade50,
                            description: 'Total uang masuk',
                          );

                          final expenseCard = SummaryCard(
                            title: 'Pengeluaran',
                            amount: rupiah(totalExpense),
                            icon: Icons.arrow_downward_rounded,
                            color: Colors.red,
                            backgroundColor: Colors.red.shade50,
                            description: 'Total uang keluar',
                          );

                          // Layar sempit: kartu ditampilkan vertikal
                          if (cardConstraints.maxWidth < 340) {
                            return Column(
                              children: [
                                incomeCard,
                                const SizedBox(height: 12),
                                expenseCard,
                              ],
                            );
                          }

                          // Layar normal: kartu ditampilkan horizontal
                          return Row(
                            children: [
                              Expanded(child: incomeCard),

                              const SizedBox(width: 12),

                              Expanded(child: expenseCard),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 25),

                      // HEADER TRANSAKSI
                      HeaderDashboard(
                        title: 'Transaksi Terbaru',
                        subtitle: '${transactions.length} aktivitas keuangan',
                        icon: Icons.receipt_long_rounded,
                        titleSize: 18,
                      ),

                      const SizedBox(height: 15),

                      // DAFTAR TRANSAKSI
                      ...transactions.map(
                        (transaction) =>
                            TransactionTile(transaction: transaction),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),

      // FLOATING ACTION BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,

        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Fitur tambah transaksi akan dikembangkan pada Modul 3.',
              ),
            ),
          );
        },

        child: const Icon(Icons.add),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,

        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),

          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Analitik'),

          NavigationDestination(
            icon: Icon(Icons.receipt_long),
            label: 'Transaksi',
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
