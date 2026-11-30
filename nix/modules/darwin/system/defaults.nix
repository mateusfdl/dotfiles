{ ... }:
{
  system.defaults = {
    NSGlobalDomain = {
      KeyRepeat = 2;
      InitialKeyRepeat = 15;
      NSAutomaticCapitalizationEnabled = true;
      NSAutomaticPeriodSubstitutionEnabled = true;

      "com.apple.trackpad.scaling" = 2.0;
      "com.apple.trackpad.forceClick" = true;
      "com.apple.swipescrolldirection" = true;
      AppleEnableSwipeNavigateWithScrolls = false;

      AppleInterfaceStyle = "Dark";
      AppleShowAllExtensions = true;
      AppleShowScrollBars = "WhenScrolling";
      NSTableViewDefaultSizeMode = 1;
    };

    trackpad = {
      Clicking = false;
      Dragging = false;
      DragLock = false;
      TrackpadRightClick = true;
      TrackpadCornerSecondaryClick = 0;
      TrackpadThreeFingerDrag = true;
      TrackpadThreeFingerTapGesture = 0;
      TrackpadThreeFingerHorizSwipeGesture = 0;
      TrackpadThreeFingerVertSwipeGesture = 0;
      TrackpadFourFingerHorizSwipeGesture = 2;
      TrackpadFourFingerVertSwipeGesture = 2;
      TrackpadFourFingerPinchGesture = 2;
      TrackpadTwoFingerDoubleTapGesture = true;
      TrackpadTwoFingerFromRightEdgeSwipeGesture = 3;
      TrackpadPinch = true;
      TrackpadRotate = true;
      FirstClickThreshold = 1;
      SecondClickThreshold = 1;
    };

    dock = {
      tilesize = 40;
      largesize = 59;
      magnification = true;
      wvous-br-corner = 14;
    };

    finder = {
      ShowPathbar = true;
      ShowStatusBar = true;
      FXPreferredViewStyle = "icnv";
      FXDefaultSearchScope = "SCcf";
      FXEnableExtensionChangeWarning = false;
      NewWindowTarget = "Recents";
      ShowExternalHardDrivesOnDesktop = true;
      ShowRemovableMediaOnDesktop = true;
    };

    WindowManager = {
      GloballyEnabled = false;
      EnableTiledWindowMargins = false;
    };

    CustomUserPreferences = {
      "com.apple.AppleMultitouchTrackpad".TrackpadFiveFingerPinchGesture = 2;
      "com.apple.driver.AppleBluetoothMultitouch.trackpad".TrackpadFiveFingerPinchGesture = 2;

      "com.apple.desktopservices" = {
        DSDontWriteNetworkStores = true;
        DSDontWriteUSBStores = true;
      };
    };
  };
}
