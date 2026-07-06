import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<_MenuItem> menus = [
    _MenuItem("Dashboard", Icons.dashboard),
    _MenuItem("Products", Icons.inventory_2),
    _MenuItem("Orders", Icons.shopping_cart),
    _MenuItem("Customers", Icons.people),
    _MenuItem("Reports", Icons.bar_chart),
    _MenuItem("Settings", Icons.settings),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // ================= Sidebar =================
          Container(
            width: 240,
            color: const Color(0xFF03AC0E),
            child: Column(
              children: [
                Container(
                  height: 80,
                  alignment: Alignment.center,
                  child: const Text(
                    "Flutter MVVM",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                ),

                const Divider(color: Colors.white24, height: 1),

                Expanded(
                  child: ListView.builder(
                    itemCount: menus.length,
                    itemBuilder: (context, index) {
                      final menu = menus[index];
                      final selected = selectedIndex == index;

                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: selected ? Colors.white : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: ListTile(
                            leading: Icon(
                              menu.icon,
                              color: selected
                                  ? const Color(0xFF03AC0E)
                                  : Colors.white,
                            ),
                            title: Text(
                              menu.title,
                              style: TextStyle(
                                color: selected
                                    ? const Color(0xFF03AC0E)
                                    : Colors.white,
                                fontWeight: selected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                const Divider(color: Colors.white24),

                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "Version 1.0.0",
                    style: TextStyle(color: Colors.white70),
                  ),
                ),
              ],
            ),
          ),

          // ================= Main =================
          Expanded(
            child: Column(
              children: [
                // Header
                Container(
                  height: 70,
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: [
                      Text(
                        menus[selectedIndex].title,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.notifications_none),
                      ),

                      const SizedBox(width: 16),

                      const CircleAvatar(radius: 18, child: Icon(Icons.person)),
                    ],
                  ),
                ),

                const Divider(height: 1),

                // Content
                Expanded(
                  child: Container(
                    color: const Color(0xFFF8F9FA),
                    alignment: Alignment.center,
                    child: Text(
                      "${menus[selectedIndex].title} Page",
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // Footer
                Container(
                  height: 35,
                  alignment: Alignment.center,
                  color: Colors.white,
                  child: const Text(
                    "© 2026 Flutter MVVM Desktop",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;

  _MenuItem(this.title, this.icon);
}
