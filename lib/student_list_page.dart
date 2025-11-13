import 'package:flutter/material.dart';
import 'student_detail_page.dart';

class StudentListPage extends StatelessWidget {
  const StudentListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final students = [
      {'name': 'Irfan Imran', 'class': '4A', 'id':'DFI2401012', 'email': 'irfan@student.edu.my', 'phonenumber':'01112535187', 'academicadvisorname':'Sir Muslim'},
      {'name': 'Muhammad Fitri', 'class': '4A','id':'DFI2401013', 'email': 'fitri@student.edu.my', 'phonenumber':'0114456378', 'academicadvisorname':'Pn Zafrina'},
      {'name': 'Ammar Asyraf', 'class': '4A','id':'DFI2401014', 'email': 'ammar@student.edu.my', 'phonenumber':'012556745', 'academicadvisorname':'Sir Hasrul'},
      {'name': 'Amirul', 'class': '4A', 'id':'DFI2401015', 'email': 'amirul@student.edu.my', 'phonenumber':'0116674353', 'academicadvisorname':'Pn Zafrina'},
      {'name': 'Harith', 'class': '4A','id':'DFI2401016', 'email': 'harith@student.edu.my', 'phonenumber':'011442970', 'academicadvisorname':'Pn Rohana'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student List Page'),
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.person, color: Colors.deepPurple),
              title: Text(student['name']!),
              subtitle: Text('Class: ${student['class']}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StudentDetailPage(student: student),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
