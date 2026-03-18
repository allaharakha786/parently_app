import 'dart:convert';

import 'package:get/get.dart';

import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:parently_app/controllers/getxControllers/auth_controller.dart';
import 'package:parently_app/controllers/utills/app_constant.dart';
import 'package:parently_app/controllers/utills/my_shared_preference.dart';
import 'package:parently_app/controllers/utills/snackbar.dart';
import 'package:parently_app/models/profile_model.dart';

class AuthApis {
  AuthContollers authContollers = Get.find();
  Future<bool> userSignupMethod({
    required String fullName,
    required String language,
    required String userEmail,
    required String password,
    required List child,
  }) async {
    final url = Uri.parse("$baseUrl$signupEp");
    final headers = {"Content-Type": "application/json"};
    final encodedBody = jsonEncode({
      "name": fullName,
      "language": language,
      "email": userEmail,
      "password": password,
      "child": child,
    });
    final response = await http.post(url, headers: headers, body: encodedBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      await MySharedPreferences.setString(token, decodedBody['token']);

      var tokeen = await MySharedPreferences.getString(token);
      print('token= ${tokeen}');

      // await MySharedPreferences.setBool('isLoggedIn', true);

      // isSendOtp ? showSuccessSnackbar("Opt send successfully") :
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      print('other response code');

      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      print(decodedBody);

      showErrorSnackbar("${decodedBody["message"]}");
      return false;
    }
  }

