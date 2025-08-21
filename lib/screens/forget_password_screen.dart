import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // خلفية متدرجة بدلاً من صورة
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF4776E6),
                  Color(0xFF8E54E9),
                ],
              ),
            ),
          ),
          Container(
            color: Colors.black.withOpacity(0.4),
          ),
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    // أيقونة استعادة كلمة المرور
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.lock_reset,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text("استعادة كلمة المرور",
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Tajawal')),
                    const SizedBox(height: 15),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text("أدخل بريدك الإلكتروني وسنرسل لك رابط لاستعادة كلمة المرور",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              fontFamily: 'Tajawal')),
                    ),
                    const SizedBox(height: 40),
                    TextField(
                      textDirection: TextDirection.rtl,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email, color: Colors.white70),
                        suffixIcon: const Icon(Icons.email_outlined, color: Colors.white70),
                        hintText: "البريد الإلكتروني",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.15),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none),
                        hintStyle: const TextStyle(color: Colors.white70, fontFamily: 'Tajawal'),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      ),
                      style: const TextStyle(color: Colors.white, fontFamily: 'Tajawal'),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton(
                      onPressed: () {
                        // عرض رسالة نجاح
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text("تم إرسال رابط الاستعادة إلى بريدك الإلكتروني", 
                                style: TextStyle(fontFamily: 'Tajawal')),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF4776E6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 50, vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                        elevation: 5,
                        shadowColor: Colors.black.withOpacity(0.3),
                      ),
                      child: const Text("إرسال رابط الاستعادة",
                          style: TextStyle(
                              fontSize: 16, 
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Tajawal')),
                    ),
                    const SizedBox(height: 25),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text("العودة لتسجيل الدخول",
                                style: TextStyle(
                                    color: Colors.white, 
                                    fontWeight: FontWeight.bold,
                                    fontFamily: 'Tajawal'))),
                        const SizedBox(width: 5),
                        const Icon(Icons.arrow_back, color: Colors.white70, size: 18),
                      ],
                    ),
                    const SizedBox(height: 40),
                    // معلومات إضافية
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                      child: Text("إذا لم تستلم البريد الإلكتروني، يرجى التحقق من مجلد الرسائل غير المرغوب فيها أو المحاولة مرة أخرى بعد بضع دقائق",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.white60,
                              fontSize: 14,
                              fontFamily: 'Tajawal')),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}