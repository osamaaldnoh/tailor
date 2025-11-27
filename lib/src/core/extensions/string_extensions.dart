extension StringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  bool isValidEmail() {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  bool isValidPhone() {
    return RegExp(r'^[0-9]{10}$').hasMatch(this);
  }

  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
}
// extension StringExtensions on String {
//   bool get isValidEmail {
//     final emailRegExp = RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+");
//     return emailRegExp.hasMatch(this);
//   }
  
//   bool get isValidPassword {
//     return length >= 6;
//   }
  
//   bool get isValidPhone {
//     final phoneRegExp = RegExp(r"^[0-9]{10,15}$");
//     return phoneRegExp.hasMatch(this);
//   }
  
//   String capitalize() {
//     if (isEmpty) return this;
//     return '${this[0].toUpperCase()}${substring(1)}';
//   }
// }