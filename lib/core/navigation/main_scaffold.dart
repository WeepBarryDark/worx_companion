import 'package:flutter/material.dart';
import 'package:worx_companion/core/constants/app_routes.dart';

import '../../features/dashboard/views/dashboard_page.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 0;

   // ✅ Add GlobalKey to access Scaffold
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  //Pages for bottom navigation
  final List<Widget> _pages = const [
    DashboardPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: _scaffoldKey,  // ✅ Attach the key to Scaffold
        //Drawer menu
        drawer: _buildDrawer(context),

        // Body with IndexedStack (preserves state automatically)
        body:IndexedStack(
          index: _currentIndex,
          children: _pages,
        ),

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu),
                label: "Menu",
              ),
          ],
          onTap: (index){
            if(index== _pages.length){
              // Open drawer instead of navigating
              _scaffoldKey.currentState?.openDrawer();
            } else {
                setState(() {
                  _currentIndex = index;    
                });
            }
          },
          ),

    );
  }

  Widget _buildDrawer(BuildContext context) {
    return  Drawer(
      child: SafeArea(
        child:  ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start, //horizantal
                  mainAxisAlignment: MainAxisAlignment.end, //verticle 
                  children: [
                    Text(
                      'Worx Companion',
                      style: TextStyle(
                        color:  Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'visitor Management',
                      style: TextStyle(color: Colors.white70),
                    )
                  ],
                )
              ),
              ListTile(
                leading: const Icon(Icons.dashboard_outlined),
                title: const Text('Dashboard'),
                selected: _currentIndex == 0,
                onTap: (){
                  Navigator.pop(context);//close drawer
                  setState(() => _currentIndex = 0);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Log out'),
                onTap:() {
                  Navigator.pop(context);
                  _handleLogout(context);
                },
              )
          ],
        ) 
      ),
    );
  }

  void _handleLogout(BuildContext context) {
    //show confirmation dialog
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        title: const Text('Log Out'),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(onPressed: ()  {
            //close dialog
            Navigator.pop(context);
            // Navigate to login and remove all previous routes
            Navigator.pushNamedAndRemoveUntil(
              context,
              AppRoutes.login,
              (route) => false,
            );
          }, 
          child: const Text('Log out'),
          ),
        ],
      )
    );
  }

}