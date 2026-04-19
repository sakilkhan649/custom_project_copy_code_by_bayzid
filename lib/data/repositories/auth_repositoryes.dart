import 'package:custom_project_copy_code_by_bayzid/config/constants/api_constants.dart';
import 'package:custom_project_copy_code_by_bayzid/core/services/api_client.dart';
// ignore: implementation_imports
import 'package:dio/src/response.dart';

class AuthRepository {
final ApiClient apiClient;
AuthRepository({required this.apiClient});

//signup
Future<Response<dynamic>> signup({
  required String name,
  required String email,
  required String password,
  required String phone,
  required String address,
}) async {
  return await apiClient.postData(ApiConstants.signup, {
    "email": email,
    "name": name,
    "address": address,
    "password": password,
    "phone": phone,
  });
}

//login
Future<Response> login({
  required String email,
  required String password,
}) async {
  return await apiClient.postData(ApiConstants.login, {
    "email": email,
    "password": password,
  });
}

//forgot password
Future<Response> forgotPassword({required String email}) async {
  return await apiClient.postData(ApiConstants.forgotPassword, {
    "email": email,
  });
}

//resent otp
Future<Response> resentOtp({required String email}) async {
  return await apiClient.postData(ApiConstants.resendOtp, {"email": email});
}

//otp verify
Future<Response> otpVerify({required String email, required int otp}) async {
  return await apiClient.postData(ApiConstants.verifyUser, {
    "email": email,
    "otp": otp,
  });
}

//reset password
Future<Response> resetPassword({
  required String password,
  required String resetToken,
}) async {
  return await apiClient.postData(ApiConstants.resetPassword, {
    "password": password,
  }, resetToken: 'Bearer $resetToken');
}

//logout
Future<Response> logout() async {
  return await apiClient.postData(ApiConstants.logout, {});
}

//refresh token
Future<Response> refreshToken(String refreshToken) async {
  return await apiClient.postData(ApiConstants.refreshToken, {
    "refreshToken": refreshToken,
  });
}

//change password
Future<Response> changePassword({
  required String oldPassword,
  required String newPassword,
}) async {
  return await apiClient.postData(ApiConstants.changePassword, {
    "oldPassword": oldPassword,
    "newPassword": newPassword,
  });
}

}