import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:inovact/core/common_widgets/custom_text_field.dart';
import 'package:inovact/core/common_widgets/svg_icon.dart';
import 'package:inovact/core/constants/app_colors.dart';
import 'package:inovact/features/auth/presentation/screens/login_screen.dart';
import 'package:inovact/features/sign_up/presentation/bloc/sign_up_cubit.dart';
import 'package:inovact/features/sign_up/presentation/bloc/sign_up_state.dart';

class CreateAccountScreen extends HookWidget {
  const CreateAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();

    final isButtonEnabled = useState(false);

    // useEffect to listen for text changes and enable the button when all fields are filled
    useEffect(() {
      void checkFieldsFilled() {
        isButtonEnabled.value = emailController.text.isNotEmpty &&
            passwordController.text.isNotEmpty &&
            confirmPasswordController.text.isNotEmpty;
      }

      emailController.addListener(checkFieldsFilled);
      passwordController.addListener(checkFieldsFilled);
      confirmPasswordController.addListener(checkFieldsFilled);

      return () {
        emailController.removeListener(checkFieldsFilled);
        passwordController.removeListener(checkFieldsFilled);
        confirmPasswordController.removeListener(checkFieldsFilled);
      };
    }, []);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Create your account"),
        centerTitle: true,
        leading: IconButton(
          icon: SvgIconWidget(
            assetName: 'assets/back_icon.svg',
            size: 25,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocConsumer<CreateAccountCubit, CreateAccountState>(
        listener: (context, state) {
          if (state.isAccountCreated) {
            // Navigate to login screen if account is created successfully
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginView()),
            );
          }
        },
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            children: [
              const SizedBox(height: 20),
              CustomTextField(
                controller: emailController,
                label: 'Enter email address',
                hintText: 'Enter email address',
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: passwordController,
                obscureText: true,
                label: 'Enter your password',
                hintText: 'Enter your password',
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: confirmPasswordController,
                obscureText: true,
                label: 'Confirm your password',
                hintText: 'Confirm your password',
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: isButtonEnabled.value
                    ? () {
                        context.read<CreateAccountCubit>().createAccount(
                              context,
                              emailController.text,
                              passwordController.text,
                              confirmPasswordController.text,
                            );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: state.isLoading
                      ? const Color(0xff9C9C9C)
                      : AppColors.appButtonColors,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: state.isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                        "Continue",
                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Already have an account? ",
                  style: TextStyle(color: Colors.black)),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginView()),
                  );
                },
                child: const Text(
                  " Log in",
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



// class CreateAccountScreen extends HookWidget {
//   const CreateAccountScreen({super.key});

//   bool _isEmailValid(String email) {
//     String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
//     RegExp regex = RegExp(pattern);
//     return regex.hasMatch(email);
//   }

//   bool _isPasswordValid(String password) {
//     return password.length >= 6;
//   }

//   bool _isPasswordMatching(String password, String confirmPassword) {
//     return password == confirmPassword;
//   }

//   Future<User?> createAccountWithEmail(
//       BuildContext context, String email, String password) async {
//     try {
//       UserCredential userCredential = await FirebaseAuth.instance
//           .createUserWithEmailAndPassword(email: email, password: password);
//       FirebaseAuth.instance.currentUser?.sendEmailVerification();
//       return userCredential.user;
//     } catch (e) {
//       if (e is FirebaseAuthException) {
//         if (e.code == 'weak-password') {
//           showSnackbar("Password must be at least 6 characters long", context);
//         } else if (e.code == 'invalid-email') {
//           showSnackbar("Please enter a valid email address", context);
//         } else if (e.code == 'email-already-in-use') {
//           showSnackbar("Email is already registered. Please log in.", context);
//         } else {
//           showSnackbar("Signup Failed: ${e.message}", context);
//         }
//       } else {
//         showSnackbar("Signup Failed: $e", context);
//       }
//       return null;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final emailController = useTextEditingController();
//     final passwordController = useTextEditingController();
//     final confirmPasswordController = useTextEditingController();
//     final isPasswordVisible = useState(false);
//     final isConfirmPasswordVisible = useState(false);

//     final isButtonEnabled = useState(false);

//     useEffect(() {
//       void checkFieldsFilled() {
//         isButtonEnabled.value = emailController.text.isNotEmpty &&
//             passwordController.text.isNotEmpty &&
//             confirmPasswordController.text.isNotEmpty;
//       }

//       emailController.addListener(checkFieldsFilled);
//       passwordController.addListener(checkFieldsFilled);
//       confirmPasswordController.addListener(checkFieldsFilled);

//       return () {
//         emailController.removeListener(checkFieldsFilled);
//         passwordController.removeListener(checkFieldsFilled);
//         confirmPasswordController.removeListener(checkFieldsFilled);
//       };
//     }, []);

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         title: const Text(
//           "Create your account",
//           //style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//         ),
//         centerTitle: true,
//         leading: IconButton(
//           icon: SvgIconWidget(
//             assetName: 'assets/back_icon.svg',
//             size: 25,
//           ),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: ListView(
//         padding: const EdgeInsets.symmetric(horizontal: 24.0),
//         children: [
//           const SizedBox(height: 20),
//           CustomTextField(
//             controller: emailController, label: 'Enter email address',
//             hintText: 'Enter email address',
            
//           ),
//           const SizedBox(height: 20),
//           CustomTextField(
//             controller: passwordController,
//             obscureText: !isPasswordVisible.value, label: 'Enter your password',
//             hintText: 'Enter your password',
//             showToggleIcon: true,
           
//           ),
//           const SizedBox(height: 20),
//           CustomTextField(
//             controller: confirmPasswordController,
//             obscureText: !isConfirmPasswordVisible.value,
//             showToggleIcon: true,
            
//             label: 'Confirm your password',
//             hintText: 'Confirm your password',
//           ),
//           const SizedBox(height: 30),
//           ElevatedButton(
//             onPressed: isButtonEnabled.value
//                 ? () async {
//                     if (!_isEmailValid(emailController.text)) {
//                       showSnackbar(
//                           "Please enter a valid email address", context);
//                       return;
//                     }
//                     if (!_isPasswordValid(passwordController.text)) {
//                       showSnackbar(
//                           "Password must be at least 6 characters long",
//                           context);
//                       return;
//                     }
//                     if (!_isPasswordMatching(passwordController.text,
//                         confirmPasswordController.text)) {
//                       showSnackbar("Passwords do not match", context);
//                       return;
//                     }
//                     User? user = await createAccountWithEmail(
//                         context, emailController.text, passwordController.text);

                   
//                     if (user != null) {
//                       showDialog(
//                         context: context,
//                         builder: (context) => AlertDialog(
//                           title: const Text("Email Verification Sent"),
//                           content: const Text(
//                               "Please verify your email. After verifying, log in."),
//                           actions: [
//                             TextButton(
//                               onPressed: () {
//                                 Navigator.pop(context);
//                                 Navigator.pushReplacement(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (context) => LoginView()),
//                                 );
//                               },
//                               child: const Text("OK"),
//                             ),
//                           ],
//                         ),
//                       );
//                     }
//                   }
//                 : null,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: isButtonEnabled.value
//                   ? AppColors.appButtonColors
//                   : const Color(0xff9C9C9C),
//               minimumSize: const Size(double.infinity, 48),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             child: const Text(
//               "Continue",
//               style: TextStyle(color: Colors.white),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: Colors.white,
//         child: Padding(
//           padding: const EdgeInsets.all(10.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text("Already have an account? ",
//                   style: TextStyle(color: Colors.black)),
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => LoginView()),
//                   );
//                 },
//                 child: const Text(
//                   " Log in",
//                   style: TextStyle(color: Colors.blue),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
