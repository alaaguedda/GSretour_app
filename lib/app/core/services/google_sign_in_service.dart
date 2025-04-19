import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:raynaa_app/app/core/constants/storage_key_constants.dart';
import 'package:raynaa_app/app/core/services/local_stoage_service.dart';
import 'package:raynaa_app/app/core/styles/http_client_service.dart';

class GoogleSignInService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['profile', 'email']);
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  Future<User?> signInWithGoogle() async {
    await LocalStorageService.deleteData(key: StorageKeysConstants.userToken);
    await LocalStorageService.deleteData(key: StorageKeysConstants.userId);
    await LocalStorageService.deleteData(key: StorageKeysConstants.userRole);

    try {
      // Trigger the Google Sign-In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        // The user canceled the sign-in
        return null;
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Create a new credential
      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in with Firebase
      final UserCredential userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      final User? firebaseUser = userCredential.user;

      if (firebaseUser != null) {
        final String uid = firebaseUser.uid;
        final String fcmToken = await LocalStorageService.loadData(
            key: StorageKeysConstants.fcmToken, type: DataTypes.string);

        // Request the Bearer token from your backend
        final response = await HttpClientService.sendRequest(
          endPoint: '/auth/login',
          requestType: HttpRequestTypes.post,
          data: {'uid': uid, 'device_token': fcmToken},
        );
        print('this is fcmToken ::::::::::::::::::::::$fcmToken');

        if (response?.statusCode == 200) {
          final String? bearerToken = response?.body['data']['token'];
          final int? userId = response?.body['data']['user']['id'];
          final String? userRole = response?.body['data']['user']['role'];

          // Save the Bearer token to local storage
          if (bearerToken != null) {
            await LocalStorageService.saveData(
                key: StorageKeysConstants.userToken,
                value: bearerToken,
                type: DataTypes.string);
          }
          if (userId != null) {
            await LocalStorageService.saveData(
                key: StorageKeysConstants.userId,
                value: userId,
                type: DataTypes.int);
          }
          if (userRole != null) {
            await LocalStorageService.saveData(
                key: StorageKeysConstants.userRole,
                value: userRole,
                type: DataTypes.int);
          }
        } else {
          print('Failed to retrieve Bearer token from backend.');
        }
      }

      return firebaseUser;
    } catch (e) {
      print("Error signing in with Google: $e");
      return null;
    }
  }

  Future<void> signOut() async {

    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();

    await LocalStorageService.deleteData(key: StorageKeysConstants.userToken);
    await LocalStorageService.deleteData(key: StorageKeysConstants.userId);
  }
}
