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
        ],
      ),
    );
  }
}
