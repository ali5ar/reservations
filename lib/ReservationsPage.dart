import 'package:flutter/material.dart';

class ReservationsPage extends StatefulWidget {
  @override
  _ReservationsPageState createState() => _ReservationsPageState();
}

class _ReservationsPageState extends State<ReservationsPage> {
  String _selectedFilter = "الكل";

  final List<Map<String, dynamic>> reservations = [
    {
      "type": "تكسي",
      "title": "تاكسي . مجدول",
      "time": "16  فبراير 2025 - 2:55 ص",
      "clock": " 2:55 مساءً",
      "from": "حي الامير",
      "to": "أبو صخير",
      "price": "5000 د.ع"
    },
    {
      "type": "توصيل",
      "title": "توصيل",
      "time": "16 فبراير 2025 - 8:00 م",
      "clock": " 12:00 صباحاً",
      "from": "المطار",
      "to": "المكرمة",
      "price": "5000 د.ع"
    },
    {
      "type": "تكسي",
      "title": "تكسي . نشط",
      "time": "16 فبراير 2025 - 8:00 م",
      "clock": "اليوم 8:00 مساءً",
      "from": "الكوفة",
      "to": "المهندسين",
      "price": "د.ع5000"
    },
    
  ];

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> filteredReservations;
    if (_selectedFilter == "الكل") {
      filteredReservations = reservations;
    } else {
      filteredReservations =
          reservations.where((r) => r["type"] == _selectedFilter).toList();
    }

    return Scaffold(
      body: Column(
        children: [
          // الأزرار المقسمة في الأعلى
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: "الكل", label: Text("الكل")),
                ButtonSegment(value: "تكسي", label: Text("تكسي")),
                ButtonSegment(value: "توصيل", label: Text("توصيل")),
              ],
              selected: {_selectedFilter},
              onSelectionChanged: (newSelection) {
                setState(() {
                  _selectedFilter = newSelection.first;
                });
              },
            ),
          ),

          // القائمة حسب الفلتر
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredReservations.length,
              itemBuilder: (context, index) {
                final item = filteredReservations[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10.0),
                  padding: const EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                          color: Colors.white, // لون الخلفية
                          borderRadius: BorderRadius.circular(20), // الحواف الدائرية
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 5,
                              offset: Offset(0, 2), // ظل خفيف لرفع الشكل
                            ),
                          ],
                        ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10.0),
                            decoration: BoxDecoration(
                            color: item["type"] == "تكسي"? Colors.amber: Colors.blue, // لون الخلفية
                            borderRadius: BorderRadius.circular(9),
                            ),
                            child: Icon(
                                    item["type"] == "تكسي"
                                    ? Icons.local_taxi
                                    : Icons.delivery_dining,
                                    color:  Colors.white,
                                   ),
                          ),
                          const SizedBox(width: 15),
                          Text("${item["title"]} \n${item["time"]}", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold) , textAlign: TextAlign.start, ),
                          
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Icon(Icons.circle_outlined, size: 10, color: Colors.black),
                          SizedBox(
                            width: 7,
                          ),
                          Text("${item["from"]} " , style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      SizedBox(height: 22),
                      Row(
                        children: [
                          Icon(Icons.circle, size: 10, color: Colors.black),
                          SizedBox( width: 7,),
                          Text("${item["to"]} " , style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      SizedBox(height: 22),
                      Container(color: Colors.black, height: 0.08,),
                      SizedBox(height: 7,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${item["clock"]}", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blue)),
                          Text("${item["price"]}", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

