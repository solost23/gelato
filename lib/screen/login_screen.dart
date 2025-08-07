import 'package:gelato/service/login_api.dart';
import 'package:flutter/material.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override  
  State<LoginScreen> createState() => _LoginScreenState(); 
}

class _LoginScreenState extends State<LoginScreen> {
  @override  
  Widget build(BuildContext ctx) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0), 
          child: Form(
            key: _formKey, 
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // 标题
                const Text(
                  '管理员登陆', 
                  style: TextStyle(
                    color: Colors.white, 
                    fontSize: 32,
                    fontWeight: FontWeight.bold, 
                  ), 
                  textAlign: TextAlign.center,
                ), 
                const SizedBox(height: 40), 

                // 账号
                TextFormField(
                  controller: _accountController,
                  style: const TextStyle(color: Colors.white), 
                  decoration: InputDecoration(
                    labelText: '请输入账号：', 
                    labelStyle: const TextStyle(color: Colors.grey), 
                    prefixIcon: const Icon(Icons.person, color: Colors.grey),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10), 
                    ), 
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey), 
                      borderRadius: BorderRadius.circular(10),  
                    ), 
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blue), 
                      borderRadius: BorderRadius.circular(10), 
                    ), 
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "请输入账号"; 
                    }
                    return null; 
                  }, 
                ), 
                const SizedBox(height: 20), 

                // 密码
                TextFormField(
                  controller: _passwordController,
                  style: const TextStyle(color: Colors.white), 
                  obscureText: _obscurePassword, 
                  decoration: InputDecoration(
                    labelText: '请输入密码：', 
                    labelStyle: const TextStyle(color: Colors.grey), 
                    prefixIcon: const Icon(Icons.lock, color: Colors.grey), 
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword ? Icons.visibility : Icons.visibility_off, 
                        color: Colors.grey, 
                      ), 
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword); 
                      }
                    ), 
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10), 
                    ), 
                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.grey), 
                      borderRadius: BorderRadius.circular(10), 
                    ), 
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.blue), 
                      borderRadius: BorderRadius.circular(10), 
                    ), 
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "请输入密码"; 
                    }
                    if (value.length < 6) {
                      return "密码长度不能小于6位"; 
                    }
                    return null; 
                  }, 
                ), 
                const SizedBox(height: 30),

                // 登录按钮
                ElevatedButton(
                  onPressed: _isLoading ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, 
                    padding: const EdgeInsets.symmetric(vertical: 16), 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), 
                    ), 
                  ), 
                  child: _isLoading
                    ? const SizedBox(
                        width: 20, 
                        height: 20, 
                        child: CircularProgressIndicator(
                          strokeWidth: 2, 
                          color: Colors.white, 
                        ), 
                      )
                    : const Text(
                      '登录', 
                      style: TextStyle(
                        fontSize: 18, 
                        fontWeight: FontWeight.bold, 
                      ), 
                    ), 
                ), 
                const SizedBox(height: 20), 
              ],
            ), 
          ), 
        ), 
      ), 
    ); 
  }

  final _formKey = GlobalKey<FormState>();
  final _accountController = TextEditingController(); 
  final _passwordController = TextEditingController(); 

  bool _isLoading = false; 
  bool _obscurePassword = true; 

  @override 
  void dispose() {
    super.dispose(); 
    _accountController.dispose(); 
    _passwordController.dispose(); 
  } 

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return; 

    setState(() => _isLoading = true); 

    // 网络请求
    try {
      final resp = await LoginApi().login(
        account: _accountController.text.trim(), 
        password: _passwordController.text.trim(), 
      ); 

      if (!mounted) return; 

      if (resp.success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('登陆成功, Token：${resp.data}')), 
        ); 
        // 跳转到首页
      } else {
        print(resp.message); 
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(resp.message)), 
        ); 
      }
    } catch (e) {
      if (!mounted) return ; 

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('登陆出错：${e.toString()}')), 
      ); 
    } finally {
      if (mounted) {
        setState(() => _isLoading = false); 
      }
    }
  }
}
