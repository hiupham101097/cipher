import 'package:flutter/material.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() =>
      _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  bool protectionEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          /// HEADER
          Container(
            padding: const EdgeInsets.fromLTRB(16, 48, 16, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFB30000), Color(0xFF7A0000)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.shield, color: Colors.white, size: 28),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Trung tâm bảo vệ & chống lừa đảo',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                CircleAvatar(
                  radius: 10,
                  backgroundColor:
                      protectionEnabled ? Colors.green : Colors.grey,
                )
              ],
            ),
          ),

          /// CONTENT
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                /// TOGGLE CARD
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: _cardDecoration(),
                  child: Row(
                    children: [
                      const Icon(Icons.security, color: Colors.red),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Bật bảo vệ chống lừa đảo',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600),
                        ),
                      ),
                      Switch(
                        value: protectionEnabled,
                        activeColor: Colors.red,
                        onChanged: (v) {
                          setState(() => protectionEnabled = v);
                        },
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                /// GROUP: SCAM
                _groupTitle('Chống lừa đảo'),
                _settingItem(
                  icon: Icons.phone_forwarded,
                  title: 'Đầu số nghi vấn lừa đảo',
                  subtitle: 'Danh sách số điện thoại bị cảnh báo',
                ),
                _settingItem(
                  icon: Icons.link,
                  title: 'Liên kết nghi vấn' ,
                  subtitle: 'Website & link độc hại',
                ),
                _settingItem(
                  icon: Icons.attach_file,
                  title: 'File chứa virus',
                  subtitle: 'APK, PDF, ZIP độc hại',
                ),

                const SizedBox(height: 20),

                /// GROUP: LOG
                _groupTitle('Nhật ký & cảnh báo'),
                _settingItem(
                  icon: Icons.history,
                  title: 'Lịch sử chặn',
                  subtitle: 'Cuộc gọi, link, file đã chặn',
                ),
                _settingItem(
                  icon: Icons.warning_amber,
                  title: 'Cảnh báo gần đây',
                  subtitle: 'Hoạt động đáng ngờ',
                ),

                const SizedBox(height: 20),

                /// GROUP: ADVANCED
                _groupTitle('Cài đặt nâng cao'),
                _settingItem(
                  icon: Icons.tune,
                  title: 'Mức độ bảo vệ',
                  subtitle: 'Thấp / Trung bình / Cao',
                ),
                _settingItem(
                  icon: Icons.rule,
                  title: 'Ngoại lệ tin cậy',
                  subtitle: 'Số điện thoại & link an toàn',
                ),
                _settingItem(
                  icon: Icons.system_update,
                  title: 'Cập nhật dữ liệu bảo mật',
                  subtitle: 'CSDL số & link mới nhất',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _groupTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _settingItem({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: _cardDecoration(),
      child: ListTile(
        leading: Icon(icon, color: Colors.red),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {},
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    );
  }
}
