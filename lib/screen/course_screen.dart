import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/course.dart';
import 'add_course_screen.dart';
import 'edit_course_screen.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});
  @override
  _CourseScreenState createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  late Future<List<Course>> courses;

  @override
  void initState() {
    super.initState();
    courses = fetchCourses();
  }

  Future<List<Course>> fetchCourses() async {
    final response = await http.get(
      Uri.parse("http://192.168.1.49/%E0%B9%82%E0%B8%9B%E0%B8%A3%E0%B9%80%E0%B8%88%E0%B8%84%E0%B8%97%E0%B9%8D%E0%B8%B2%E0%B8%95%E0%B8%B2%E0%B8%A3%E0%B8%B2%E0%B8%87%E0%B8%99%E0%B8%B1%E0%B8%81%E0%B9%80%E0%B8%A3%E0%B8%B5%E0%B8%A2%E0%B8%99,%E0%B8%A3%E0%B8%B2%E0%B8%A2%E0%B8%8A%E0%B8%B7%E0%B9%88%E0%B8%AD%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B2,%E0%B8%84%E0%B8%B0%E0%B9%81%E0%B8%99%E0%B8%99%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B2/api/courses.php"),
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Course.fromJson(data)).toList();
    } else {
      throw Exception("Failed to load courses");
    }
  }

  Future<void> deleteCourse(String courseCode) async {
    final response = await http.delete(
      Uri.parse("http://192.168.1.49/%E0%B9%82%E0%B8%9B%E0%B8%A3%E0%B9%80%E0%B8%88%E0%B8%84%E0%B8%97%E0%B9%8D%E0%B8%B2%E0%B8%95%E0%B8%B2%E0%B8%A3%E0%B8%B2%E0%B8%87%E0%B8%99%E0%B8%B1%E0%B8%81%E0%B9%80%E0%B8%A3%E0%B8%B5%E0%B8%A2%E0%B8%99,%E0%B8%A3%E0%B8%B2%E0%B8%A2%E0%B8%8A%E0%B8%B7%E0%B9%88%E0%B8%AD%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B2,%E0%B8%84%E0%B8%B0%E0%B9%81%E0%B8%99%E0%B8%99%E0%B8%A7%E0%B8%B4%E0%B8%8A%E0%B8%B2/api/courses.php?course_id=$courseCode"),
      headers: {"Content-Type": "application/json"},
    );

    print('DELETE response: ${response.statusCode} ${response.body}');

    if (response.statusCode == 200) {
      _refreshData();
    } else {
      throw Exception("Failed to delete course: ${response.statusCode}");
    }
  }

  Future<void> _refreshData() async {
    setState(() {
      courses = fetchCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) =>  AddCourseScreen()),
              );
              if (result == true) _refreshData();
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        child: FutureBuilder<List<Course>>(
          future: courses,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text("${snapshot.error}"));
            }
            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("No courses"));
            }

            final courseList = snapshot.data!;
            return ListView.separated(
              itemCount: courseList.length,
              separatorBuilder: (_, __) => const Divider(),
              itemBuilder: (context, index) {
                final course = courseList[index];
                return ListTile(
                  title: Text(course.courseName),
                  subtitle: Text(
                      "Code: ${course.courseCode} | Credit: ${course.courseCredit}"),
                  trailing: Wrap(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () async {
                          final result = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditCourseScreen(course: course),
                            ),
                          );
                          if (result == true) _refreshData();
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          await deleteCourse(course.courseId);
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