  Future<bool> requestOtpMethod({required String email}) async {
    try {
      final url = Uri.parse("$baseUrl$requestOtpEP");
      var tokenn = MySharedPreferences.getString(token);

      final headers = {"Authorization": "Bearer $tokenn"};

      var body = {"email": email};
      var response = await http.post(body: body, headers: headers, url);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);
        print(decodedBody);
        await MySharedPreferences.setString(token, decodedBody['token']);

        return decodedBody["success"];
      } else {
        showErrorSnackbar('Something went wrong');
        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  Future<bool> verifyOtp({required String otpCode}) async {
    var tokeen = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$verifyOtpEp");
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $tokeen", // Include Bearer token here
    };
    final encodedBody = jsonEncode({"otp": otpCode, "token": tokeen});

    final response = await http.post(url, headers: headers, body: encodedBody);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      return true;
    } else {
      print('Error status code: ${response.statusCode}');
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"] ?? "An error occurred"}");
      return false;
    }
  }

  Future<bool> loginMethod({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("$baseUrl$loginEp");
    final headers = {"Content-Type": "application/json"};
    final encodedBody = jsonEncode({"email": email, "password": password});
    final response = await http.post(url, headers: headers, body: encodedBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      print(decodedBody);

      // Defensively access 'data' and 'is_active'
      final dynamic dataObject = decodedBody["data"];
      
      if (dataObject != null) {
        authContollers.isActivate.value = dataObject["is_active"] == 0 ? false : true;
        await MySharedPreferences.setString(token, dataObject['token'] ?? "");
      } else {
        // Try accessing directly from root if data is null
        authContollers.isActivate.value = decodedBody["is_active"] == 0 ? false : true;
        await MySharedPreferences.setString(token, decodedBody['token'] ?? "");
      }

      await MySharedPreferences.setBool('isLoggedIn', true);
      showSuccessSnackbar(decodedBody['message'] ?? 'Login successful');
      return true;
      // decodedBody["data"]['two_factor'] == 1
      //     ? "true"
      //     : decodedBody["data"]['two_factor'] == 0
      //     ? "false"
      //     : "";
    } else {
      print('other response code');
      print(response.statusCode);

      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      return false;
    }
  }

  Future<bool> forgotPasswordMethod({required String password}) async {
    final url = Uri.parse("$baseUrl$forgetPassword");
    var tokeen = MySharedPreferences.getString(token);

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $tokeen",
    };
    final encodedBody = jsonEncode({"new_password": password});
    final response = await http.post(url, headers: headers, body: encodedBody);
    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      // await MySharedPreferences.setString(token, decodedBody['token']);

      showSuccessSnackbar(decodedBody['message']);
      return decodedBody['success'];
    } else {
      print('other response code');
      print(response.statusCode);

      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      return false;
    }
  }

  // Future notificationAlertMethod() async {
  //   try {
  //     final url = Uri.parse("$baseUrl$notificationAlertsEp");
  //     var tokenn = await MySharedPreferences.getString(token);

  //     final headers = {
  //       "Content-Type": "application/json",
  //       "Authorization": "Bearer $tokenn",
  //     };

  //     // var body = {"email": email};
  //     var response = await http.get(url, headers: headers);
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       var decodedBody = jsonDecode(response.body);

  //       print(decodedBody);
  //       // await MySharedPreferences.setString(token, decodedBody['token']);

  //       var data = notificationAlertsModelFromJson(response.body);
  //       return data;
  //     } else {
  //       var decodedBody = jsonDecode(response.body);

  //       showErrorSnackbar(decodedBody["message"]);
  //     }
  //   } catch (e) {
  //     showErrorSnackbar(e.toString());
  //     print(e);
  //   }
  // }

  // Future updateNotificationAlertMethod({
  //   required bool wallet,
  //   required bool promotion,
  //   required bool job,
  // }) async {
  //   try {
  //     final url = Uri.parse("$baseUrl$updateNotificationAlertsEp");
  //     var tokenn = await MySharedPreferences.getString(token);

  //     final headers = {
  //       "Content-Type": "application/json",
  //       "Authorization": "Bearer $tokenn",
  //     };

  //     var body = jsonEncode({
  //       "wallet": wallet,
  //       "job": job,
  //       "promotion": promotion,
  //     });
  //     // var body = {"email": email};
  //     var response = await http.post(url, headers: headers, body: body);
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       var decodedBody = jsonDecode(response.body);

  //       print(decodedBody);
  //       showSuccessSnackbar("Setting updated successfully");
  //       var data = notificationAlertsModelFromJson(response.body);
  //       return data;
  //     } else {
  //       var decodedBody = jsonDecode(response.body);

  //       showErrorSnackbar(decodedBody["message"]);
  //     }
  //   } catch (e) {
  //     showErrorSnackbar(e.toString());
  //     print(e);
  //   }
  // }

  Future updateUserProfileMethod({
    String? name,
    String? media,
    String? language,
    String? bio,
    String? address,
    List? child,
  }) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$updateUserProfileEp");
    print('step1');

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $tokenn",
    };

    var request = http.MultipartRequest("POST", url);
    request.headers.addAll(headers);

    if (name?.isNotEmpty ?? false) {
      request.fields['name'] = name ?? "";
    }
    if (language?.isNotEmpty ?? false) {
      request.fields['language'] = language ?? "";
    }
    if (bio?.isNotEmpty ?? false) {
      request.fields['bio'] = bio ?? "";
    }
    if (address?.isNotEmpty ?? false) {
      request.fields['address'] = address ?? "";
    }
    if (child?.isNotEmpty ?? false) {
      request.fields['child'] = jsonEncode(child);
    }

    if (media != null && media.isNotEmpty) {
      request.files.add(await http.MultipartFile.fromPath('media', media));
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    print('step3');

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody['message']);
      var data = profileModelFromJson(response.body);
      return data;
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody}");
      print(response.statusCode);
    }
  }

  // Future getProfileDataController() async {
  //   try {
  //     final url = Uri.parse("$baseUrl$getProfileDataEp");
  //     var tokeen = await MySharedPreferences.getString(token);

  //     final headers = {
  //       "Content-Type": "application/json",
  //       "Authorization": "Bearer $tokeen", // Include Bearer token here
  //     };
  //     // var body = {"email": email};
  //     var response = await http.get(url, headers: headers);
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       var decodedBody = jsonDecode(response.body);

  //       print(decodedBody);
  //       // await MySharedPreferences.setString(token, decodedBody['token']);

  //       var data = profileModelFromJson(response.body);
  //       return data;
  //     } else {
  //       var decodedBody = jsonDecode(response.body);

  //       showErrorSnackbar(decodedBody["message"]);
  //     }
  //   } catch (e) {
  //     showErrorSnackbar(e.toString());
  //     print(e);
  //   }
  // }

  // Future getNotificationMethod() async {
  //   try {
  //     final url = Uri.parse("$baseUrl$getNotificationsEp");
  //     var tokeen = await MySharedPreferences.getString(token);

  //     final headers = {
  //       "Content-Type": "application/json",
  //       "Authorization": "Bearer $tokeen", // Include Bearer token here
  //     };
  //     // var body = {"email": email};
  //     var response = await http.get(url, headers: headers);
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       var decodedBody = jsonDecode(response.body);

  //       print(decodedBody);
  //       // await MySharedPreferences.setString(token, decodedBody['token']);

  //       var data = notificationModelFromJson(response.body);
  //       return data;
  //     } else {
  //       var decodedBody = jsonDecode(response.body);

  //       showErrorSnackbar(decodedBody["message"]);
  //     }
  //   } catch (e) {
  //     showErrorSnackbar(e.toString());
  //     print(e);
  //   }
  // }

  // Future sendFcmMethod() async {
  //   var tokenn = await MySharedPreferences.getString(token);
  //   final url = Uri.parse("$baseUrl$sendFCMTokenEP");
  //   print('step1');

  //   final fcmToken = await FirebaseMessaging.instance.getToken();

  //   var body = jsonEncode({"token": fcmToken});

  //   final headers = {
  //     "Content-Type": "application/json",
  //     "Authorization": "Bearer $tokenn",
  //   };

  //   var response = await http.post(url, headers: headers, body: body);

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     return true;
  //   } else {
  //     Map<String, dynamic> decodedBody = jsonDecode(response.body);
  //     showErrorSnackbar("${decodedBody}");
  //     print(response.body);

  //     return false;
  //   }
  // }

  Future<bool> changeLanguage({required String language}) async {
    var tokenn = await MySharedPreferences.getString(token);
    final url = Uri.parse("$baseUrl$changeLanguageEp");
    print('step1');

    var body = jsonEncode({"language": language});

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $tokenn",
    };

    var response = await http.post(url, headers: headers, body: body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showSuccessSnackbar(decodedBody["message"]);

      return decodedBody["success"];
    } else {
      Map<String, dynamic> decodedBody = jsonDecode(response.body);
      showErrorSnackbar("${decodedBody["message"]}");
      print(response.body);
    }
    return false;
  }

  Future<bool> logoutMethod() async {
    try {
      final url = Uri.parse("$baseUrl$logoutEp");
      var tokeen = await MySharedPreferences.getString(token);

      final headers = {
        "Content-Type": "application/json",
        "Authorization": "Bearer $tokeen", // Include Bearer token here
      };
      // var body = {"email": email};
      var response = await http.get(url, headers: headers);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var decodedBody = jsonDecode(response.body);

        print(decodedBody);
        // await MySharedPreferences.setString(token, decodedBody['token']);

        bool data = decodedBody["success"];
        if (data) {
          await MySharedPreferences.setString(token, "");
        }
        return data;
      } else {
        var decodedBody = jsonDecode(response.body);

        showErrorSnackbar(decodedBody["message"]);
        return false;
      }
    } catch (e) {
      showErrorSnackbar(e.toString());
      print(e);
      return false;
    }
  }

  // Future getChatContactsMethod() async {
  //   try {
  //     var tokenn = MySharedPreferences.getString(token);

  //     final url = Uri.parse("$baseUrl$getChatContactsEp");

  //     final headers = {
  //       "Content-Type": "application/json",
  //       "Authorization": "Bearer $tokenn",
  //     };

  //     var response = await http.get(url, headers: headers);
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       var decodedBody = jsonDecode(response.body);
  //       print(decodedBody);
  //       var data = getChatContactsModelFromJson(response.body);
  //       print(data);

  //       return data;
  //     } else {
  //       var decodedBody = jsonDecode(response.body);

  //       print(decodedBody);
  //       print(decodedBody);
  //       showErrorSnackbar('Something went wrong');

  //       return false;
  //     }
  //   } catch (e) {
  //     showErrorSnackbar(e.toString());
  //     print(e);
  //     return false;
  //   }
  // }

  // Future<bool> sendMessageMethod({
  //   required String receiverId,
  //   required String message,
  //   required String chatMedia,
  // }) async {
  //   var tokenn = MySharedPreferences.getString(token);

  //   final url = Uri.parse("$baseUrl$sendMessageEp");
  //   print('step1');

  //   final receiverStatusSnap = await FirebaseDatabase.instance
  //       .ref("user_status")
  //       .child(receiverId)
  //       .child("is_online")
  //       .get();

  //   bool isReceiverOnline = receiverStatusSnap.value == true;
  //   final headers = {
  //     "Content-Type": "application/json",
  //     "Authorization": "Bearer $tokenn",
  //   };

  //   var request = http.MultipartRequest("POST", url);
  //   request.headers.addAll(headers);

  //   print("is ONLINE: ${isReceiverOnline}");
  //   chatMedia.isEmpty
  //       ? null
  //       : request.files.add(
  //           await http.MultipartFile.fromPath('media', chatMedia),
  //         );
  //   message.isEmpty ? null : request.fields['message'] = message;
  //   request.fields["delivered"] = isReceiverOnline == true ? "1" : "0";
  //   receiverId.isEmpty ? null : request.fields['user_id'] = receiverId;

  //   print('step2');

  //   var streamedResponse = await request.send();
  //   var response = await http.Response.fromStream(streamedResponse);
  //   print('step3');

  //   if (response.statusCode == 200 || response.statusCode == 201) {
  //     Map<String, dynamic> decodedBody = jsonDecode(response.body);
  //     authContollers.chatIdFromSendMessage.value =
  //         decodedBody['data']['chat_id'].toString();

  //     print("send message Response: ${decodedBody}");
  //     return true;
  //   } else {
  //     Map<String, dynamic> decodedBody = jsonDecode(response.body);
  //     showErrorSnackbar("${decodedBody}");
  //     print(response.statusCode);

  //     return false;
  //   }
  // }
}
