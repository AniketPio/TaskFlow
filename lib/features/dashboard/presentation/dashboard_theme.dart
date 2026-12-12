
import 'package:flutter/material.dart';
import 'package:taskflow/features/dashboard/presentation/task_card.dart';

class DashboardScreen extends StatelessWidget{

  const DashboardScreen({super.key});

  @override
    Widget build(BuildContext context) {
      return Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            
          
            child: Padding(
                padding: EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  //DashBoard Header
                  const SizedBox(height: 25),

                  TextField(
                    decoration: InputDecoration(
                      hintText: "Search your tasks ...",
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: const Icon(Icons.tune),

                      filled: true,
                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  "Good Morning",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Lets Organize Your Day",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                      ),
                      // profile Avtar

                      const CircleAvatar(
                        radius: 26,
                        backgroundColor: Color(0xFFE0F0EA),
                        child: Icon(
                          Icons.person,
                          color: Color(0xFF176B55),
                          size: 30,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          color: Colors.white,
                          elevation: 1,
                          child: Padding(padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon( Icons.checklist,
                                  color: Color(0xFF176B55),
                                  size: 28,
                                  ),

                                  const SizedBox(height: 12),

                                  const Text( "12",
                                      style: TextStyle(
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                      ),
                                  ),
                                  const Text("Total Tasks",
                                      style: TextStyle(color: Colors.grey),),
                                ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),
                      Expanded(
                        child: Card(
                          color: Colors.white,
                          elevation: 1,
                          child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.check_circle_outline,
                                    color: Color(0xFF176B55),
                                    size: 28,
                                  ),
                                  const SizedBox(height: 12),

                                  const Text(
                                    "Completed",
                                    style: TextStyle(
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Recent Tasks",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextButton(
                          onPressed: (){
                            print("See all clicked");
                          },
                          child: const Text(
                            "see all",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w600,

                            ),
                          ),
                      )
                    ],
                  ),

                  const SizedBox(height: 15),

                  TaskCard(title: "Complete Flutter Ui", subtitle: "Today * 10:00 AM", icon: Icons.code, iconColor: Color(0xFF176B55), backgroundColor: Color(0xFFE0F0EA)),

                  TaskCard(title: "Review Dart Concepts", subtitle: "Today * 02:30 PM", icon: Icons.menu_book, iconColor: Colors.orange, backgroundColor: Color(0xFFFFF0D9)),

                  TaskCard(title: "Prepare Documentations", subtitle: "Tomorrow * 11:00 PM", icon: Icons.description, iconColor: Colors.indigo, backgroundColor: Color(0xFFE8E9FF)),

                ],
              ),
            ),
          ),  
        ),
      );

    }
}