import 'package:flutter/material.dart';

class TodayMess extends StatelessWidget {
  TodayMess({super.key});

  final int currentday = DateTime.now().weekday;

  String getDayName() {
    switch (currentday) {
      case 1:
        return "Monday";
      case 2:
        return "Tuesday";
      case 3:
        return "Wednesday";
      case 4:
        return "Thursday";
      case 5:
        return "Friday";
      case 6:
        return "Saturday";
      case 7:
        return "Sunday";
      default:
        return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const Text(
          'Today Mess',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // Sunday
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: currentday == 7 ? Colors.teal : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Sun",
                  style: TextStyle(
                    color: currentday == 7 ? Colors.white : Colors.teal,
                  ),
                ),
              ),

              // Monday
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: currentday == 1 ? Colors.teal : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Mon",
                  style: TextStyle(
                    color: currentday == 1 ? Colors.white : Colors.teal,
                  ),
                ),
              ),

              // Tuesday
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: currentday == 2 ? Colors.teal : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Tue",
                  style: TextStyle(
                    color: currentday == 2 ? Colors.white : Colors.teal,
                  ),
                ),
              ),

              // Wednesday
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: currentday == 3 ? Colors.teal : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Wed",
                  style: TextStyle(
                    color: currentday == 3 ? Colors.white : Colors.teal,
                  ),
                ),
              ),

              // Thursday
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: currentday == 4 ? Colors.teal : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Thu",
                  style: TextStyle(
                    color: currentday == 4 ? Colors.white : Colors.teal,
                  ),
                ),
              ),

              // Friday
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: currentday == 5 ? Colors.teal : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Fri",
                  style: TextStyle(
                    color: currentday == 5 ? Colors.white : Colors.teal,
                  ),
                ),
              ),

              // Saturday
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: currentday == 6 ? Colors.teal : Colors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  "Sat",
                  style: TextStyle(
                    color: currentday == 6 ? Colors.white : Colors.teal,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            getDayName(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          SizedBox(height: 20),
          Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Breakfast
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "Breakfast",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade800,
                    ),
                  ),
                ),

                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      "data:image/jpeg;base64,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",
                      height: 65,
                      width: 65,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: const Text(
                    "Daal Chana with Paratha",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      "Not delivered yet",
                      style: TextStyle(
                        color: Colors.orange.shade700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  trailing: Icon(
                    Icons.check_circle,
                    color: Colors.teal,
                    size: 25,
                  ),
                ),

                Divider(color: Colors.grey.shade200, height: 20),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal.shade200),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dinner
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    "Dinner",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade800,
                    ),
                  ),
                ),

                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      "data:image/jpeg;base64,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",
                      height: 65,
                      width: 65,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: const Text(
                    "Daal Chana with Paratha",
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 5),
                    child: Text(
                      "Not delivered yet",
                      style: TextStyle(
                        color: Colors.orange.shade700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  trailing: Icon(
                    Icons.check_circle,
                    color: Colors.teal,
                    size: 25,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 40),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.teal.withValues(alpha: 0.2)),
              boxShadow: [
                BoxShadow(
                  color: Colors.teal.withValues(alpha: 0.07),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(Icons.schedule_rounded, size: 19, color: Colors.teal),
                    SizedBox(width: 8),
                    Text(
                      'Today Timings',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.wb_sunny_rounded,
                          size: 17,
                          color: Colors.orange,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Breakfast',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '8:00 AM – 9:30 AM',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 13),
                  child: Divider(height: 1, color: Color(0xFFEEEEEE)),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.nightlight_round,
                          size: 17,
                          color: Colors.indigo,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Dinner',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '7:30 PM – 9:00 PM',
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
