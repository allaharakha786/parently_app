import 'package:get/get.dart';
import 'package:parently_app/controllers/apis/auth_apis.dart';
import 'package:parently_app/controllers/utills/snackbar.dart';
import 'package:parently_app/models/profile_model.dart';

class AuthContollers extends GetxController {
  RxBool signUpLoading = false.obs;

  RxBool isActivate = true.obs;
  RxBool forgotPasswordLoading = false.obs;
  RxBool changePasswordLoading = false.obs;
  RxBool loginLoading = false.obs;
  RxBool otpCodeLoading = false.obs;

  Future<bool> signUpUserController({
    required String fullName,
    required String email,
    required String password,
    required String language,
    required List child,
  }) async {
    try {
      signUpLoading.value = true;
      var userSigup = await AuthApis().userSignupMethod(
        language: language,
        fullName: fullName,
        userEmail: email,
        password: password,
        child: child,
      );
      if (userSigup) {
        print('controller signup done');
        signUpLoading.value = false;

        return true;
      }
      signUpLoading.value = false;

      return false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      signUpLoading.value = false;
      return false;
    }
  }

  // Future<bool> OtpRequestController({required String email}) async {
  //   try {
  //     otpRequestIsLoading.value = true;
  //     bool isRating = await AuthApis().requestOtpMethod(email: email);
  //     otpRequestIsLoading.value = false;
  //     return isRating;
  //   } catch (e) {
  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //     otpRequestIsLoading.value = false;
  //     return false;
  //   }
  // }

  // Future<bool> verifyOtpController({required String otpCode}) async {
  //   try {
  //     otpCodeLoading.value = true;
  //     bool userSigup = await AuthApis().verifyOtp(otpCode: otpCode);
  //     if (userSigup) {
  //       print('controller otp done');
  //       otpCodeLoading.value = false;

  //       return true;
  //     }
  //     otpCodeLoading.value = false;

  //     return false;
  //   } catch (e) {
  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //     otpCodeLoading.value = false;
  //     return false;
  //   }
  // }

  Future<bool> loginController({
    required String identifier,
    required String password,
  }) async {
    try {
      loginLoading.value = true;
      bool userSigup = await AuthApis().loginMethod(
        password: password,
        email: identifier,
      );

      loginLoading.value = false;

      return userSigup;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      loginLoading.value = false;
      return false;
    }
  }

  Future<bool> forgotPasswordController({required String password}) async {
    try {
      forgotPasswordLoading.value = true;
      bool userSigup = await AuthApis().forgotPasswordMethod(
        password: password,
      );
      if (userSigup) {
        print('controller forgotPassword done');
        forgotPasswordLoading.value = false;

        return userSigup;
      }
      forgotPasswordLoading.value = false;

      return false;
    } catch (e) {
      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      forgotPasswordLoading.value = false;
      return false;
    }
  }

  // Rxn<NotificationAlertsModel> notificationAlertData = Rxn<NotificationAlertsModel>();
  // RxBool notificationAlertLoading = false.obs;

  // Future notificationAlertsController() async {
  //   try {
  //     notificationAlertLoading.value = true;
  //     var data = await AuthApis().notificationAlertMethod();
  //     notificationAlertData.value = data;
  //     // print("categories are: ${categoriesData.value?.data?[0].name}");
  //     notificationAlertLoading.value = false;
  //   } catch (e) {
  //     notificationAlertLoading.value = false;

  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //   }
  // }

  // RxBool updateNotificationAlertLoading = false.obs;

  // Future<bool> updateNotificationAlertsController({required bool wallet, required bool promotion, required bool job}) async {
  //   try {
  //     updateNotificationAlertLoading.value = true;
  //     var data = await AuthApis().updateNotificationAlertMethod(job: job, promotion: promotion, wallet: wallet);
  //     notificationAlertData.value = data;
  //     // print("categories are: ${categoriesData.value?.data?[0].name}");
  //     updateNotificationAlertLoading.value = false;
  //     return notificationAlertData.value?.success ?? true;
  //   } catch (e) {
  //     updateNotificationAlertLoading.value = false;

  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //     return false;
  //   }
  // }

  // Rxn<ProfileModel> userProfileData = Rxn<ProfileModel>();
  // RxBool profileDataIsLoading = false.obs;

  // Future getUserProfileDataController() async {
  //   try {
  //     profileDataIsLoading.value = true;
  //     var data = await AuthApis().getProfileDataController();
  //     userProfileData.value = data;
  //     // print("categories are: ${categoriesData.value?.data?[0].name}");
  //     profileDataIsLoading.value = false;
  //   } catch (e) {
  //     profileDataIsLoading.value = false;

  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //   }
  // }
  Rxn<ProfileModel> userUpdateProfileData = Rxn<ProfileModel>();
  RxBool userUpdateProfileLoading = false.obs;

  Future<bool> updateUserProfileController({
    String? name,
    String? media,
    String? bio,
    String? address,
    List<dynamic>? child,
    String? language,
  }) async {
    try {
      userUpdateProfileLoading.value = true;
      var data = await AuthApis().updateUserProfileMethod(
        bio: bio,
        address: address,
        child: child,
        language: language,
        media: media,
        name: name,
      );
      userUpdateProfileData.value = data;
      // print("categories are: ${categoriesData.value?.data?[0].name}");
      userUpdateProfileLoading.value = false;
      return userUpdateProfileData.value?.success ?? false;
    } catch (e) {
      userUpdateProfileLoading.value = false;

      showErrorSnackbar("unexpected error occurred :${e.toString()}");
      return false;
    }
  }

