import 'package:flutter/material.dart';

// App Colors - Using Royal Blue and Gold as requested
class AppColors {
  static const Color royalBlue = Color(0xFF4169E1);
  static const Color gold = Color(0xFFFFD700);
  static const Color lightGray = Color(0xFFF5F5F5);
  static const Color darkGray = Color(0xFF333333);
}

// App Text Styles for consistency
class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.darkGray,
  );
  
  static const TextStyle subheading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.darkGray,
  );
  
  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.darkGray,
  );
}

// Project data model (simple class inside utils since we can't have separate model files)
class Project {
  final String id;
  final String title;
  final String description;
  final String company;
  final double payment;
  final String duration;
  final String category;

  Project({
    required this.id,
    required this.title,
    required this.description,
    required this.company,
    required this.payment,
    required this.duration,
    required this.category,
  });
}

// Dummy data for projects
class DummyData {
  static List<Project> getProjects() {
    return [
      Project(
        id: '1',
        title: 'Social Media Content Creation',
        description: 'Create engaging social media posts for our education platform',
        company: 'Tech Edu Inc.',
        payment: 25.0,
        duration: '3 days',
        category: 'Content Creation',
      ),
      Project(
        id: '2',
        title: 'Market Research Survey',
        description: 'Conduct research on student preferences for online learning tools',
        company: 'LearnFast Solutions',
        payment: 15.0,
        duration: '2 days',
        category: 'Research',
      ),
      Project(
        id: '3',
        title: 'Data Entry Task',
        description: 'Help organize and input educational data into our system',
        company: 'DataPro Services',
        payment: 20.0,
        duration: '1 day',
        category: 'Data Entry',
      ),
      Project(
        id: '4',
        title: 'App Testing',
        description: 'Test our new mobile app features and provide feedback',
        company: 'AppInnovate',
        payment: 30.0,
        duration: '4 days',
        category: 'Testing',
      ),
      Project(
        id: '5',
        title: 'Video Editing Assistant',
        description: 'Help edit educational videos for our online courses',
        company: 'VideoLearn',
        payment: 35.0,
        duration: '5 days',
        category: 'Video Editing',
      ),
    ];
  }
}