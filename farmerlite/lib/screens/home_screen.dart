import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import 'farmer_form_screen.dart';
import 'farmers_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int tabIndex = 0;

  void switchToFarmersTab() {
    setState(() => tabIndex = 1);
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      initialIndex: tabIndex,
      child: Scaffold(
        appBar: const AppHeader(),
        body: Column(
          children: [
            TabBar(
              onTap: (i) => setState(() => tabIndex = i),
              tabs: const [
                Tab(icon: Icon(Icons.person_add), text: "Register"),
                Tab(icon: Icon(Icons.people), text: "Farmers"),
              ],
            ),
            Expanded(
              child: TabBarView(
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  FarmerFormScreen(onSuccess: switchToFarmersTab),

                  // 🔑 KEY CHANGE FORCES REBUILD
                  FarmersListScreen(
                    key: ValueKey(tabIndex),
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
