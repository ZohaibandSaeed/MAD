import 'package:flutter/material.dart';

class MealPlanItem {
  String mealType;
  String dishName;
  String timing;
  int price;
  bool isSelected;

  MealPlanItem({
    required this.mealType,
    required this.dishName,
    required this.timing,
    required this.price,
    this.isSelected = true,
  });
}

class CreateMessScreen extends StatefulWidget {
  const CreateMessScreen({super.key});

  @override
  State<CreateMessScreen> createState() => _CreateMessScreenState();
}

class _CreateMessScreenState extends State<CreateMessScreen> {
  final TextEditingController _messNameController = TextEditingController(
    text: 'Hostel Alpha Mess',
  );
  final TextEditingController _budgetController = TextEditingController(
    text: '9000',
  );

  final List<String> _days = const [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  int _selectedDayIndex = 0;

  late final Map<String, List<MealPlanItem>> _weeklyMenu = {
    'Mon': [
      MealPlanItem(
        mealType: 'Breakfast',
        dishName: 'Paratha, Omelette & Chai',
        timing: '8:00 AM',
        price: 120,
      ),
      MealPlanItem(
        mealType: 'Lunch',
        dishName: 'Chicken Biryani & Raita',
        timing: '1:30 PM',
        price: 250,
      ),
      MealPlanItem(
        mealType: 'Dinner',
        dishName: 'Daal Makhni & Roti',
        timing: '8:00 PM',
        price: 180,
      ),
    ],
    'Tue': [
      MealPlanItem(
        mealType: 'Breakfast',
        dishName: 'Halwa Puri & Chana',
        timing: '8:00 AM',
        price: 140,
      ),
      MealPlanItem(
        mealType: 'Lunch',
        dishName: 'Chicken Karahi & Naan',
        timing: '1:30 PM',
        price: 280,
      ),
      MealPlanItem(
        mealType: 'Dinner',
        dishName: 'Aloo Palak & Rice',
        timing: '8:00 PM',
        price: 160,
      ),
    ],
    'Wed': [
      MealPlanItem(
        mealType: 'Breakfast',
        dishName: 'Bread, Egg & Tea',
        timing: '8:00 AM',
        price: 110,
      ),
      MealPlanItem(
        mealType: 'Lunch',
        dishName: 'Chana Pulao & Salad',
        timing: '1:30 PM',
        price: 200,
      ),
      MealPlanItem(
        mealType: 'Dinner',
        dishName: 'Chicken Korma & Roti',
        timing: '8:00 PM',
        price: 260,
      ),
    ],
    'Thu': [
      MealPlanItem(
        mealType: 'Breakfast',
        dishName: 'Aloo Paratha & Yogurt',
        timing: '8:00 AM',
        price: 130,
      ),
      MealPlanItem(
        mealType: 'Lunch',
        dishName: 'Mix Sabzi & Roti',
        timing: '1:30 PM',
        price: 170,
      ),
      MealPlanItem(
        mealType: 'Dinner',
        dishName: 'Beef Nihari & Naan',
        timing: '8:00 PM',
        price: 300,
      ),
    ],
    'Fri': [
      MealPlanItem(
        mealType: 'Breakfast',
        dishName: 'Paratha, Fried Egg & Chai',
        timing: '8:00 AM',
        price: 120,
      ),
      MealPlanItem(
        mealType: 'Lunch',
        dishName: 'Special Friday Biryani',
        timing: '2:00 PM',
        price: 270,
      ),
      MealPlanItem(
        mealType: 'Dinner',
        dishName: 'Daal Chawal & Pickle',
        timing: '8:00 PM',
        price: 160,
      ),
    ],
    'Sat': [
      MealPlanItem(
        mealType: 'Breakfast',
        dishName: 'Chana & Poori',
        timing: '9:00 AM',
        price: 150,
      ),
      MealPlanItem(
        mealType: 'Lunch',
        dishName: 'Chicken Pulao & Raita',
        timing: '2:00 PM',
        price: 240,
      ),
      MealPlanItem(
        mealType: 'Dinner',
        dishName: 'BBQ Tikka & Naan',
        timing: '8:30 PM',
        price: 320,
      ),
    ],
    'Sun': [
      MealPlanItem(
        mealType: 'Breakfast',
        dishName: 'Nihari & Fresh Naan',
        timing: '9:30 AM',
        price: 220,
      ),
      MealPlanItem(
        mealType: 'Lunch',
        dishName: 'Shahi Haleem & Roti',
        timing: '2:00 PM',
        price: 210,
      ),
      MealPlanItem(
        mealType: 'Dinner',
        dishName: 'Chicken Handi & Roti',
        timing: '8:00 PM',
        price: 290,
      ),
    ],
  };

  @override
  void dispose() {
    _messNameController.dispose();
    _budgetController.dispose();
    super.dispose();
  }

  String get _selectedDay => _days[_selectedDayIndex];

  List<MealPlanItem> get _currentDayMeals => _weeklyMenu[_selectedDay]!;

  int _calculateDailyTotal() {
    int total = 0;
    for (final meal in _currentDayMeals) {
      if (meal.isSelected) {
        total += meal.price;
      }
    }
    return total;
  }

  int _calculateMonthlyEstimate() {
    int weeklyTotal = 0;
    for (final meals in _weeklyMenu.values) {
      for (final meal in meals) {
        if (meal.isSelected) {
          weeklyTotal += meal.price;
        }
      }
    }
    return weeklyTotal * 4;
  }

  int _countSelectedMealsToday() {
    int count = 0;
    for (final meal in _currentDayMeals) {
      if (meal.isSelected) count++;
    }
    return count;
  }

  void _editMealDialog(MealPlanItem item) {
    final dishController = TextEditingController(text: item.dishName);
    final priceController = TextEditingController(text: item.price.toString());

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Edit ${item.mealType} ($_selectedDay)'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: dishController,
                decoration: const InputDecoration(
                  labelText: 'Dish Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price (Rs.)',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                final newDish = dishController.text.trim();
                final newPrice = int.tryParse(priceController.text.trim());
                if (newDish.isNotEmpty && newPrice != null && newPrice >= 0) {
                  setState(() {
                    item.dishName = newDish;
                    item.price = newPrice;
                  });
                }
                Navigator.pop(dialogContext);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  void _saveMessPlan() {
    final messName = _messNameController.text.trim();
    if (messName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a mess name.')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$messName saved! Est. Monthly Bill: Rs. ${_calculateMonthlyEstimate()}',
        ),
        backgroundColor: Colors.teal,
      ),
    );
  }

  IconData _iconForMeal(String mealType) {
    if (mealType == 'Breakfast') return Icons.free_breakfast;
    if (mealType == 'Lunch') return Icons.lunch_dining;
    return Icons.dinner_dining;
  }

  @override
  Widget build(BuildContext context) {
    final dailyTotal = _calculateDailyTotal();
    final monthlyEstimate = _calculateMonthlyEstimate();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        title: const Text(
          'Create Mess',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Mess details card
            Card(
              color: Colors.white,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Mess Plan Details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _messNameController,
                      decoration: InputDecoration(
                        labelText: 'Mess Name',
                        prefixIcon: const Icon(
                          Icons.restaurant,
                          color: Colors.teal,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _budgetController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Target Monthly Budget (Rs.)',
                        prefixIcon: const Icon(
                          Icons.account_balance_wallet_outlined,
                          color: Colors.teal,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Select Day',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),

            // Day selector strip (Mon - Sun)
            Row(
              children: List.generate(_days.length, (index) {
                final isSelected = _selectedDayIndex == index;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () {
                        setState(() {
                          _selectedDayIndex = index;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.teal : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isSelected
                                ? Colors.teal
                                : Colors.grey.shade300,
                          ),
                        ),
                        child: Text(
                          _days[index],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.teal,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 16),

            // Selected day menu list
            Text(
              '$_selectedDay Menu Plan',
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),

            Column(
              children: _currentDayMeals.map((meal) {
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
                      vertical: 6,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: meal.isSelected
                          ? const Color(0xFFE0F2F1)
                          : Colors.grey.shade200,
                      child: Icon(
                        _iconForMeal(meal.mealType),
                        color: meal.isSelected ? Colors.teal : Colors.grey,
                      ),
                    ),
                    title: Text(
                      meal.mealType,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${meal.dishName}\n${meal.timing}  •  Rs. ${meal.price}',
                    ),
                    isThreeLine: true,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: 'Edit meal',
                          icon: const Icon(
                            Icons.edit_outlined,
                            color: Colors.teal,
                            size: 20,
                          ),
                          onPressed: () => _editMealDialog(meal),
                        ),
                        Switch(
                          value: meal.isSelected,
                          activeThumbColor: Colors.teal,
                          onChanged: (value) {
                            setState(() {
                              meal.isSelected = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 8),

            // Live cost summary card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$_selectedDay Total (${_countSelectedMealsToday()} meals)',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rs. $dailyTotal',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        'Est. Monthly',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Rs. $monthlyEstimate',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Save button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _saveMessPlan,
                icon: const Icon(Icons.check_circle_outline),
                label: const Text(
                  'Save Mess Plan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
