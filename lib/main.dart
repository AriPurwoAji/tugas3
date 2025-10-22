import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Tugas 3",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Aplikasi pertamaku"),
          backgroundColor: const Color.fromARGB(255, 59, 94, 122),
          actions: [
            IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
          ],
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text('Selamat datang di aplikasi pertamaku'),
              Icon(Icons.home, size: 50),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            print('Tambah data');
          },
          child: const Icon(Icons.add),
        ),
        drawer: Drawer(
          child: ListView(
            children: const [
              UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 59, 94, 122),
                ),
                accountName: Text("Ari Purwo Aji"),
                accountEmail: Text("aripurwo02@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage('profile.png'),
                ),
              ),
              ListTile(leading: Icon(Icons.person), title: Text('Profil')),
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Pengaturan'),
              ),
              ListTile(leading: Icon(Icons.logout), title: Text('Keluar')),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Cari'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
          ],
          fixedColor: const Color.fromARGB(255, 118, 184, 237), // untuk Icons
          backgroundColor: Colors.grey[200], // background
        ),
      ),
    );
  }
}
