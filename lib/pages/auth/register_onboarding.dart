// import 'package:services_app/utils/resources.dart';

// class RegisterOnboarding extends StatelessWidget {
//   const RegisterOnboarding({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final ratio = AppConstants().getRatio(context);
//     return Scaffold(
//       body: Column(
//         children: [
//           const Row(),
//           Padding(
//             padding: AppConstants().setTopPadding(130 * ratio),
//             child: SizedBox(
//               width: 255 * ratio,
//               height: 215 * ratio,
//               child: Image.asset(
//                 'assets/icons/onboarding/onboarding_three.png',
//                 fit: BoxFit.fill,
//               ),
//             ),
//           ),
//           Padding(
//             padding: AppConstants().setTopPadding(40 * ratio),
//             child: Text(
//               'Why need an account?',
//               style: Fonts().s14w500(ratio).copyWith(
//                     decoration: TextDecoration.underline,
//                     color: AppColors.activeColor,
//                   ),
//             ),
//           ),
//           Padding(
//             padding: AppConstants()
//                 .setTopPadding(70 * ratio)
//                 .copyWith(bottom: 20 * ratio),
//             child: CustomButton(
//               isFilled: true,
//               label: 'Sign Up',
//               onTap: () {
//                 RouterHelper().push(
//                   context,
//                   const RegistrationpPage(isLogIn: false),
//                 );
//               },
//             ),
//           ),
//           CustomButton(
//             isFilled: false,
//             label: 'Log in',
//             onTap: () {
//               RouterHelper().push(
//                 context,
//                 const RegistrationpPage(isLogIn: true),
//               );
//             },
//           ),
//           Padding(
//             padding: AppConstants().setTopPadding(30 * ratio),
//             child: TextButton(
//               onPressed: () {
//                 RouterHelper().pushReplacement(context, const MainPage());
//               },
//               child: Text(
//                 'Continue as a guest',
//                 style: Fonts().s14w500(ratio).copyWith(
//                       decoration: TextDecoration.underline,
//                       color: AppColors.activeColor,
//                     ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
