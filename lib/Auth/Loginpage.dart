//
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../Controller/authController.dart';
// import '../Home/Dashboard.dart';
// import '../util/appImage.dart';
// import '../util/custom_snackbar.dart';
//
// class Loginpage extends StatefulWidget {
//   const Loginpage({super.key});
//   @override
//   State<Loginpage> createState() => _LoginpageState();
// }
//
// class _LoginpageState extends State<Loginpage> {
//   bool agree = true;
//   final TextEditingController usernameController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//   final AuthController authController = Get.find<AuthController>();
//
//   @override
//   String? deviceToken;
//   bool tokenReady = false;
//   void initState() {
//     super.initState();
//     getDeviceToken();
//   }
//   Future<void> getDeviceToken() async {
//     await FirebaseMessaging.instance.requestPermission();
//
//     String? token = await FirebaseMessaging.instance.getToken();
//
//     if (token != null && token.isNotEmpty) {
//       deviceToken = token;
//       tokenReady = true;
//       setState(() {});
//       print("FCM TOKEN = $deviceToken");
//     }
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF4A6CF7), Color(0xFF6B8CFF)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//             ),
//           ),
//
//           Positioned.fill(
//             child: Image.asset(
//               AppImage.Background,
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           // Align(
//           //   alignment: const Alignment(0, -0.5),
//           //   child: Column(
//           //     mainAxisSize: MainAxisSize.min, // ✅ important
//           //     crossAxisAlignment: CrossAxisAlignment.center,
//           //     children: [
//           //       Image.asset(
//           //         AppImage.FullLogo,
//           //         width: 250,
//           //         height: 250,
//           //       ),
//           //
//           //     ],
//           //   ),
//           // ),
//
//
//
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: SingleChildScrollView(
//               child: Container(
//                 padding: const EdgeInsets.all(20),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(24),
//                 ),
//                 child: GetBuilder<AuthController>(
//                   builder: (controller) {
//                     return Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Image.asset(AppImage.FullLogo, width: 250),
//                         const SizedBox(height: 30),
//                         //
//                         // const Text(
//                         //   "Assure Your Trust with Expert Solutions",
//                         //   textAlign: TextAlign.center,
//                         //   style: TextStyle(
//                         //       fontSize: 16, fontWeight: FontWeight.w600),
//                         // ),
//                         //
//                         // const SizedBox(height: 10),
//                         const Text(
//                           "Partner Login",
//                           style: TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.w600,
//                             color: Color(0xFF4A6CF7),
//                           ),
//                         ),
//
//                         const SizedBox(height: 20),
//
//                         _textField(
//                           "Username",
//                           "Enter Username",
//                           controller: usernameController,
//                         ),
//
//                         const SizedBox(height: 14),
//
//                         _textField(
//                           "Password",
//                           "Enter Password",
//                           controller: passwordController,
//                           obscure: true,
//                         ),
//
//                         const SizedBox(height: 14),
//
//                         Row(
//                           children: [
//                             Checkbox(
//                               value: agree,
//                               onChanged: (val) =>
//                                   setState(() => agree = val ?? false),
//                             ),
//                             const Expanded(
//                               child: Text(
//                                 "By continuing, I agree to the Terms & Conditions.",
//                                 style: TextStyle(fontSize: 12),
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         const SizedBox(height: 12),
//
//                         SizedBox(
//                           width: double.infinity,
//                           height: 50,
//                           child: ElevatedButton(
//                             onPressed: authController.isLoginLoading
//                                 ? null
//                                 : () {
//                               if (!agree) {
//                                 showCustomSnackBar(
//                                   "Please accept terms & conditions",
//                                   isError: true,
//                                   getXSnackBar: false,
//                                 );
//                                 return;
//                               }
//
//                               authController.loginFunction(
//                                 loginId: usernameController.text.trim(),
//                                 password: passwordController.text.trim(),
//                                 deviceToken: deviceToken??"", // FCM later
//                               );
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xFF4A6CF7),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                               ),
//                             ),
//                             child: authController.isLoginLoading
//                                 ? const CircularProgressIndicator(
//                               color: Colors.white,
//                             )
//                                 : const Text(
//                               "Login",
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                         ),
//
//                         const SizedBox(height: 25),
//
//                         const Text(
//                           "Powered by Right Assure Services Pvt. Ltd.",
//                           style:
//                           TextStyle(fontSize: 12, color: Colors.grey),
//                         ),
//
//                         const SizedBox(height: 30),
//                       ],
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _textField(
//       String label,
//       String hint, {
//         bool obscure = false,
//         required TextEditingController controller,
//       }) {
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: const TextStyle(fontSize: 12, color: Colors.grey)),
//         const SizedBox(height: 6),
//         TextField(
//           controller: controller,
//           obscureText: obscure,
//           decoration: InputDecoration(
//             hintText: hint,
//             filled: true,
//             fillColor: Colors.grey.shade100,
//             contentPadding:
//             const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide.none,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../Controller/authController.dart';
import '../util/appImage.dart';
import '../util/custom_snackbar.dart';
class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  @override
  bool agree = true;
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final AuthController authController = Get.find<AuthController>();

  @override
  String? deviceToken;
  bool tokenReady = false;
  void initState() {
    super.initState();
    getDeviceToken();
  }
  Future<void> getDeviceToken() async {
    await FirebaseMessaging.instance.requestPermission();

    String? token = await FirebaseMessaging.instance.getToken();

    if (token != null && token.isNotEmpty) {
      deviceToken = token;
      tokenReady = true;
      setState(() {});
      print("FCM TOKEN = $deviceToken");
    }
  }
  bool isPasswordVisible = false;
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
      
            Positioned.fill(
              child: Image.asset(
                AppImage.AppLogo,
                color: Colors.grey.shade100,
                fit: BoxFit.cover,
              ),
            ),

            SingleChildScrollView(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 30),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
              
                      Image.asset(
                        AppImage.FullLogo,
                        width: double.infinity,
                      ),
              
                      const SizedBox(height: 20),
                      const Text(
                        "Secure",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Partner Login",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 30),
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
              
              
                          _textField(
                            "Username",
                            "Enter Username",
                            controller: usernameController,
                          ),
              
                          const SizedBox(height: 14),
              
                          _textField(
                            "Password",
                            "Enter Password",
                            controller: passwordController,
                            obscure: true,
                          ),
              
                          const SizedBox(height: 14),
              
                          Row(
                            children: [
                              Checkbox(
                                activeColor: Color(0xFF3E8E9C),
                                value: agree,
                                onChanged: (val) =>
                                    setState(() => agree = val ?? false),
                              ),
                              const Expanded(
                                child: Text(
                                  "By continuing, I agree to the Terms & Conditions.",
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
              
                          const SizedBox(height: 12),
              
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: authController.isLoginLoading
                                  ? null
                                  : () {

                                if (!agree) {
                                  showCustomSnackBar(
                                    "Please accept terms & conditions",
                                    isError: true,
                                    getXSnackBar: false,
                                  );
                                  return;
                                }

                                authController.loginFunction(
                                  loginId: usernameController.text.trim(),
                                  password: passwordController.text.trim(),
                                  deviceToken: deviceToken ?? "",
                                );
                              },
                              // onPressed: authController.isLoginLoading
                              //     ? null
                              //     : () {
                              //   if (!agree) {
                              //     showCustomSnackBar(
                              //       "Please accept terms & conditions",
                              //       isError: true,
                              //       getXSnackBar: false,
                              //     );
                              //     return;
                              //   }
                              //
                              //   authController.loginFunction(
                              //     loginId: usernameController.text.trim(),
                              //     password: passwordController.text.trim(),
                              //     deviceToken: deviceToken??"", // FCM later
                              //   );
                              // },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF3E8E9C),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: authController.isLoginLoading
                                  ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                                  : const Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 25),
              
                          // const Text(
                          //   "Powered by Right Assure Services Pvt. Ltd.",
                          //   style:
                          //   TextStyle(fontSize: 12, color: Colors.grey),
                          // ),
              
                          // const SizedBox(height: 30),
                          //
                          //   _buildTextField(
                          //     label: "Email",
                          //     icon: Icons.email,
                          //   ),
                          //
                          //   const SizedBox(height: 15),
                          //
                          //   _buildTextField(
                          //     label: "Password",
                          //     icon: Icons.lock,
                          //     isPassword: true,
                          //   ),
                          //
                          //   const SizedBox(height: 20),
                          //
                          //   SizedBox(
                          //     width: double.infinity,
                          //     height: 45,
                          //     child: ElevatedButton(
                          //       onPressed: () {},
                          //       style: ElevatedButton.styleFrom(
                          //         backgroundColor: const Color(0xFF3E8E9C),
                          //         shape: RoundedRectangleBorder(
                          //           borderRadius: BorderRadius.circular(10),
                          //         ),
                          //       ),
                          //       child: const Text(
                          //         "LOG IN",
                          //         style: TextStyle(
                          //           fontSize: 16,
                          //           fontWeight: FontWeight.w600,
                          //           color: Colors.white,
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        '© Rightassure Services Private Limited',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        labelStyle: const TextStyle(color: Colors.grey),
      ),
    );
  }


  Widget _textField(
      String label,
      String hint, {
        bool obscure = false,
        required TextEditingController controller,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          obscureText: obscure ? !isPasswordVisible : false,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey.shade100,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),

            /// 👁 Eye icon
            suffixIcon: obscure
                ? IconButton(
              icon: Icon(
                isPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  isPasswordVisible = !isPasswordVisible;
                });
              },
            )
                : null,

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

// Widget _textField(
//       String label,
//       String hint, {
//         bool obscure = false,
//         required TextEditingController controller,
//       }) {
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(label,
//             style: const TextStyle(fontSize: 12, color: Colors.grey)),
//         const SizedBox(height: 6),
//         TextField(
//           controller: controller,
//           obscureText: obscure,
//           decoration: InputDecoration(
//             hintText: hint,
//             filled: true,
//             fillColor: Colors.grey.shade100,
//             contentPadding:
//             const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(14),
//               borderSide: BorderSide.none,
//             ),
//           ),
//         ),
//       ],
//     );
//   }
}