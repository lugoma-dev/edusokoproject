import 'package:flutter/material.dart';
import '../utils.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  List<Project> _projects = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  void _loadProjects() async {
    // Simulate loading data from API
    await Future.delayed(const Duration(seconds: 1));
    
    setState(() {
      _projects = DummyData.getProjects();
      _isLoading = false;
    });
  }

  void _showProjectDetails(Project project) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              project.title,
              style: AppTextStyles.heading,
            ),
            const SizedBox(height: 10),
            Text(
              'Company: ${project.company}',
              style: AppTextStyles.subheading,
            ),
            const SizedBox(height: 10),
            Text(
              project.description,
              style: AppTextStyles.body,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildInfoChip(
                  '\$${project.payment}',
                  Icons.attach_money,
                ),
                const SizedBox(width: 10),
                _buildInfoChip(
                  project.duration,
                  Icons.schedule,
                ),
                const SizedBox(width: 10),
                _buildInfoChip(
                  project.category,
                  Icons.category,
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Applied for ${project.title}'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.royalBlue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Apply Now'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String text, IconData icon) {
    return Chip(
      backgroundColor: AppColors.lightGray,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14),
          const SizedBox(width: 4),
          Text(text),
        ],
      ),
    );
  }

  Widget _buildProjectCard(Project project) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    project.title,
                    style: AppTextStyles.subheading,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Chip(
                  backgroundColor: AppColors.gold.withOpacity(0.2),
                  label: Text(
                    '\$${project.payment}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkGray,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              project.company,
              style: AppTextStyles.body.copyWith(
                color: AppColors.darkGray.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              project.description,
              style: AppTextStyles.body,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(
                  Icons.schedule,
                  size: 16,
                  color: AppColors.darkGray.withOpacity(0.6),
                ),
                const SizedBox(width: 4),
                Text(
                  project.duration,
                  style: AppTextStyles.body.copyWith(fontSize: 14),
                ),
                const SizedBox(width: 16),
                Icon(
                  Icons.category,
                  size: 16,
                  color: AppColors.darkGray.withOpacity(0.6),
                ),
                const SizedBox(width: 4),
                Text(
                  project.category,
                  style: AppTextStyles.body.copyWith(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => _showProjectDetails(project),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.royalBlue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EduSoko - Student Dashboard'),
        backgroundColor: AppColors.royalBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No new notifications')),
              );
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.royalBlue),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Welcome section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.royalBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back!',
                          style: AppTextStyles.heading.copyWith(
                            color: AppColors.royalBlue,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Find micro-tasks that match your skills and earn money',
                          style: AppTextStyles.body,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Available projects section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Available Projects',
                        style: AppTextStyles.heading,
                      ),
                      Chip(
                        label: Text('${_projects.length} projects'),
                        backgroundColor: AppColors.gold.withOpacity(0.2),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Projects list
                  Expanded(
                    child: _projects.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.work_outline,
                                  size: 64,
                                  color: AppColors.darkGray.withOpacity(0.3),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'No projects available',
                                  style: AppTextStyles.subheading,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Check back later for new opportunities',
                                  style: AppTextStyles.body,
                                ),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: _projects.length,
                            itemBuilder: (context, index) {
                              return _buildProjectCard(_projects[index]);
                            },
                          ),
                  ),
                ],
              ),
            ),
      
bottomNavigationBar: BottomNavigationBar(
  currentIndex: 0,
  selectedItemColor: AppColors.royalBlue,
  unselectedItemColor: AppColors.darkGray.withOpacity(0.6),
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.dashboard),
      label: 'Dashboard',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.work),
      label: 'My Tasks',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: 'Profile',
    ),
  ],
  onTap: (index) {
    if (index == 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('My Tasks screen would go here!')),
      );
    } else if (index == 2) {
      // Navigate to profile screen
      Navigator.pushNamed(context, '/profile');
    }
  },
),
    );
  }
}