  // Rxn<NotificationModel> notificationsData = Rxn<NotificationModel>();
  // RxBool notificationsIsLoading = false.obs;

  // Future getNotificationsController() async {
  //   try {
  //     notificationsIsLoading.value = true;
  //     var data = await AuthApis().getNotificationMethod();
  //     notificationsData.value = data;
  //     // print("categories are: ${categoriesData.value?.data?[0].name}");
  //     notificationsIsLoading.value = false;
  //   } catch (e) {
  //     notificationsIsLoading.value = false;

  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //   }
  // }

  // RxBool changeLanguageLoading = false.obs;

  // Future<bool> changeLanguageController({required String language}) async {
  //   try {
  //     changeLanguageLoading.value = true;
  //     // var data =
  //     bool data = await AuthApis().changeLanguage(language: language);
  //     // notificationsData.value = data;
  //     // print("categories are: ${categoriesData.value?.data?[0].name}");

  //     changeLanguageLoading.value = false;
  //     return data;
  //   } catch (e) {
  //     changeLanguageLoading.value = false;

  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //     return false;
  //   }
  // }

  // RxBool logoutLoading = false.obs;

  // Future<bool> logoutController() async {
  //   try {
  //     logoutLoading.value = true;
  //     // var data =
  //     bool data = await AuthApis().logoutMethod();
  //     // notificationsData.value = data;
  //     // print("categories are: ${categoriesData.value?.data?[0].name}");

  //     logoutLoading.value = false;
  //     return data;
  //   } catch (e) {
  //     logoutLoading.value = false;

  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //     return false;
  //   }
  // }

  // RxString chatIdFromSendMessage = ''.obs;

  // RxBool messageSendLoading = false.obs;

  // Future<void> sendMessageController({required String id, String? media, String? message}) async {
  //   try {
  //     messageSendLoading.value = true;
  //     await AuthApis().sendMessageMethod(chatMedia: media ?? '', message: message ?? "", receiverId: id);
  //     print('message sent done');
  //     messageSendLoading.value = false;
  //   } catch (e) {
  //     showErrorSnackbar("unexpected error occurred :${e.toString()}");
  //     messageSendLoading.value = false;
  //   }
  // }

  // final DatabaseReference dbRef = FirebaseDatabase.instance.ref().child("chats");
  // RxInt currentUserId = 0.obs;
  // RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;

  // StreamSubscription<DatabaseEvent>? _chatSubscription;

  // Future<void> fetchChatMessages({required String chatThreadId}) async {
  //   // Cancel any old listener first to avoid duplicates
  //   await _chatSubscription?.cancel();

  //   _chatSubscription = dbRef.child(chatThreadId).onValue.listen((event) async {
  //     final rawData = event.snapshot.value as Map<dynamic, dynamic>?;

  //     if (rawData != null) {
  //       final fetchedMessages = rawData.entries.map((entry) {
  //         final msg = Map<String, dynamic>.from(entry.value);

  //         return {
  //           "key": entry.key,
  //           "isSentByMe": msg['sender_id'].toString() == userProfileData.value?.data?.id.toString(),
  //           "message": msg['message'] ?? '',

  //           "isOnline": msg['is_online'] ?? false,

  //           "media": msg['media'] ?? '',
  //           "media_type": msg['message_type'] ?? 'text',
  //           "createdAt": msg['created_at'],
  //           "is_read": msg['is_read'] ?? false,
  //           "is_delivered": msg['is_delivered'] ?? false,
  //           "sender_id": msg['sender_id'],
  //           "receiver_id": msg['receiver_id'],
  //           "time": msg['created_at'] != null ? msg['created_at'].toString().substring(11, 16) : '',
  //           "userPic": "assets/images/Ellipse 20.png",
  //         };
  //       }).toList();

  //       fetchedMessages.sort((a, b) => DateTime.parse(a['createdAt']).compareTo(DateTime.parse(b['createdAt'])));

  //       messages.value = fetchedMessages;

  //       // ✅ Update delivered messages first
  //       _updateDeliveredMessages(chatThreadId, fetchedMessages);

  //       // ✅ Mark as read only if there are unread messages
  //       final hasUnread = fetchedMessages.any((m) => m['receiver_id'].toString() == userProfileData.value?.data?.id.toString() && m['is_read'] == false);

  //       if (hasUnread) {
  //         markMessagesAsRead(chatThreadId);
  //       }
  //     } else {
  //       messages.clear();
  //     }
  //   });
  // }

  // Future<void> _updateDeliveredMessages(String chatThreadId, List<Map<String, dynamic>> messages) async {
  //   for (var msg in messages) {
  //     if (msg['receiver_id'].toString() == userProfileData.value?.data?.id.toString() && msg['is_delivered'] == false) {
  //       await dbRef.child(chatThreadId).child(msg['key']).update({"is_delivered": true});
  //     }
  //   }
  // }

  // Future<void> markMessagesAsRead(String chatThreadId) async {
  //   final snapshot = await dbRef.child(chatThreadId).get();
  //   if (snapshot.exists) {
  //     final messagesMap = Map<String, dynamic>.from(snapshot.value as Map);
  //     messagesMap.forEach((key, value) {
  //       if (value['receiver_id'].toString() == userProfileData.value?.data?.id.toString() && value['is_read'] == false) {
  //         dbRef.child(chatThreadId).child(key).update({"is_read": true});
  //       }
  //     });
  //   }
  // }
}
