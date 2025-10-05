import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login/Register in One Page',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: AuthPage(),
    );
  }
}

class AuthPage extends StatelessWidget {
  final _loginFormKey = GlobalKey<FormState>();
  final _registerFormKey = GlobalKey<FormState>();

  final TextEditingController loginUsernameController = TextEditingController();
  final TextEditingController loginPasswordController = TextEditingController();
  final TextEditingController regUsernameController = TextEditingController();
  final TextEditingController regEmailController = TextEditingController();
  final TextEditingController regPasswordController = TextEditingController();
  final TextEditingController regConfirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('เข้าสู่ระบบ / สมัครสมาชิก'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'เข้าสู่ระบบ'),
              Tab(text: 'สมัครสมาชิก'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Login Form
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _loginFormKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: loginUsernameController,
                      decoration: InputDecoration(labelText: 'ชื่อผู้ใช้หรืออีเมล'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'กรุณากรอกชื่อผู้ใช้หรืออีเมล';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: loginPasswordController,
                      decoration: InputDecoration(labelText: 'รหัสผ่าน'),
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'กรุณากรอกรหัสผ่าน';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (_loginFormKey.currentState!.validate()) {
                          // TODO: ทำการเข้าสู่ระบบ
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('กำลังเข้าสู่ระบบ...')),
                          );
                        }
                      },
                      child: Text('เข้าสู่ระบบ'),
                    ),
                  ],
                ),
              ),
            ),

            // Register Form
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _registerFormKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      TextFormField(
                        controller: regUsernameController,
                        decoration: InputDecoration(labelText: 'ชื่อผู้ใช้'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'กรุณากรอกชื่อผู้ใช้';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: regEmailController,
                        decoration: InputDecoration(labelText: 'อีเมล'),
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'กรุณากรอกอีเมล';
                          }
                          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                            return 'รูปแบบอีเมลไม่ถูกต้อง';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: regPasswordController,
                        decoration: InputDecoration(labelText: 'รหัสผ่าน'),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'กรุณากรอกรหัสผ่าน';
                          }
                          if (value.length < 6) {
                            return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: regConfirmPasswordController,
                        decoration: InputDecoration(labelText: 'ยืนยันรหัสผ่าน'),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'กรุณายืนยันรหัสผ่าน';
                          }
                          if (value != regPasswordController.text) {
                            return 'รหัสผ่านไม่ตรงกัน';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          if (_registerFormKey.currentState!.validate()) {
                            // TODO: ทำการสมัครสมาชิก
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('กำลังสมัครสมาชิก...')),
                            );
                          }
                        },
                        child: Text('สมัครสมาชิก'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
