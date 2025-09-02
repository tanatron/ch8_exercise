import 'package:flutter/material.dart';

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});
  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  String _savedEmail = '';
  String _savedPassword = '';
  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // โครงสร้างพื้นฐาน
      appBar: AppBar(title: const Text('ฟอร์มล็อกอิน')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          // เพิ่มวิดเจ็ต Form
          key: _formKey, // กำหนด key
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch, // ยืดปุ่มทีหลัง
            children: <Widget>[
              const Text(
                'กรุณาป้อนข้อมูลเข้าระบบ:',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20), // ตัวเว้นวรรค
              // TextFormFields จะมาที่นี่
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อนอีเมล';
                  }
                  if(!value.contains('@') || !value.contains('.')) {
                    return 'รูปแบบอีเมลไม่ถูกต้อง';
                  }
                  return null;
                },
                onSaved: (value) {
                  _savedEmail = value ?? '';
                },
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'อีเมล',
                  hintText: 'email@example.com',
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20), // ตัวเว้นวรรค
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณาป้อนรหัสผ่าน';
                  }
                  if(value.length < 6) {
                    return 'รหัสผ่านต้องมีความยาวอย่างน้อย 6 ตัวอักษร';
                  }
                  return null;
                },
                onSaved: (value) {
                  _savedPassword = value ?? '';
                },
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'รหัสผ่าน',
                  hintText: 'รหัสผ่านของคุณ',
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15), // ตัวเว้นวรรค
              ElevatedButton(
                onPressed: (){
                  if(_formKey.currentState!= null && _formKey.currentState!.validate()) {
                    // ถ้าข้อมูลถูกต้อง
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('กำลังเข้าสู่ระบบ...')),
                    );
                    print(_savedEmail);
                    print(_savedPassword);
                    // ทำการล็อกอินที่นี่
                  }
                },
                child: const Text('เข้าสู่ระบบ'),
              )
              // ปุ่ม Submit จะมาที่นี่
            ],
          ),
        ),
      ),
    );
  }
}
