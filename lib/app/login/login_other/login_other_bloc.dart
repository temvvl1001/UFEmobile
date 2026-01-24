import 'dart:io';

import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:g_json/g_json.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:rxdart/subjects.dart';
import 'package:ufe/client/consumer_client.dart';
import 'package:ufe/config/io_bloc.dart';
import 'package:ufe/models/token_dao.dart';
import 'package:ufe/models/token_model.dart';
import 'package:ufe/models/user_dao.dart';
import 'package:ufe/models/user_model.dart';

class LoginOtherBloc extends IOBloc {
  final TokenType type;

  final graduatedLoginSubjc = PublishSubject<bool>();
  final futureLoginSubjc = PublishSubject<bool>();

  LoginOtherBloc({required this.type});

  @override
  dispose() {
    graduatedLoginSubjc.close();
    futureLoginSubjc.close();
    super.dispose();
  }

  String get title {
    switch (type) {
      case TokenType.graduated:
        return 'Төгсөгч';
      case TokenType.newStudent:
        return 'Ирээдүйн оюутан';
      default:
        return '';
    }
  }

  String? get isTogsogch {
    switch (type) {
      case TokenType.graduated:
        return '1';
      case TokenType.newStudent:
        return '0';
      default:
        return null;
    }
  }

  String get isIOS {
    return Platform.isIOS ? '1' : '0';
  }

  setToken(TokenModel token, UserModel user) async {
    final data = {
      'socialid': token.socialId,
      'token': token.token,
      'isTogsogch': isTogsogch,
      'is_ios': isIOS,
      'deviceToken': 'noDeviceToken',
    };

    loadingSubjc.add(true);
    final _response = await ConsumerClient().setToken(data);
    loadingSubjc.add(false);

    if (_response.isSuccess) {
      register(token, user);
    } else {
      showErrorSubjc.add(_response.message);
    }
  }

  register(TokenModel token, UserModel user) async {
    final data = {
      'isTogsogch': isTogsogch,
      'token': token.token,
      'socialid': token.socialId,
      'firstname': user.firstName,
      'lastname': user.lastName,
      'email': user.email,
    };

    loadingSubjc.add(true);
    final _response = await ConsumerClient().register(data);

    if (_response.isSuccess) {
      await UserDao().deleteAll();
      await TokenDao().deleteAll();
      await UserDao().insert(user);
      await TokenDao().insert(token);

      loadingSubjc.add(false);

      token.type == TokenType.graduated
          ? graduatedLoginSubjc.add(true)
          : futureLoginSubjc.add(true);
    } else {
      loadingSubjc.add(false);
      showErrorSubjc.add(_response.message);
    }
  }

  loginWithFacebook() async {
    final accessToken = await FacebookAuth.instance.accessToken;
    if (accessToken != null) {
      await FacebookAuth.instance.logOut();
    }

    final result = await FacebookAuth.instance.login(
      permissions: [
        'email',
        'public_profile',
      ],
    );

    if (result.status == LoginStatus.success) {
      final accessToken = result.accessToken!;

      final userData = await FacebookAuth.instance.getUserData(
        fields: "id,first_name,last_name,email,picture.width(200)",
      );

      final _token = TokenModel(
        socialId: userData['id'] as String,
        token: accessToken.tokenString,
        type: type,
      );

      final _user = UserModel.fromJson(JSON.nil);
      _user.firstName = userData['first_name'] as String;
      _user.lastName = userData['last_name'] as String;
      _user.email = userData['email'] as String;
      _user.imgUrl = userData['picture']['data']['url'] as String;

      setToken(_token, _user);
    } else {
      showErrorSubjc.add(result.message ?? '');
    }
  }

  loginWithGoogle() async {
    GoogleSignIn _googleSignIn = GoogleSignIn(
      scopes: [
        'email',
      ],
    );

    final _signedIn = await _googleSignIn.isSignedIn();

    if (_signedIn) {
      _googleSignIn.signOut();
    }
    // _googleSignIn.signInSilently();
    try {
      final _account = await _googleSignIn.signIn();
      if (_account == null) return;
      final _auth = await _account.authentication;

      final _token = TokenModel(
        socialId: _account.id,
        token: _auth.accessToken ?? '',
        type: type,
      );

      final _user = UserModel.fromJson(JSON.nil);
      _user.firstName = _account.displayName == null
          ? ''
          : _account.displayName!.split(' ').first;
      _user.lastName = _account.displayName == null
          ? ''
          : _account.displayName!.split(' ').last;
      _user.email = _account.email;
      _user.imgUrl = _account.photoUrl == null ? '' : _account.photoUrl!;

      setToken(_token, _user);
    } catch (error) {
      print(error);
      showErrorSubjc.add(error.toString());
    }
  }
}
