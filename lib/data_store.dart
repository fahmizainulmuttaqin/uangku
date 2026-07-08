import 'package:flutter/material.dart';
import 'app_theme.dart';

class DataStore {
  // Global memory storage using ValueNotifier for reactive UI
  static final ValueNotifier<List<Map<String, dynamic>>> transactions = ValueNotifier([
    {
      'date': '18 Juni 2026',
      'items': [
        {
          'title': 'Gaji Bulanan',
          'category': 'Pekerjaan',
          'amount': 'Rp 15.000.000',
          'type': 'Pemasukan',
          'icon': Icons.wallet,
          'color': AppColors.income,
        },
        {
          'title': 'Makan Siang Nasi Padang',
          'category': 'Makanan',
          'amount': '-Rp 35.000',
          'type': 'Pengeluaran',
          'icon': Icons.restaurant,
          'color': AppColors.expense,
        }
      ]
    },
    {
      'date': '17 Juni 2026',
      'items': [
        {
          'title': 'Belanja Bulanan Supermarket',
          'category': 'Kebutuhan',
          'amount': '-Rp 2.500.000',
          'type': 'Pengeluaran',
          'icon': Icons.shopping_bag,
          'color': AppColors.expense,
        },
        {
          'title': 'Beli Kopi Susu',
          'category': 'Hiburan',
          'amount': '-Rp 25.000',
          'type': 'Pengeluaran',
          'icon': Icons.coffee,
          'color': AppColors.expense,
        }
      ]
    },
  ]);

  static final ValueNotifier<List<Map<String, dynamic>>> budgets = ValueNotifier([
    {
      'category': 'Makanan & Restoran',
      'limit': 2000000.0,
      'used': 1350000.0,
      'icon': Icons.restaurant,
      'color': AppColors.accent,
    },
    {
      'category': 'Belanja Kebutuhan',
      'limit': 4000000.0,
      'used': 3800000.0,
      'icon': Icons.shopping_bag,
      'color': AppColors.warning,
    },
    {
      'category': 'Hiburan & Santai',
      'limit': 1500000.0,
      'used': 350000.0,
      'icon': Icons.sports_esports,
      'color': AppColors.accentPurple,
    },
    {
      'category': 'Transportasi Harian',
      'limit': 1000000.0,
      'used': 850000.0,
      'icon': Icons.directions_car,
      'color': AppColors.income,
    },
  ]);

  static void addTransaction(Map<String, dynamic> item, String date) {
    final current = List<Map<String, dynamic>>.from(transactions.value);
    
    final dateIndex = current.indexWhere((g) => g['date'] == date);
    if (dateIndex != -1) {
      final items = List<Map<String, dynamic>>.from(current[dateIndex]['items']);
      items.insert(0, item);
      current[dateIndex]['items'] = items;
    } else {
      current.insert(0, {
        'date': date,
        'items': [item],
      });
    }
    
    transactions.value = current;
  }

  static void addBudget(Map<String, dynamic> item) {
    final current = List<Map<String, dynamic>>.from(budgets.value);
    current.add(item);
    budgets.value = current;
  }

  static List<Map<String, dynamic>> get flatTransactions {
    final List<Map<String, dynamic>> flat = [];
    for (var group in transactions.value) {
      for (var item in group['items']) {
        flat.add(item);
      }
    }
    return flat;
  }
}
