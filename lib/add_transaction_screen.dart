import 'dart:ui';
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'data_store.dart';

class AddTransactionScreen extends StatefulWidget {
  const AddTransactionScreen({super.key});

  @override
  State<AddTransactionScreen> createState() => _AddTransactionScreenState();
}

class _AddTransactionScreenState extends State<AddTransactionScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _amountController = TextEditingController(text: '0');
  final _noteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _selectedCategory;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Makanan', 'icon': Icons.restaurant},
    {'name': 'Belanja', 'icon': Icons.shopping_bag},
    {'name': 'Hiburan', 'icon': Icons.sports_esports},
    {'name': 'Transport', 'icon': Icons.directions_car},
    {'name': 'Pendidikan', 'icon': Icons.school},
    {'name': 'Kesehatan', 'icon': Icons.medical_services},
    {'name': 'Gaji', 'icon': Icons.wallet},
    {'name': 'Investasi', 'icon': Icons.trending_up},
  ];

  final List<String> _keypadKeys = [
    '1', '2', '3',
    '4', '5', '6',
    '7', '8', '9',
    'C', '0', '⌫'
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _onKeyPress(String value) {
    setState(() {
      String current = _amountController.text;
      if (value == 'C') {
        _amountController.text = '0';
      } else if (value == '⌫') {
        if (current.length > 1) {
          _amountController.text = current.substring(0, current.length - 1);
        } else {
          _amountController.text = '0';
        }
      } else {
        if (current == '0') {
          _amountController.text = value;
        } else {
          _amountController.text = current + value;
        }
      }
    });
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Transaksi'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Pengeluaran'),
            Tab(text: 'Pemasukan'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24.0, vertical: 28.0),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.accent.withOpacity(0.08),
                        AppColors.accentPurple.withOpacity(0.05),
                      ],
                    ),
                    border: const Border(
                      bottom:
                          BorderSide(color: AppColors.glassBorder, width: 1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Total Nominal (Rp)',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _amountController.text,
                        style: const TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w600,
                          color: AppColors.accent,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pilih Kategori',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          letterSpacing: 1.0,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 85,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      itemBuilder: (context, index) {
                        final cat = _categories[index];
                        final isSelected = _selectedCategory == cat['name'];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedCategory = cat['name'] as String;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 16.0),
                            child: Column(
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: 48,
                                  height: 48,
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? AppColors.accent
                                        : AppColors.surfaceLight,
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.accent
                                          : AppColors.glassBorder,
                                      width: 1,
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: AppColors.accent
                                                  .withOpacity(0.3),
                                              blurRadius: 12,
                                              spreadRadius: -2,
                                            ),
                                          ]
                                        : [],
                                  ),
                                  child: Icon(
                                    cat['icon'] as IconData,
                                    size: 22,
                                    color: isSelected
                                        ? AppColors.background
                                        : AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  cat['name'] as String,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: isSelected
                                        ? FontWeight.w500
                                        : FontWeight.w400,
                                    color: isSelected
                                        ? AppColors.accent
                                        : AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 2.2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: _keypadKeys.length,
                itemBuilder: (context, index) {
                  final key = _keypadKeys[index];
                  final isAction = key == 'C' || key == '⌫';
                  return InkWell(
                    onTap: () => _onKeyPress(key),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isAction
                            ? AppColors.accent.withOpacity(0.08)
                            : AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isAction
                              ? AppColors.accent.withOpacity(0.2)
                              : AppColors.glassBorder,
                          width: 1,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        key,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: isAction
                              ? AppColors.accent
                              : AppColors.textPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.divider,
                          width: 1,
                        ),
                      ),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.calendar_today,
                        size: 20,
                        color: AppColors.textSecondary,
                      ),
                      title: Text(
                        'Tanggal Transaksi',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: 14,
                            ),
                      ),
                      subtitle: Text(
                        '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: AppColors.textMuted,
                      ),
                      onTap: () => _selectDate(context),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _noteController,
                    decoration: const InputDecoration(
                      labelText: 'Catatan tambahan',
                      prefixIcon: Icon(Icons.note_alt_outlined),
                    ),
                  ),
                  const SizedBox(height: 32),
                  GlowBox(
                    color: AppColors.accent,
                    blurRadius: 20,
                    child: SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton(
                        onPressed: () {
                          if (_selectedCategory == null || _amountController.text == '0') return;
                          
                          final isExpense = _tabController.index == 0;
                          final amountText = 'Rp ${_amountController.text}';
                          
                          final catIcon = _categories.firstWhere((c) => c['name'] == _selectedCategory)['icon'] as IconData;
                          
                          final monthNames = ['', 'Juni', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'];
                          final dateStr = '${_selectedDate.day} ${monthNames[_selectedDate.month]} ${_selectedDate.year}';
                          
                          DataStore.addTransaction({
                            'title': _noteController.text.isEmpty ? _selectedCategory! : _noteController.text,
                            'category': _selectedCategory,
                            'amount': isExpense ? '-$amountText' : amountText,
                            'type': isExpense ? 'Pengeluaran' : 'Pemasukan',
                            'icon': catIcon,
                            'color': isExpense ? AppColors.expense : AppColors.income,
                          }, dateStr);
                          
                          Navigator.pop(context);
                        },
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Simpan Transaksi',
                          style: TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
