import 'package:flutter/material.dart';

void main() {
  runApp(const StudentDashboardApp());
}

class StudentDashboardApp extends StatelessWidget {
  const StudentDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Dashboard',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0866E8)),
        scaffoldBackgroundColor: const Color(0xFFF8FAFF),
        fontFamily: 'Roboto',
      ),
      home: const StudentDashboard(),
    );
  }
}

// =====================================================
// MAIN DASHBOARD
// =====================================================

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  int counter = 0;
  int selectedIndex = 0;

  // Student information
  final String studentName = 'Matahari Gracio Sinaga';
  final String studentNim = 'NRP: 5053251049';
  final String studentClass = 'Kelas: M';
  final String major = 'Rekayasa Perangkat Lunak';

  void incrementCounter() {
    setState(() {
      counter++;
    });
  }

  // Counter cannot go below zero
  void decrementCounter() {
    setState(() {
      if (counter > 0) {
        counter--;
      }
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
    });
  }

  // Bottom Navigation Pages
  final List<Widget> pages = const [HomePage(), CoursesPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0866E8),
        foregroundColor: Colors.white,
        title: const Text(
          'Student Dashboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),

      // Each navigation index displays a different page
      body: IndexedStack(
        index: selectedIndex,
        children: [
          HomePage(
            studentName: studentName,
            studentNim: studentNim,
            studentClass: studentClass,
            major: major,
            counter: counter,
            onIncrement: incrementCounter,
            onDecrement: decrementCounter,
            onReset: resetCounter,
          ),
          const CoursesPage(),
          ProfilePage(
            studentName: studentName,
            studentNim: studentNim,
            studentClass: studentClass,
            major: major,
          ),
        ],
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Courses',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// =====================================================
// HOME PAGE
// =====================================================

class HomePage extends StatelessWidget {
  final String studentName;
  final String studentNim;
  final String studentClass;
  final String major;

  final int counter;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onReset;

  const HomePage({
    super.key,
    this.studentName = 'Nama Mahasiswa',
    this.studentNim = 'NIM: 123456789',
    this.studentClass = 'Kelas: TI-4A',
    this.major = 'Teknik Informatika',
    this.counter = 0,
    this.onIncrement = _emptyCallback,
    this.onDecrement = _emptyCallback,
    this.onReset = _emptyCallback,
  });

  static void _emptyCallback() {}

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello, Student!',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF101828),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Welcome to Mobile Programming',
              style: TextStyle(fontSize: 17, color: Colors.blueGrey),
            ),

            const SizedBox(height: 25),

            // STUDENT PROFILE
            StudentProfileCard(
              studentName: studentName,
              studentNim: studentNim,
              studentClass: studentClass,
              major: major,
            ),

            const SizedBox(height: 25),

            // INTERACTIVE COUNTER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFFE0E7F2)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.06),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Interactive Counter',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(
                    '$counter',
                    style: const TextStyle(
                      fontSize: 55,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0866E8),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      counterButton(icon: Icons.remove, onPressed: onDecrement),

                      counterButton(icon: Icons.add, onPressed: onIncrement),

                      counterButton(
                        icon: Icons.refresh,
                        onPressed: onReset,
                        backgroundColor: const Color(0xFFDCEEFF),
                        iconColor: const Color(0xFF0866E8),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Counter cannot go below zero',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Learning Menu',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF101828),
              ),
            ),

            const SizedBox(height: 18),

            // LEARNING MENU
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.35,
              children: [
                menuCard(
                  context: context,
                  icon: Icons.code,
                  title: 'Flutter',
                  color: const Color(0xFFDCEEFF),
                  iconColor: Colors.blue,
                  description: 'Learn Flutter development.',
                ),

                menuCard(
                  context: context,
                  icon: Icons.school,
                  title: 'Courses',
                  color: const Color(0xFFFFEFD9),
                  iconColor: Colors.orange,
                  description: 'Explore available courses.',
                ),

                menuCard(
                  context: context,
                  icon: Icons.menu_book,
                  title: 'Materials',
                  color: const Color(0xFFDCF9DF),
                  iconColor: Colors.green,
                  description: 'Read learning materials.',
                ),

                menuCard(
                  context: context,
                  icon: Icons.assignment,
                  title: 'Assignments',
                  color: const Color(0xFFEDE1FF),
                  iconColor: Colors.deepPurple,
                  description: 'View your assignments.',
                ),

                // NEW MENU: GRADES
                menuCard(
                  context: context,
                  icon: Icons.grade,
                  title: 'Grades',
                  color: const Color(0xFFFFE0E0),
                  iconColor: Colors.red,
                  description: 'Check your academic grades.',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// STUDENT PROFILE CARD
// =====================================================

class StudentProfileCard extends StatelessWidget {
  final String studentName;
  final String studentNim;
  final String studentClass;
  final String major;

  const StudentProfileCard({
    super.key,
    required this.studentName,
    required this.studentNim,
    required this.studentClass,
    required this.major,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0879F9), Color(0xFF0756D8)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          // CircleAvatar with AssetImage
          const CircleAvatar(
            radius: 42,
            backgroundColor: Colors.white,
            backgroundImage: AssetImage('assets/images/profile.jpg'),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  studentName,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  major,
                  style: const TextStyle(fontSize: 14, color: Colors.white),
                ),

                const SizedBox(height: 5),

                Text(
                  studentNim,
                  style: const TextStyle(fontSize: 13, color: Colors.white),
                ),

                const SizedBox(height: 3),

                Text(
                  studentClass,
                  style: const TextStyle(fontSize: 13, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// COUNTER BUTTON COMPONENT
// =====================================================

Widget counterButton({
  required IconData icon,
  required VoidCallback onPressed,
  Color backgroundColor = const Color(0xFF0879F9),
  Color iconColor = Colors.white,
}) {
  return SizedBox(
    width: 75,
    height: 55,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: iconColor,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      child: Icon(icon, size: 27),
    ),
  );
}

// =====================================================
// LEARNING MENU COMPONENT
// =====================================================

Widget menuCard({
  required BuildContext context,
  required IconData icon,
  required String title,
  required Color color,
  required Color iconColor,
  required String description,
}) {
  return Card(
    elevation: 0,
    color: color,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
    child: InkWell(
      borderRadius: BorderRadius.circular(22),

      // Open a different page for each menu
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MenuDetailPage(
              title: title,
              icon: icon,
              iconColor: iconColor,
              description: description,
            ),
          ),
        );
      },

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 42, color: iconColor),

          const SizedBox(height: 10),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF101828),
            ),
          ),
        ],
      ),
    ),
  );
}

