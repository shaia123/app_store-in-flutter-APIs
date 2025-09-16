import 'dart:async';

import 'package:complete_advanced_flutter/presentation/common/state_renderer/state_render_impl.dart';
import 'package:rxdart/rxdart.dart';

abstract class BaseViewModel extends BaseViewModelInputs
    implements BaseViewModelOutputs {
  final StreamController _inputStateStreamController =
      BehaviorSubject<FlowState>();

  @override
  Sink get inputState => _inputStateStreamController.sink;

  @override
  Stream<FlowState> get outputState =>
      _inputStateStreamController.stream.map((flowState) => flowState);

  @override
  void dispose() {
    _inputStateStreamController.close();
  }
  // shared variables and functions that will be used through any view models
}

abstract class BaseViewModelInputs {
  void start(); // will be called while initialized  of view model.
  void dispose(); // will be called  when the view model is disposed

  Sink get inputState; // used to add state to the stream
}

abstract class BaseViewModelOutputs {
  Stream<FlowState> get outputState; // used to listen to the state changes
}
