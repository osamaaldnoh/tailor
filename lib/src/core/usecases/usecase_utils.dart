// import '../error/error_utils.dart';

// mixin UseCaseUtils {
//   T handleResult<T>(result) {
//     return result.fold(
//       (failure) => throw ErrorUtils.parseError(failure),
//       (success) => success,
//     );
//   }
// }

// // // // Utility functions for use cases
// // // class UseCaseUtils {
// // //   static bool shouldRefreshData(DateTime lastFetched, Duration cacheDuration) {
// // //     return DateTime.now().difference(lastFetched) > cacheDuration;
// // //   }
// // // }

// // class UsecaseUtils {
// //   static bool validateEmail(String email) {
// //     return RegExp(
// //       r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
// //     ).hasMatch(email);
// //   }

// //   static bool validatePassword(String password) {
// //     return password.length >= 6;
// //   }

// //   static bool validatePhone(String phone) {
// //     return phone.length >= 10;
// //   }
// // }
