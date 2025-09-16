import 'dart:async';
import 'package:complete_advanced_flutter/domain/model/model.dart';
import 'package:complete_advanced_flutter/presentation/base/base_view_model.dart';
import 'package:complete_advanced_flutter/presentation/resources/assets_manager.dart';
import 'package:complete_advanced_flutter/presentation/resources/strings_manager.dart';

class OnBoardingViewModel extends BaseViewModel
    implements OnBoardingViewModelInputs, OnBoardingViewModelOutputs {
  // stream controllers
  final StreamController _streamController =
      StreamController<SliderViewObject>();

  late final List<SilderObject> _list;
  int _currentIndex = 0;

  // inputs
  @override
  void dispose() {
    _streamController.close();
  }

  @override
  void start() {
    _list = _getSliderData();
    // send this slider data to our view
    _postDataToView();
  }

  @override
  int goNext() {
int nextIndex = _currentIndex++; // +1
    if (nextIndex >= _list.length) {
      _currentIndex = 0; // infinite loop to go to first item inside the slider
    }
    return _currentIndex;
    }

  @override
  int goPrevious() {
    int previousIndex = _currentIndex--; // -1
    if (previousIndex == -1) {
      _currentIndex =
          _list.length - 1; // infinite loop to go to the length of slider list
    }
    _postDataToView();

    return _currentIndex;
  }

  @override
  void onPageChanged(int index) {
    _currentIndex = index;
    _postDataToView();
    }

  @override
  Sink get inputSliderViewObject => _streamController.sink;

  // outputs
  @override
  Stream<SliderViewObject> get outputSliderViewObject =>
      _streamController.stream.map((slideViewObject) => slideViewObject);

  // private functions
  List<SilderObject> _getSliderData() => [
        SilderObject(ImageAssets.onBoardingLogo1, AppStrings.onBoardingTitle1,
            AppStrings.onBoardingSubTitle1),
        SilderObject(ImageAssets.onBoardingLogo2, AppStrings.onBoardingTitle2,
            AppStrings.onBoardingSubTitle2),
        SilderObject(ImageAssets.onBoardingLogo3, AppStrings.onBoardingTitle3,
            AppStrings.onBoardingSubTitle3),
        SilderObject(ImageAssets.onBoardingLogo4, AppStrings.onBoardingTitle4,
            AppStrings.onBoardingSubTitle4),
      ];

  _postDataToView() {
    inputSliderViewObject.add(SliderViewObject(
        _list[_currentIndex], _list.length, _currentIndex));
  }
}

// inputs mean the order that our view model will be reciev from our view
abstract class OnBoardingViewModelInputs {
  void goNext(); // when user clicks on right arrow or swipe left.
  void goPrevious(); // when user clicks on left arrow or swipe right.
  void onPageChanged(int index);

  Sink
      get inputSliderViewObject; // this is the way to add data to the stream... stream input
}

// outputs mean data or result that will be send from our view model to our view
abstract class OnBoardingViewModelOutputs {
  Stream<SliderViewObject> get outputSliderViewObject; // stream output>
}

class SliderViewObject {
  SilderObject sliderObject;
  int numOfSlides;
  int currentIndex;

  SliderViewObject(this.sliderObject, this.numOfSlides, this.currentIndex);
} // SilderObject