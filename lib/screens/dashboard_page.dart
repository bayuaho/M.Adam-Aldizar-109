import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/dashboard_card.dart';
import 'add_data_page.dart';
import 'data_page.dart';
import 'login_page.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final AuthService auth = AuthService();

  @override
  Widget build(BuildContext context) {
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await auth.logout();

              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              "Selamat Datang",
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: 5),

            Text(
              user?.email ?? "-",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            const DashboardCard(
              title: "Total Data",
              value: "0",
              icon: Icons.storage,
            ),

            const SizedBox(height: 12),

            const DashboardCard(
              title: "Total Kategori",
              value: "0",
              icon: Icons.category,
            ),

            const SizedBox(height: 12),

            const DashboardCard(
              title: "Data Hari Ini",
              value: "0",
              icon: Icons.today,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add),
                label: const Text("Tambah Data"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AddDataPage(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.list),
                label: const Text("Lihat Data"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DataPage(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}