// =====================================================
// MENU DETAIL PAGE
// Each menu opens its own page
// =====================================================

class MenuDetailPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final String description;

  const MenuDetailPage({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF0866E8),
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 55,
                backgroundColor: iconColor.withOpacity(0.12),
                child: Icon(icon, size: 60, color: iconColor),
              ),

              const SizedBox(height: 25),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
              ),

              const SizedBox(height: 25),

              Text(
                'Welcome to the $title page!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =====================================================
// COURSES PAGE - BOTTOM NAVIGATION
// =====================================================

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Courses',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color(0xFF101828),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Explore your current courses.',
              style: TextStyle(fontSize: 16, color: Colors.blueGrey),
            ),

            const SizedBox(height: 25),

            courseCard(
              title: 'Mobile Programming',
              subtitle: 'Flutter and Dart',
              icon: Icons.phone_android,
              color: Colors.blue,
            ),

            courseCard(
              title: 'Web Programming',
              subtitle: 'HTML, CSS and JavaScript',
              icon: Icons.web,
              color: Colors.orange,
            ),

            courseCard(
              title: 'Database Systems',
              subtitle: 'Database Management',
              icon: Icons.storage,
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// COURSE CARD
// =====================================================

Widget courseCard({
  required String title,
  required String subtitle,
  required IconData icon,
  required Color color,
}) {
  return Card(
    margin: const EdgeInsets.only(bottom: 15),
    elevation: 0,
    color: Colors.white,
    child: ListTile(
      contentPadding: const EdgeInsets.all(15),
      leading: CircleAvatar(
        backgroundColor: color.withOpacity(0.12),
        child: Icon(icon, color: color),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    ),
  );
}

// =====================================================
// PROFILE PAGE - BOTTOM NAVIGATION
// =====================================================

class ProfilePage extends StatelessWidget {
  final String studentName;
  final String studentNim;
  final String studentClass;
  final String major;

  const ProfilePage({
    super.key,
    this.studentName = 'Matahari Gracio',
    this.studentNim = 'NRP: 5053251049',
    this.studentClass = 'Kelas: M',
    this.major = 'Rekayasa Perangkat Lunak',
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Profile picture
            const CircleAvatar(
              radius: 65,
              backgroundColor: Color(0xFFDCEEFF),
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),

            const SizedBox(height: 20),

            Text(
              studentName,
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(
              major,
              style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
            ),

            const SizedBox(height: 30),

            // Student information
            profileInfoCard(
              icon: Icons.badge,
              title: 'Student ID',
              value: studentNim,
            ),

            profileInfoCard(
              icon: Icons.class_,
              title: 'Class',
              value: studentClass,
            ),

            profileInfoCard(icon: Icons.school, title: 'Major', value: major),

            profileInfoCard(
              icon: Icons.email,
              title: 'Email',
              value: 'matahari.sinaga@gmail.com',
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// PROFILE INFORMATION CARD
// =====================================================

Widget profileInfoCard({
  required IconData icon,
  required String title,
  required String value,
}) {
  return Card(
    margin: const EdgeInsets.only(bottom: 12),
    elevation: 0,
    color: Colors.white,
    child: ListTile(
      leading: Icon(icon, color: const Color(0xFF0866E8), size: 28),
      title: Text(
        title,
        style: const TextStyle(fontSize: 13, color: Colors.blueGrey),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xFF101828),
        ),
      ),
    ),
  );
}
