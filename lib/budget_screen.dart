import 'dart:ui';
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'data_store.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {


    return Scaffold(
      appBar: AppBar(
        title: const Text('Anggaran Bulanan'),
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withOpacity(0.3),
              blurRadius: 16,
              spreadRadius: -4,
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: () {
            _showAddBudgetDialog(context);
          },
          icon: const Icon(Icons.add, size: 20),
          label: const Text('Buat Anggaran Baru'),
        ),
      ),
      body: ValueListenableBuilder<List<Map<String, dynamic>>>(
        valueListenable: DataStore.budgets,
        builder: (context, budgets, child) {
          return ListView.builder(
            padding: const EdgeInsets.all(20.0),
            itemCount: budgets.length,
            itemBuilder: (context, index) {
              final item = budgets[index];
              final double progress = item['limit'] > 0 ? item['used'] / item['limit'] : 0.0;
              final isWarning = progress > 0.9;

          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                child: Container(
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: AppColors.glassWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isWarning
                          ? AppColors.expense.withOpacity(0.3)
                          : AppColors.glassBorder,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: (item['color'] as Color).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color:
                                    (item['color'] as Color).withOpacity(0.2),
                                width: 1,
                              ),
                            ),
                            child: Icon(
                              item['icon'] as IconData,
                              color: item['color'] as Color,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              item['category'] as String,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontSize: 15),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: isWarning
                                  ? AppColors.expense.withOpacity(0.12)
                                  : AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: isWarning
                                    ? AppColors.expense.withOpacity(0.3)
                                    : AppColors.glassBorder,
                                width: 1,
                              ),
                            ),
                            child: Text(
                              '${(progress * 100).toStringAsFixed(0)}%',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                                color: isWarning
                                    ? AppColors.expense
                                    : AppColors.textSecondary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: AppColors.surfaceLight,
                          color:
                              isWarning ? AppColors.expense : item['color'] as Color,
                          minHeight: 6,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Terpakai Rp ${item['used']} dari Rp ${item['limit']}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          if (isWarning)
                            const Row(
                              children: [
                                Icon(Icons.warning_amber_rounded,
                                    color: AppColors.expense, size: 14),
                                SizedBox(width: 4),
                                Text(
                                  'Hampir Habis!',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: AppColors.expense,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
            },
          );
        },
      ),
    );
  }

  void _showAddBudgetDialog(BuildContext context) {
    final categoryController = TextEditingController();
    final limitController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: const Text('Tambah Anggaran', style: TextStyle(color: AppColors.textPrimary)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: categoryController,
                decoration: const InputDecoration(labelText: 'Kategori'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: limitController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Batas Anggaran (Rp)'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () {
                if (categoryController.text.isNotEmpty && limitController.text.isNotEmpty) {
                  DataStore.addBudget({
                    'category': categoryController.text,
                    'limit': double.tryParse(limitController.text) ?? 0.0,
                    'used': 0.0,
                    'icon': Icons.category,
                    'color': AppColors.accent,
                  });
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }
}
