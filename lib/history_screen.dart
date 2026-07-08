
import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'data_store.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'Semua';



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Transaksi'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari transaksi...',
                prefixIcon: const Icon(Icons.search, size: 20),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: ['Semua', 'Pemasukan', 'Pengeluaran'].map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: ChoiceChip(
                    label: Text(
                      filter,
                      style: TextStyle(
                        color: isSelected
                            ? AppColors.background
                            : AppColors.textSecondary,
                        fontWeight:
                            isSelected ? FontWeight.w500 : FontWeight.w400,
                      ),
                    ),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      }
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ValueListenableBuilder<List<Map<String, dynamic>>>(
              valueListenable: DataStore.transactions,
              builder: (context, transactions, child) {
                if (transactions.isEmpty) {
                  return const Center(child: Text('Belum ada transaksi'));
                }
                
                return ListView.builder(
                  itemCount: transactions.length,
                  itemBuilder: (context, dateIndex) {
                    final group = transactions[dateIndex];
                    final date = group['date'] as String;
                    final items = group['items'] as List<Map<String, dynamic>>;

                    final filteredItems = items.where((item) {
                      final titleMatches = (item['title'] as String)
                          .toLowerCase()
                          .contains(_searchQuery);
                      final filterMatches = _selectedFilter == 'Semua' ||
                          (item['type'] as String) == _selectedFilter;
                      return titleMatches && filterMatches;
                    }).toList();

                    if (filteredItems.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20.0, vertical: 10.0),
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: AppColors.divider,
                                width: 1,
                              ),
                            ),
                          ),
                          child: Text(
                            date,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  letterSpacing: 1.0,
                                  fontWeight: FontWeight.w500,
                                ),
                          ),
                        ),
                        ...filteredItems.map((item) {
                          return ListTile(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            leading: Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color:
                                    (item['color'] as Color).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color:
                                      (item['color'] as Color).withOpacity(0.2),
                                  width: 1,
                                ),
                              ),
                              child: Icon(
                                item['icon'] as IconData,
                                size: 20,
                                color: item['color'] as Color,
                              ),
                            ),
                            title: Text(
                              item['title'] as String,
                              style:
                                  Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontSize: 14,
                                      ),
                            ),
                            subtitle: Text(
                              item['category'] as String,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            trailing: Text(
                              item['amount'] as String,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                color: item['color'] as Color,
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
