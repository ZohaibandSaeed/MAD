import 'package:flutter/material.dart';

class MessHistoryItem {
  final String title;
  final String date;
  final String details;
  final int amount;
  final String status;

  const MessHistoryItem({
    required this.title,
    required this.date,
    required this.details,
    required this.amount,
    required this.status,
  });
}

class HistoryOfMessScreen extends StatefulWidget {
  const HistoryOfMessScreen({super.key});

  @override
  State<HistoryOfMessScreen> createState() => _HistoryOfMessScreenState();
}

class _HistoryOfMessScreenState extends State<HistoryOfMessScreen> {
  final List<String> _filters = const ['All', 'Paid', 'Pending', 'Paused'];
  String _selectedFilter = 'All';

  final List<MessHistoryItem> _historyItems = const [
    MessHistoryItem(
      title: 'December 2026 Mess Bill',
      date: '27 Dec 2026',
      details: '74 meals eaten • 6 paused • 4 extra orders',
      amount: 8450,
      status: 'Pending',
    ),
    MessHistoryItem(
      title: 'Lunch - Chicken Biryani',
      date: '26 Dec 2026',
      details: 'Regular meal + 1 extra raita',
      amount: 290,
      status: 'Paid',
    ),
    MessHistoryItem(
      title: 'Dinner - Daal Chawal',
      date: '25 Dec 2026',
      details: 'Paused before 5:00 PM cut-off',
      amount: 0,
      status: 'Paused',
    ),
    MessHistoryItem(
      title: 'November 2026 Mess Bill',
      date: '30 Nov 2026',
      details: '78 meals eaten • 4 paused • 2 extra orders',
      amount: 8920,
      status: 'Paid',
    ),
    MessHistoryItem(
      title: 'October 2026 Mess Bill',
      date: '31 Oct 2026',
      details: '72 meals eaten • 8 paused • 3 extra orders',
      amount: 8100,
      status: 'Paid',
    ),
    MessHistoryItem(
      title: 'September 2026 Mess Bill',
      date: '30 Sep 2026',
      details: '80 meals eaten • 2 paused • 1 extra order',
      amount: 9150,
      status: 'Paid',
    ),
  ];

  List<MessHistoryItem> get _filteredItems {
    if (_selectedFilter == 'All') return _historyItems;
    return _historyItems
        .where((item) => item.status == _selectedFilter)
        .toList();
  }

  Color _statusColor(String status) {
    if (status == 'Paid') return Colors.green;
    if (status == 'Pending') return Colors.orange;
    return Colors.blueGrey;
  }

  IconData _statusIcon(String status) {
    if (status == 'Paid') return Icons.check_circle_outline;
    if (status == 'Pending') return Icons.schedule;
    return Icons.pause_circle_outline;
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: const Text(
          'History of Mess',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overall summary card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mess Summary (Last 4 Months)',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Rs. 34,620',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildSummaryStat('Total Meals', '304'),
                      _buildSummaryStat('Paused', '20'),
                      _buildSummaryStat('Extras', '10'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Filter chips row
            Row(
              children: _filters.map((filter) {
                final isSelected = _selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: isSelected,
                    selectedColor: Colors.teal,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() {
                        _selectedFilter = filter;
                      });
                    },
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 16),

            Text(
              'Records (${items.length})',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 10),

            if (items.isEmpty)
              Card(
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Center(
                    child: Text(
                      'No $_selectedFilter records found.',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ),
                ),
              )
            else
              ListView.builder(
                itemCount: items.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = items[index];
                  final color = _statusColor(item.status);
                  return Card(
                    color: Colors.white,
                    elevation: 1,
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      leading: CircleAvatar(
                        backgroundColor: color.withValues(alpha: 0.12),
                        child: Icon(_statusIcon(item.status), color: color),
                      ),
                      title: Text(
                        item.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text('${item.date}\n${item.details}'),
                      isThreeLine: true,
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            item.amount == 0 ? 'Rs. 0' : 'Rs. ${item.amount}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.status,
                              style: TextStyle(
                                color: color,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
