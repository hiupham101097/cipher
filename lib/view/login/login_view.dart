import 'package:flutter/material.dart';
import 'package:vneidblockspam/view/home/home_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final TextEditingController idCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  bool obscure = true;

  void handleLogin() {
    if (idCtrl.text == 'admin' && passCtrl.text == '123456') {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đăng nhập thành công')));

      Future.delayed(const Duration(milliseconds: 300), () {
        Navigator.pushReplacement(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (_) => const HomeView()),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sai tài khoản hoặc mật khẩu')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 14,
              backgroundColor: Colors.red,
              child: const Icon(Icons.star, color: Colors.yellow, size: 16),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Title
            const Text(
              'Vui lòng nhập thông tin đăng nhập\nđể tiếp tục',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 24),

            /// ID label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Số định danh cá nhân',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Row(
                  children: [
                    Text('Hướng dẫn', style: TextStyle(color: Colors.black54)),
                    SizedBox(width: 4),
                    Icon(Icons.help_outline, color: Colors.red, size: 18),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 8),

            /// ID input
            TextField(
              controller: idCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Nhập số định danh cá nhân',
                prefixIcon: const Icon(Icons.badge_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Password label
            const Text(
              'Mật khẩu',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 8),

            /// Password input
            TextField(
              controller: passCtrl,
              obscureText: obscure,
              decoration: InputDecoration(
                hintText: 'Nhập mật khẩu',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: Icon(obscure ? Icons.visibility_off : Icons.visibility),
                  onPressed: () => setState(() => obscure = !obscure),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// Login button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: handleLogin,
                child: const Text(
                  'Đăng nhập',
                  style: TextStyle(fontSize: 16.0, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Text actions
            InkWell(
              child: const Text(
                'Quên mật khẩu',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => {},
            ),

            const SizedBox(height: 8),

            RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: 'Bạn chưa có tài khoản? '),
                  TextSpan(
                    text: 'Đăng ký',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            RichText(
              text: const TextSpan(
                style: TextStyle(color: Colors.black),
                children: [
                  TextSpan(text: 'Tài khoản đã được định danh điện tử? '),
                  TextSpan(
                    text: 'Kích hoạt',
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// Footer
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _Footer(icon: Icons.menu_book, label: 'Hướng dẫn\nsử dụng'),
                _Footer(icon: Icons.help_outline, label: 'Câu hỏi\nthường gặp'),
                _Footer(icon: Icons.phone, label: 'Hotline\nhỗ trợ'),
              ],
            ),

            const SizedBox(height: 24),

            Center(
              child: Column(
                children: const [
                  Text(
                    'Chính sách quyền riêng tư',
                    style: TextStyle(decoration: TextDecoration.underline),
                  ),
                  SizedBox(height: 4),
                  Text('Phiên bản 2.2.4', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Footer({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 28),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
