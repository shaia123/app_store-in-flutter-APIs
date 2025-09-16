import 'dart:async';
import 'package:complete_advanced_flutter/domain/usecase/login_usecase.dart';
import 'package:complete_advanced_flutter/presentation/base/base_view_model.dart';
import 'package:complete_advanced_flutter/presentation/common/freezed_data_classes.dart';
import 'package:complete_advanced_flutter/presentation/common/state_renderer/state_render_impl.dart';
import 'package:complete_advanced_flutter/presentation/common/state_renderer/state_renderer.dart';

class LoginViewModel extends BaseViewModel
    implements LoginViewModelInputs, LoginViewModelOutputs {
  final StreamController _userNameStreamController =
      StreamController<String>.broadcast();
  final StreamController _passwordStreamController =
      StreamController<String>.broadcast();
  final StreamController _isAllInputValidStreamController =
      StreamController<void>.broadcast();

  StreamController isUserLoggedInSuccessFullyStreamController =
      StreamController<bool>();

  var loginObject = LoginObject("", "");

  final LoginUsecase _loginUsecase;

  LoginViewModel(this._loginUsecase);

  // Inputs
  @override
  void dispose() {
    _userNameStreamController.close();
    _isAllInputValidStreamController.close();
    _passwordStreamController.close();
    isUserLoggedInSuccessFullyStreamController.close();
  }

  @override
  void start() {
    // view tells state renderer please the show content of screen
    inputState.add(ContentState());
  }

  @override
  Sink get inputPassWord => _passwordStreamController.sink;

  @override
  Sink get inputUserName => _userNameStreamController.sink;

  @override
  Sink get inputIsAllInputValid => _isAllInputValidStreamController.sink;

  @override
  login() async {
    inputState.add(LoadingState(
      stateRendererType: StateRendererType.POPUP_LOADING_STATE,
    ));
    (await _loginUsecase.execute(
            LoginUsecaseInput(loginObject.userName, loginObject.password)))
        .fold(
            (failure) => {
                  // left -> (failure)
                  inputState.add(ErrorState(
                      StateRendererType.POPUP_ERROR_STATE, failure.message)),
                }, (data) {
      // right -> success (data)
      inputState.add(ContentState());

      // navigate to main screen after the login
      isUserLoggedInSuccessFullyStreamController.add(true);
    });
  }

  @override
  setPassWord(String passWord) {
    //setPassword
    inputPassWord.add(passWord);
    loginObject = loginObject.copyWith(
      password: passWord,
    ); // data class operation same as kotlin
    _validate();
  }

  @override
  setUserName(String userName) {
    inputUserName.add(userName);
    loginObject = loginObject.copyWith(
      userName: userName,
    ); // data class operation same as kotlin
    _validate();
  }

  // Outputs
  @override
  Stream<bool> get outputIsPassWordValid =>
      _passwordStreamController.stream.map(
        (password) => _isPasswordValid(password),
      );

  @override
  Stream<bool> get outputIsUserNameValid =>
      _userNameStreamController.stream.map(
        (userName) => _isUserNameValid(userName),
      );

  @override
  Stream<bool> get outputIsAllInputValid =>
      _isAllInputValidStreamController.stream.map((_) =>
          _isAllInputsValid(loginObject.userName) &&
          _isPasswordValid(loginObject.password));

  // private functions
  _validate() {
    inputIsAllInputValid.add(null);
  }

  bool _isPasswordValid(String password) {
    return password.isNotEmpty;
  }

  bool _isUserNameValid(String userName) {
    return userName.isNotEmpty;
  }

  bool _isAllInputsValid(String userName) {
    return _isPasswordValid(loginObject.password) &&
        _isUserNameValid(loginObject.userName);
  }
}

abstract class LoginViewModelInputs {
  // thrree functions for actions
  setUserName(String userName);
  setPassWord(String passWord);
  login();
  // two sinks for streams
  Sink get inputUserName;

  Sink get inputPassWord;

  Sink get inputIsAllInputValid;
}

abstract class LoginViewModelOutputs {
  Stream<bool> get outputIsUserNameValid;

  Stream<bool> get outputIsPassWordValid;

  Stream<bool> get outputIsAllInputValid;
}
