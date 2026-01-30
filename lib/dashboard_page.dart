// lib/dashboard_page.dart (VERSI DIPERBAIKI)
import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  
  // Data proyek
  final List<Map<String, dynamic>> _projects = [
    {
      'id': '1',
      'name': 'Pengeboran Sumur Desa Sukamaju',
      'location': 'Sukamaju, Jawa Barat',
      'status': 'in_progress',
      'progress': 65,
      'currentDepth': 120.5,
      'budget': 'Rp 250.000.000',
      'duration': '45 hari',
      'client': 'Pemda Sukamaju',
      'image': '💧',
      'rating': 4.5,
      'reviews': 12,
      'category': 'Air',
    },
    {
      'id': '2',
      'name': 'Eksplorasi Minyak Blok A',
      'location': 'Cepu, Jawa Tengah',
      'status': 'pending',
      'progress': 20,
      'currentDepth': 80.0,
      'budget': 'Rp 500.000.000',
      'duration': '90 hari',
      'client': 'Pertamina',
      'image': '🛢️',
      'rating': 4.8,
      'reviews': 8,
      'category': 'Minyak',
    },
    {
      'id': '3',
      'name': 'Geothermal Project Dieng',
      'location': 'Dieng, Jawa Tengah',
      'status': 'completed',
      'progress': 100,
      'currentDepth': 300.0,
      'budget': 'Rp 750.000.000',
      'duration': '120 hari',
      'client': 'PLN',
      'image': '🔥',
      'rating': 4.9,
      'reviews': 25,
      'category': 'Geothermal',
    },
    {
      'id': '4',
      'name': 'Pengeboran Air Tanah Bandung',
      'location': 'Bandung, Jawa Barat',
      'status': 'in_progress',
      'progress': 45,
      'currentDepth': 95.0,
      'budget': 'Rp 180.000.000',
      'duration': '30 hari',
      'client': 'PT Tirta Sanita',
      'image': '💦',
      'rating': 4.3,
      'reviews': 7,
      'category': 'Air',
    },
  ];

  // Menu kategori
  final List<Map<String, dynamic>> _categories = [
    {'icon': Icons.all_inclusive, 'label': 'Semua', 'color': Colors.blue},
    {'icon': Icons.water_drop, 'label': 'Air', 'color': Colors.cyan},
    {'icon': Icons.local_gas_station, 'label': 'Minyak', 'color': Colors.orange},
    {'icon': Icons.bolt, 'label': 'Geothermal', 'color': Colors.red},
    {'icon': Icons.landscape, 'label': 'Mineral', 'color': Colors.green},
  ];

  // Data profil pengguna
  final Map<String, dynamic> _userProfile = {
    'name': 'Admin DrillMaster',
    'email': 'admin@drillmaster.com',
    'phone': '0811-2233-4455',
    'position': 'System Administrator',
    'department': 'IT & Management',
    'joinDate': '01/01/2024',
    'photo': '👨‍💻',
  };

  // Data tim
  final List<Map<String, dynamic>> _teamMembers = [
    {
      'name': 'Ahmad Sulaiman',
      'position': 'Project Manager',
      'experience': '10 tahun',
      'specialization': 'Pengeboran Minyak',
      'phone': '0812-3456-7890',
      'email': 'ahmad@drillmaster.com',
      'photo': '👨‍💼',
    },
    {
      'name': 'Budi Santoso',
      'position': 'Geologist',
      'experience': '8 tahun',
      'specialization': 'Analisis Geologi',
      'phone': '0813-4567-8901',
      'email': 'budi@drillmaster.com',
      'photo': '👨‍🔬',
    },
    {
      'name': 'Citra Dewi',
      'position': 'Drilling Engineer',
      'experience': '6 tahun',
      'specialization': 'Teknik Pengeboran',
      'phone': '0814-5678-9012',
      'email': 'citra@drillmaster.com',
      'photo': '👩‍🔧',
    },
  ];

  // Data laporan
  final List<Map<String, dynamic>> _reports = [
    {
      'title': 'Laporan Bulanan Januari 2026',
      'date': '01/02/2026',
      'type': 'Bulanan',
      'status': 'Selesai',
      'description': 'Laporan kinerja proyek dan produktivitas bulan Januari',
    },
    {
      'title': 'Analisis Keuangan Q4 2025',
      'date': '15/01/2026',
      'type': 'Keuangan',
      'status': 'Selesai',
      'description': 'Analisis keuangan triwulan keempat tahun 2025',
    },
    {
      'title': 'Evaluasi K3 Semester 2 2025',
      'date': '30/12/2025',
      'type': 'K3',
      'status': 'Selesai',
      'description': 'Evaluasi keselamatan dan kesehatan kerja semester kedua',
    },
  ];

  // List halaman untuk bottom navigation
  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    // Inisialisasi halaman
    _pages.addAll([
      _buildHomePage(),
      _buildTeamPage(),
      _buildReportsPage(),
      _buildProfilePage(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: GestureDetector(
            onTap: () {
              _showProfileDialog(context);
            },
            child: const CircleAvatar(
              backgroundColor: Color(0xFF1a237e),
              child: Icon(
                Icons.directions_car,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DrillMaster Pro',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Colors.grey),
            onPressed: () {
              _showNotifications(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.search, color: Colors.grey),
            onPressed: () {
              _showSearchDialog(context);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(
              icon: const Icon(Icons.menu, color: Colors.grey),
              onPressed: () {
                _showBottomMenu(context);
              },
            ),
          ),
        ],
      ),
      
      // BODY: Tampilkan halaman sesuai index
      body: _pages[_selectedIndex],
      
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              blurRadius: 10,
              spreadRadius: 1,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: const Color(0xFF1a237e),
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.people_outline),
              activeIcon: Icon(Icons.people),
              label: 'Team',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined),
              activeIcon: Icon(Icons.bar_chart),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
      
      floatingActionButton: _selectedIndex == 0 
          ? FloatingActionButton(
              onPressed: () {
                _showAddProjectDialog(context);
              },
              backgroundColor: const Color(0xFF1a237e),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
    );
  }

  // ========== HALAMAN HOME ==========
  Widget _buildHomePage() {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: const TabBar(
              labelColor: Color(0xFF1a237e),
              unselectedLabelColor: Colors.grey,
              indicatorColor: Color(0xFF1a237e),
              tabs: [
                Tab(text: 'Proyek'),
                Tab(text: 'Analisis'),
              ],
            ),
          ),
          
          Expanded(
            child: TabBarView(
              children: [
                // Tab 1: Projects
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildWelcomeCard(),
                      const SizedBox(height: 20),
                      _buildStatsOverview(),
                      const SizedBox(height: 20),
                      _buildCategories(),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Proyek Aktif',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              _viewAllProjects(context);
                            },
                            child: const Row(
                              children: [
                                Text(
                                  'Lihat Semua',
                                  style: TextStyle(color: Color(0xFF1a237e)),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.arrow_forward, size: 16, color: Color(0xFF1a237e)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: _projects.length,
                        itemBuilder: (context, index) {
                          return _buildProjectCard(_projects[index]);
                        },
                      ),
                      const SizedBox(height: 20),
                      _buildFeaturedServices(),
                    ],
                  ),
                ),
                
                // Tab 2: Analytics
                SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Analisis & Laporan',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildAnalyticsCards(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ========== HALAMAN TEAM ==========
  Widget _buildTeamPage() {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF1a237e),
            child: const Row(
              children: [
                Icon(Icons.people, color: Colors.white, size: 24),
                SizedBox(width: 12),
                Text(
                  'Anggota Tim',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _teamMembers.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF1a237e).withOpacity(0.1),
                      child: Text(_teamMembers[index]['photo']),
                    ),
                    title: Text(
                      _teamMembers[index]['name'],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(_teamMembers[index]['position']),
                        const SizedBox(height: 4),
                        Text(
                          '${_teamMembers[index]['experience']} • ${_teamMembers[index]['specialization']}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      _showMemberDetails(_teamMembers[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ========== HALAMAN REPORTS ==========
  Widget _buildReportsPage() {
    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF1a237e),
            child: const Row(
              children: [
                Icon(Icons.bar_chart, color: Colors.white, size: 24),
                SizedBox(width: 12),
                Text(
                  'Laporan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reports.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF1a237e).withOpacity(0.1),
                      child: const Icon(Icons.description, color: Color(0xFF1a237e)),
                    ),
                    title: Text(
                      _reports[index]['title'],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(_reports[index]['description']),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Chip(
                              label: Text(
                                _reports[index]['type'],
                                style: const TextStyle(fontSize: 10),
                              ),
                              backgroundColor: Colors.blue.withOpacity(0.1),
                            ),
                            const SizedBox(width: 8),
                            Chip(
                              label: Text(
                                _reports[index]['status'],
                                style: const TextStyle(fontSize: 10),
                              ),
                              backgroundColor: Colors.green.withOpacity(0.1),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tanggal: ${_reports[index]['date']}',
                          style: const TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      _showReportDetails(_reports[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ========== HALAMAN PROFILE ==========
  Widget _buildProfilePage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: const Color(0xFF1a237e).withOpacity(0.1),
            child: const Text(
              '👨‍💻',
              style: TextStyle(fontSize: 60),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            _userProfile['name'],
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _userProfile['position'],
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
            ),
          ),
          Text(
            _userProfile['department'],
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
          
          const SizedBox(height: 30),
          
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildProfileItem(Icons.email, 'Email', _userProfile['email']),
                  const Divider(),
                  _buildProfileItem(Icons.phone, 'Telepon', _userProfile['phone']),
                  const Divider(),
                  _buildProfileItem(Icons.date_range, 'Bergabung', _userProfile['joinDate']),
                  const Divider(),
                  _buildProfileItem(Icons.badge, 'Posisi', _userProfile['position']),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Statistik Saya',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('${_projects.length}', 'Proyek'),
                      _buildStatItem('${_teamMembers.length}', 'Tim'),
                      _buildStatItem('${_reports.length}', 'Laporan'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                _editProfile();
              },
              icon: const Icon(Icons.edit),
              label: const Text('Edit Profil'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1a237e),
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1a237e)),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // ========== WIDGET LAINNYA (tetap sama) ==========
  Widget _buildWelcomeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1a237e),
            Color(0xFF283593),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1a237e).withOpacity(0.3),
            blurRadius: 15,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selamat Datang,',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _userProfile['name'],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_projects.length} proyek aktif dikelola',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    _viewAllProjects(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1a237e),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  child: const Text('Lihat Semua Proyek'),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.rocket_launch_outlined,
              size: 50,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsOverview() {
    int completed = _projects.where((p) => p['status'] == 'completed').length;
    int inProgress = _projects.where((p) => p['status'] == 'in_progress').length;
    int pending = _projects.where((p) => p['status'] == 'pending').length;
    
    return GridView.count(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        _buildStatCard('Total Proyek', '${_projects.length}', Icons.layers, Colors.blue, () {
          _viewAllProjects(context);
        }),
        _buildStatCard('Selesai', '$completed', Icons.check_circle, Colors.green, () {
          _filterProjectsByStatus('completed');
        }),
        _buildStatCard('Berjalan', '$inProgress', Icons.trending_up, Colors.orange, () {
          _filterProjectsByStatus('in_progress');
        }),
        _buildStatCard('Menunggu', '$pending', Icons.schedule, Colors.red, () {
          _filterProjectsByStatus('pending');
        }),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 24, color: color),
              ),
              const SizedBox(height: 12),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Kategori',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              return GestureDetector(
                onTap: () {
                  _filterProjectsByCategory(category['label'] as String);
                },
                child: Container(
                  width: 100,
                  margin: EdgeInsets.only(
                    right: index == _categories.length - 1 ? 0 : 12,
                  ),
                  child: Card(
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            category['icon'] as IconData,
                            size: 30,
                            color: category['color'] as Color,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            category['label'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildProjectCard(Map<String, dynamic> project) {
    Color statusColor = _getStatusColor(project['status'] as String);
    String statusText = _getStatusText(project['status'] as String);
    
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          _showProjectDetails(project);
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.bookmark_border,
                      size: 20,
                      color: Colors.grey,
                    ),
                    onPressed: () {
                      _bookmarkProject(project['id'] as String);
                    },
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              Center(
                child: Text(
                  project['image'] as String,
                  style: const TextStyle(fontSize: 40),
                ),
              ),
              
              const SizedBox(height: 12),
              
              Text(
                project['name'] as String,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 4),
              
              Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    size: 12,
                    color: Colors.grey,
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      project['location'] as String,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              LinearProgressIndicator(
                value: (project['progress'] as int) / 100,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                borderRadius: BorderRadius.circular(10),
              ),
              
              const SizedBox(height: 8),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${project['progress']}%',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                  Text(
                    '${project['currentDepth']}m',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  project['budget'] as String,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedServices() {
    final List<Map<String, dynamic>> services = [
      {
        'title': 'Konsultasi Proyek',
        'description': 'Analisis kelayakan proyek pengeboran',
        'icon': Icons.engineering,
        'color': Colors.blue,
        'onTap': () {
          _showServiceDetails('Konsultasi Proyek');
        },
      },
      {
        'title': 'Equipment Rental',
        'description': 'Sewa alat pengeboran terbaru',
        'icon': Icons.build,
        'color': Colors.orange,
        'onTap': () {
          _showServiceDetails('Equipment Rental');
        },
      },
      {
        'title': 'Tim Ahli',
        'description': 'Tim profesional berpengalaman',
        'icon': Icons.people,
        'color': Colors.green,
        'onTap': () {
          setState(() {
            _selectedIndex = 1; // Navigasi ke halaman Team
          });
        },
      },
      {
        'title': 'Laporan Analisis',
        'description': 'Analisis data dan laporan lengkap',
        'icon': Icons.analytics,
        'color': Colors.purple,
        'onTap': () {
          setState(() {
            _selectedIndex = 2; // Navigasi ke halaman Reports
          });
        },
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Layanan Kami',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.8,
          ),
          itemCount: services.length,
          itemBuilder: (context, index) {
            final service = services[index];
            return GestureDetector(
              onTap: service['onTap'] as VoidCallback,
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: (service['color'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(service['icon'] as IconData, size: 24, color: service['color'] as Color),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        service['title'] as String,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        service['description'] as String,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildAnalyticsCards() {
    return Column(
      children: [
        Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Statistik Performa',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildAnalyticsItem('Produktivitas', '85%', Icons.trending_up, Colors.green),
                    _buildAnalyticsItem('Efisiensi', '78%', Icons.speed, Colors.blue),
                    _buildAnalyticsItem('Kepuasan Klien', '92%', Icons.star, Colors.orange),
                  ],
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 16),
        
        Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Revenue Overview',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    _viewRevenueDetails();
                  },
                  child: const Text('Lihat Detail Revenue'),
                ),
                const SizedBox(height: 20),
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.bar_chart, size: 50, color: Colors.grey),
                        SizedBox(height: 10),
                        Text(
                          'Chart akan ditampilkan di sini',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnalyticsItem(String label, String value, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {
        _showAnalyticsDetails(label, value);
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // ========== FUNGSI BOTTOM MENU (DIPERBAIKI) ==========
  void _showBottomMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Tambahkan ini
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6, // Tinggi awal 60% dari layar
          minChildSize: 0.4,     // Tinggi minimum 40%
          maxChildSize: 0.8,     // Tinggi maksimum 80%
          expand: false,
          builder: (context, scrollController) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView( // Tambahkan SingleChildScrollView
                controller: scrollController,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _buildMenuTile(Icons.dashboard, 'Dashboard', () {
                      Navigator.pop(context);
                      setState(() {
                        _selectedIndex = 0;
                      });
                    }),
                    _buildMenuTile(Icons.assignment, 'Semua Proyek', () {
                      Navigator.pop(context);
                      _viewAllProjects(context);
                    }),
                    _buildMenuTile(Icons.people, 'Anggota Tim', () {
                      Navigator.pop(context);
                      setState(() {
                        _selectedIndex = 1;
                      });
                    }),
                    _buildMenuTile(Icons.bar_chart, 'Laporan', () {
                      Navigator.pop(context);
                      setState(() {
                        _selectedIndex = 2;
                      });
                    }),
                    _buildMenuTile(Icons.person, 'Profil Saya', () {
                      Navigator.pop(context);
                      setState(() {
                        _selectedIndex = 3;
                      });
                    }),
                    _buildMenuTile(Icons.info, 'Tentang Kami', () {
                      Navigator.pop(context);
                      Navigator.pushNamed(context, '/about');
                    }),
                    _buildMenuTile(Icons.settings, 'Pengaturan', () {
                      Navigator.pop(context);
                      _showSettings(context);
                    }),
                    const SizedBox(height: 10),
                    const Divider(color: Colors.grey),
                    const SizedBox(height: 10),
                    _buildMenuTile(Icons.exit_to_app, 'Keluar', () {
                      Navigator.pop(context);
                      _showLogoutDialog(context);
                    }),
                    const SizedBox(height: 20), // Tambah padding bawah
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMenuTile(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF1a237e)),
      title: Text(label),
      onTap: onTap,
    );
  }

  // ========== FUNGSI LAINNYA (tetap sama) ==========
  void _viewAllProjects(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Semua Proyek'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: _projects.length,
            itemBuilder: (context, index) {
              final project = _projects[index];
              return ListTile(
                leading: Text(project['image'] as String),
                title: Text(project['name'] as String),
                subtitle: Text(project['location'] as String),
                trailing: Chip(
                  label: Text(_getStatusText(project['status'] as String)),
                  backgroundColor: _getStatusColor(project['status'] as String).withOpacity(0.1),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _showProjectDetails(project);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showProjectDetails(Map<String, dynamic> project) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(project['name'] as String),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Text(
                  project['image'] as String,
                  style: const TextStyle(fontSize: 60),
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailItem('Lokasi', project['location'] as String),
              _buildDetailItem('Status', _getStatusText(project['status'] as String)),
              _buildDetailItem('Kategori', project['category'] as String),
              _buildDetailItem('Progress', '${project['progress']}%'),
              _buildDetailItem('Kedalaman Saat Ini', '${project['currentDepth']}m'),
              _buildDetailItem('Anggaran', project['budget'] as String),
              _buildDetailItem('Durasi', project['duration'] as String),
              _buildDetailItem('Klien', project['client'] as String),
              _buildDetailItem('Rating', '${project['rating']} ⭐ (${project['reviews']} ulasan)'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _editProject(project);
            },
            child: const Text('Edit'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _filterProjectsByStatus(String status) {
    final filtered = _projects.where((p) => p['status'] == status).toList();
    final statusText = _getStatusText(status);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Proyek $statusText (${filtered.length})'),
        content: filtered.isEmpty
            ? const Text('Tidak ada proyek dengan status ini')
            : SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final project = filtered[index];
                    return ListTile(
                      leading: Text(project['image'] as String),
                      title: Text(project['name'] as String),
                      subtitle: Text(project['location'] as String),
                      onTap: () {
                        Navigator.pop(context);
                        _showProjectDetails(project);
                      },
                    );
                  },
                ),
              ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _filterProjectsByCategory(String category) {
    final filtered = _projects.where((p) => 
      category == 'Semua' || p['category'] == category
    ).toList();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Proyek Kategori $category (${filtered.length})'),
        content: filtered.isEmpty
            ? const Text('Tidak ada proyek dalam kategori ini')
            : SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final project = filtered[index];
                    return ListTile(
                      leading: Text(project['image'] as String),
                      title: Text(project['name'] as String),
                      subtitle: Text(project['location'] as String),
                      onTap: () {
                        Navigator.pop(context);
                        _showProjectDetails(project);
                      },
                    );
                  },
                ),
              ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _editProject(Map<String, dynamic> project) {
    final TextEditingController nameController = TextEditingController(text: project['name'] as String);
    final TextEditingController locationController = TextEditingController(text: project['location'] as String);
    final TextEditingController budgetController = TextEditingController(text: project['budget'] as String);
    final TextEditingController progressController = TextEditingController(text: project['progress'].toString());

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Proyek'),
        content: SizedBox(
          width: MediaQuery.of(context).size.width * 0.8,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Nama Proyek',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: locationController,
                decoration: InputDecoration(
                  labelText: 'Lokasi',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: budgetController,
                decoration: InputDecoration(
                  labelText: 'Anggaran',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: progressController,
                decoration: InputDecoration(
                  labelText: 'Progress (%)',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                final index = _projects.indexWhere((p) => p['id'] == project['id']);
                if (index != -1) {
                  _projects[index]['name'] = nameController.text;
                  _projects[index]['location'] = locationController.text;
                  _projects[index]['budget'] = budgetController.text;
                  _projects[index]['progress'] = int.tryParse(progressController.text) ?? project['progress'];
                  
                  if (_projects[index]['progress'] >= 100) {
                    _projects[index]['status'] = 'completed';
                  } else if (_projects[index]['progress'] > 0) {
                    _projects[index]['status'] = 'in_progress';
                  }
                }
              });

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Proyek "${nameController.text}" berhasil diperbarui'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showMemberDetails(Map<String, dynamic> member) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(member['name']),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFF1a237e).withOpacity(0.1),
                  child: Text(
                    member['photo'],
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailItem('Posisi', member['position']),
              _buildDetailItem('Pengalaman', member['experience']),
              _buildDetailItem('Spesialisasi', member['specialization']),
              _buildDetailItem('Telepon', member['phone']),
              _buildDetailItem('Email', member['email']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showReportDetails(Map<String, dynamic> report) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(report['title']),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailItem('Tanggal', report['date']),
              _buildDetailItem('Jenis', report['type']),
              _buildDetailItem('Status', report['status']),
              _buildDetailItem('Deskripsi', report['description']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showServiceDetails(String service) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Layanan: $service'),
        content: Text('Detail lengkap tentang layanan $service akan ditampilkan di sini.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Memesan layanan $service'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Pesan Layanan'),
          ),
        ],
      ),
    );
  }

  void _bookmarkProject(String projectId) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Proyek ditambahkan ke bookmark'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _viewRevenueDetails() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Detail Revenue'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Total Revenue: Rp 1.680.000.000'),
              SizedBox(height: 10),
              Text('Revenue Bulan Ini: Rp 320.000.000'),
              SizedBox(height: 10),
              Text('Proyeksi Revenue Tahunan: Rp 4.500.000.000'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showAnalyticsDetails(String label, String value) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Detail $label'),
        content: Text('Nilai $label saat ini: $value\n\nDetail analisis akan ditampilkan di sini.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showNotifications(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Notifikasi'),
        content: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.check_circle, color: Colors.green),
                title: Text('Proyek Sukamaju mencapai 65%'),
                subtitle: Text('10 menit yang lalu'),
              ),
              ListTile(
                leading: Icon(Icons.warning, color: Colors.orange),
                title: Text('Pengecekan alat diperlukan'),
                subtitle: Text('1 jam yang lalu'),
              ),
              ListTile(
                leading: Icon(Icons.person_add, color: Colors.blue),
                title: Text('Anggota tim baru ditambahkan'),
                subtitle: Text('2 jam yang lalu'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tandai Semua Dibaca'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showSearchDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cari Proyek'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Masukkan nama proyek atau lokasi...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Fitur pencarian sedang dikembangkan'),
                  backgroundColor: Colors.blue,
                ),
              );
            },
            child: const Text('Cari'),
          ),
        ],
      ),
    );
  }

  void _showProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Profil Saya'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFF1a237e).withOpacity(0.1),
                  child: const Text(
                    '👨‍💻',
                    style: TextStyle(fontSize: 40),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailItem('Nama', _userProfile['name']),
              _buildDetailItem('Email', _userProfile['email']),
              _buildDetailItem('Telepon', _userProfile['phone']),
              _buildDetailItem('Posisi', _userProfile['position']),
              _buildDetailItem('Departemen', _userProfile['department']),
              _buildDetailItem('Bergabung', _userProfile['joinDate']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _editProfile();
            },
            child: const Text('Edit Profil'),
          ),
        ],
      ),
    );
  }

  void _editProfile() {
    final TextEditingController nameController = TextEditingController(text: _userProfile['name']);
    final TextEditingController emailController = TextEditingController(text: _userProfile['email']);
    final TextEditingController phoneController = TextEditingController(text: _userProfile['phone']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profil'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Nama',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(
                  labelText: 'Telepon',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profil berhasil diperbarui'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showAddProjectDialog(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController locationController = TextEditingController();
    final TextEditingController budgetController = TextEditingController();
    String? selectedCategory = 'Air';

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Proyek Baru'),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'Nama Proyek',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: locationController,
                  decoration: InputDecoration(
                    labelText: 'Lokasi',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: budgetController,
                  decoration: InputDecoration(
                    labelText: 'Anggaran',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: selectedCategory,
                  decoration: InputDecoration(
                    labelText: 'Kategori',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  items: _categories.map<DropdownMenuItem<String>>((category) {
                    return DropdownMenuItem<String>(
                      value: category['label'] as String,
                      child: Text(category['label'] as String),
                    );
                  }).toList(),
                  onChanged: (value) {
                    selectedCategory = value;
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isEmpty || locationController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Harap isi semua field yang diperlukan'),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                final newProject = {
                  'id': '${_projects.length + 1}',
                  'name': nameController.text,
                  'location': locationController.text,
                  'status': 'pending',
                  'progress': 0,
                  'currentDepth': 0.0,
                  'budget': budgetController.text.isNotEmpty ? budgetController.text : 'Rp 0',
                  'duration': '0 hari',
                  'client': 'Klien Baru',
                  'image': _getCategoryEmoji(selectedCategory!),
                  'rating': 0.0,
                  'reviews': 0,
                  'category': selectedCategory,
                };

                setState(() {
                  _projects.insert(0, newProject);
                });

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Proyek "${nameController.text}" berhasil ditambahkan'),
                    backgroundColor: Colors.green,
                    action: SnackBarAction(
                      label: 'Lihat',
                      onPressed: () {
                        _showProjectDetails(newProject);
                      },
                    ),
                  ),
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  String _getCategoryEmoji(String category) {
    switch (category) {
      case 'Air':
        return '💧';
      case 'Minyak':
        return '🛢️';
      case 'Geothermal':
        return '🔥';
      case 'Mineral':
        return '⛏️';
      default:
        return '🛠️';
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'in_progress':
        return Colors.blue;
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'in_progress':
        return 'Berjalan';
      case 'completed':
        return 'Selesai';
      case 'pending':
        return 'Menunggu';
      default:
        return 'Tidak Diketahui';
    }
  }

  void _showSettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pengaturan'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: const Text('Notifikasi'),
                subtitle: const Text('Aktifkan notifikasi'),
                value: true,
                onChanged: (value) {},
              ),
              SwitchListTile(
                title: const Text('Mode Gelap'),
                subtitle: const Text('Aktifkan mode gelap'),
                value: false,
                onChanged: (value) {},
              ),
              const ListTile(
                title: Text('Bahasa'),
                subtitle: Text('Indonesia'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
              const ListTile(
                title: Text('Tema'),
                subtitle: Text('Biru'),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi Keluar'),
        content: const Text('Apakah Anda yakin ingin keluar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}