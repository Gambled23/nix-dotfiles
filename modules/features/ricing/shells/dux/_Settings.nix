{
  lockScreenWidgetInstances = [
    {
      config = {
        autoPosition = false;
        colorMode = "default";
        customColor = "#ffffff";
        displayPreferences = [
          "all"
        ];
        showAnalogNumbers = false;
        showAnalogSeconds = true;
        showDate = false;
        showDigitalSeconds = false;
        style = "expressive";
        syncPositionAcrossScreens = true;
        transparency = 0;
        twoTone = true;
        weight = 0;
      };
      enabled = true;
      id = "lock_clock";
      widgetType = "desktopClock";
    }
    {
      config = {
        colorMode = "default";
        customColor = "#ffffff";
        displayPreferences = [
          "all"
        ];
        format = "short";
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_date";
      widgetType = "lockDate";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        passwordVisibility = "always";
        profileVisibility = "always";
        style = "expressive";
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_auth";
      widgetType = "lockAuth";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        mode = 2;
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_notifications";
      widgetType = "lockNotifications";
    }
    {
      config = {
        background = false;
        displayPreferences = [
          "all"
        ];
        showMediaPlayer = true;
        showWeather = false;
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_status";
      widgetType = "lockStatus";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        shape = "round";
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_power";
      widgetType = "lockPower";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        shapeMode = "pill";
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lw_1793990625318_y89f0ozi3";
      name = "Material Weather";
      widgetType = "materialWeather";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lw_1797288407174_wslyxw4eo";
      name = "Activate Linux Watermark";
      widgetType = "activateLinux";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lw_1797288455383_sa375twe6";
      name = "Wired (Lain)";
      widgetType = "lainWidget";
    }
  ];
  greeterWidgetInstances = [
    {
      config = {
        autoPosition = false;
        colorMode = "default";
        customColor = "#ffffff";
        displayPreferences = [
          "all"
        ];
        showAnalogNumbers = false;
        showAnalogSeconds = true;
        showDate = false;
        showDigitalSeconds = false;
        style = "expressive";
        syncPositionAcrossScreens = true;
        transparency = 0;
        twoTone = true;
        weight = 0;
      };
      enabled = true;
      id = "lock_clock";
      widgetType = "desktopClock";
    }
    {
      config = {
        colorMode = "default";
        customColor = "#ffffff";
        displayPreferences = [
          "all"
        ];
        format = "short";
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_date";
      widgetType = "lockDate";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        passwordVisibility = "always";
        profileVisibility = "always";
        style = "expressive";
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_auth";
      widgetType = "lockAuth";
    }
    {
      config = {
        background = false;
        displayPreferences = [
          "all"
        ];
        showMediaPlayer = true;
        showWeather = false;
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_status";
      widgetType = "lockStatus";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        shape = "round";
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "lock_power";
      widgetType = "lockPower";
    }
    {
      config = {
        displayPreferences = [
          "all"
        ];
        syncPositionAcrossScreens = true;
      };
      enabled = true;
      id = "greeter_session";
      widgetType = "greeterSession";
    }
  ];
  displayNameMode = "system";
  currentThemeName = "dynamic";
  customThemeFile = "";
  registryThemeVariants = {
  
  };
  radiusStrength = 38;
  radiusMode = "scale";
  clockFormat = "24h";
  showSeconds = false;
  padHours12Hour = false;
  useFahrenheit = false;
  motionDuration = 1;
  enableRippleEffects = true;
  switchStateIcons = false;
  blurBorderEnabled = false;
  blurBorderColor = "outline";
  blurBorderCustomColor = "#ffffff";
  blurBorderOpacity = 0.35;
  wallpaperFillMode = "Fill";
  lockDateFormat = "ddd MMM d";
  greeterRememberLastSession = true;
  greeterRememberLastUser = true;
  greeterEnableFprint = false;
  greeterEnableU2f = false;
  useAutoLocation = false;
  weatherEnabled = true;
  fontFamily = "Google Sans Flex Medium";
  monoFontFamily = "Google Sans Code";
  displayFontFamily = "Google Sans Flex";
  fontWeight = 400;
  fontScale = 1;
  textRenderType = 0;
  lockScreenShowPowerActions = true;
  lockScreenShowProfileImage = true;
  lockScreenShowWeather = false;
  lockScreenFontFamily = "Google Sans Flex Thin";
  powerActionConfirm = true;
  powerActionHoldDuration = 0.5;
  powerMenuActions = [
    "reboot"
    "logout"
    "poweroff"
    "lock"
    "suspend"
    "restart"
  ];
  powerMenuDefaultAction = "logout";
  powerMenuGridLayout = false;
  dockConfigs = [
    {
      id = "dock";
      name = "Dock";
      enabled = true;
      screenPreferences = [
        "all"
      ];
      showOnLastDisplay = true;
      position = 1;
      mode = "compact";
      middleClickAction = "close";
      taskbarAlign = "center";
      widgetExpansion = "popout";
      iconSize = 42;
      spacing = 8;
      itemSpacing = 8;
      margin = 15;
      notch = false;
      bottomGap = 0;
      transparency = 0.6;
      followInterfaceStyle = false;
      autoHide = false;
      smartAutoHide = true;
      useOverlayLayer = false;
      editOnRightClick = false;
      showEditWidgetsInContextMenu = true;
      showOnFullscreen = false;
      openOnOverview = false;
      groupByApp = true;
      separatePinnedAndRunningApps = false;
      showRunningApps = true;
      restoreSpecialWorkspaceOnClick = false;
      isolateDisplays = true;
      indicatorStyle = "circle";
      borderEnabled = false;
      borderColor = "surfaceText";
      borderOpacity = 1;
      borderThickness = 1;
      launcherEnabled = true;
      launcherLogoMode = "os";
      launcherLogoCustomPath = "";
      launcherLogoColorOverride = "primary";
      launcherLogoSizeOffset = 0;
      launcherLogoBrightness = 0.5;
      launcherLogoContrast = 1;
      maxVisibleApps = 0;
      maxVisibleRunningApps = 0;
      showOverflowBadge = true;
      showTrash = true;
      trashFileManager = "default";
      trashCustomCommand = "yazi";
      magnification = false;
      magnificationScale = 130;
      magnificationProfile = "parabolic";
      magnificationExpand = false;
      order = [
      
      ];
      widgets = [
        {
          enabled = true;
          id = "dock_launcher";
          widgetId = "dockLauncher";
        }
        {
          enabled = true;
          id = "dock_apps";
          runningAppsCurrentWorkspace = false;
          widgetId = "appsDock";
        }
        {
          enabled = true;
          id = "dock_trash";
          widgetId = "dockTrash";
        }
      ];
    }
  ];
  currentThemeCategory = "dynamic";
  matugenScheme = "scheme-expressive";
  matugenSourceMode = "dominant";
  matugenSeedColor = "";
  matugenSpec = "2025";
  runUserMatugenTemplates = true;
  matugenTargetMonitor = "";
  popupTransparency = 0.8;
  dmsWindowsFloatingSeeded = [
    "mango"
  ];
  widgetBackgroundColor = "sch";
  widgetColorMode = "colorful";
  controlCenterTileColorMode = "primary";
  buttonColorMode = "primary";
  niriLayoutGapsOverride = (-1);
  niriLayoutRadiusOverride = (-1);
  niriLayoutBorderSize = (-1);
  hyprlandLayoutGapsOverride = (-1);
  hyprlandLayoutRadiusOverride = (-1);
  hyprlandLayoutBorderSize = (-1);
  mangoLayoutGapsOverride = (-1);
  mangoLayoutRadiusOverride = (-1);
  mangoLayoutBorderSize = (-1);
  windSpeedUnit = "kmh";
  springBounce = 2;
  motionEffect = 3;
  density = "comfortable";
  interfaceStyle = "expressive";
  m3ElevationEnabled = false;
  barElevationEnabled = false;
  blurEnabled = false;
  blurForegroundLayers = true;
  blurLayerOutlineOpacity = 0.12;
  blurredWallpaperLayer = false;
  blurWallpaperOnOverview = false;
  systemTrayIconTintMode = "primary";
  systemTrayIconTintSaturation = 25;
  systemTrayIconTintStrength = 50;
  controlCenterColumns = 12;
  controlCenterWidgets = [
    {
      background = true;
      col = 8.5;
      enabled = true;
      h = 1;
      id = "user";
      row = 0;
      w = 3.5;
    }
    {
      col = 0;
      enabled = true;
      h = 1;
      id = "volumeSlider";
      row = 0;
      w = 6;
    }
    {
      col = 0;
      deviceName = "software:HDMI-A-1";
      enabled = true;
      h = 1;
      id = "brightnessSlider";
      row = 1;
      w = 4;
    }
    {
      col = 0;
      enabled = true;
      h = 1;
      id = "wifi";
      row = 2;
      w = 3;
    }
    {
      col = 10;
      enabled = true;
      h = 1;
      id = "nightMode";
      row = 1;
      small = false;
      w = 1;
    }
    {
      col = 11;
      enabled = true;
      h = 1;
      id = "darkMode";
      row = 1;
      small = false;
      w = 1;
    }
    {
      col = 11;
      enabled = true;
      h = 1;
      id = "edit";
      row = 4;
      small = true;
      w = 1;
    }
    {
      col = 8.5;
      enabled = true;
      h = 1;
      id = "runningApps";
      row = 3;
      small = true;
      w = 3.5;
    }
    {
      col = 4;
      enabled = true;
      h = 1;
      id = "plugin_dankKDEConnect";
      row = 1;
      small = false;
      w = 3;
    }
    {
      col = 0;
      enabled = true;
      h = 1;
      id = "bluetooth";
      row = 3;
      w = 3;
    }
    {
      col = 5.5;
      enabled = true;
      h = 1;
      id = "audioOutput";
      row = 2;
      w = 2.5;
    }
    {
      col = 3;
      enabled = true;
      h = 1;
      id = "audioInput";
      row = 2;
      w = 2.5;
    }
    {
      col = 8;
      enabled = true;
      h = 1;
      id = "builtin_tailscale";
      row = 2;
      w = 2.5;
    }
    {
      col = 6;
      enabled = true;
      h = 1;
      id = "quickTiles";
      instanceId = "mwfgog93ximpwscgfzz";
      row = 0;
      w = 2.5;
    }
    {
      enabled = true;
      group = "mwfgog93ximpwscgfzz";
      h = 1;
      id = "settings";
      small = true;
      w = 1;
    }
    {
      enabled = true;
      group = "mwfgog93ximpwscgfzz";
      h = 1;
      id = "power";
      small = true;
      w = 1;
    }
    {
      enabled = true;
      group = "mwfgog93ximpwscgfzz";
      h = 1;
      id = "lock";
      small = true;
      w = 1;
    }
    {
      col = 10.5;
      enabled = true;
      h = 1;
      id = "doNotDisturb";
      row = 2;
      w = 1.5;
    }
    {
      col = 3;
      enabled = true;
      h = 1;
      id = "diskUsage";
      instanceId = "mww9uuuzrziu3ymvaaesbxw5hj4qj";
      mountPath = "/";
      row = 3;
      showMountPath = true;
      w = 3;
    }
    {
      col = 6;
      enabled = true;
      h = 1;
      id = "idleInhibitor";
      row = 3;
      small = false;
      w = 2.5;
    }
    {
      col = 7;
      enabled = true;
      h = 1;
      id = "builtin_cups";
      row = 1;
      w = 3;
    }
    {
      enabled = true;
      h = 1;
      id = "builtin_config_profiles";
      w = 3.5;
    }
    {
      enabled = true;
      h = 1;
      id = "screenshot";
      w = 3.5;
    }
  ];
  workspaceNameIcons = {
  
  };
  scrollTitleEnabled = true;
  audioVisualizerEnabled = true;
  audioWheelScrollAmount = 1;
  bluetoothMprisEnabled = false;
  appIdSubstitutions = [
    {
      pattern = "Spotify";
      replacement = "spotify";
      type = "exact";
    }
    {
      pattern = "beepertexts";
      replacement = "beeper";
      type = "exact";
    }
    {
      pattern = "home assistant desktop";
      replacement = "homeassistant-desktop";
      type = "exact";
    }
    {
      pattern = "com.transmissionbt.transmission";
      replacement = "transmission-gtk";
      type = "contains";
    }
    {
      pattern = "^steam_app_(\\d+)$";
      replacement = "steam_icon_$1";
      type = "regex";
    }
  ];
  centeringMode = "geometric";
  clockDateFormat = "d/M";
  browserPickerViewMode = "grid";
  appPickerViewMode = "grid";
  sortAppsAlphabetically = true;
  appLauncherGridColumns = 4;
  spotlightSectionViewModes = {
  
  };
  appDrawerSectionViewModes = {
  
  };
  niriOverviewOverlayEnabled = true;
  dankLauncherV2Size = "compact";
  dankLauncherV2BorderEnabled = false;
  dankLauncherV2BorderThickness = 2;
  dankLauncherV2BorderColor = "primary";
  dankLauncherV2ShowFooter = true;
  dankLauncherV2UnloadOnClose = false;
  launcherStyle = "island";
  avatarRing = "primary";
  dashTabPosition = "auto";
  dashTabsEvenlySpaced = true;
  dashTabs = [
    {
      enabled = true;
      id = "overview";
    }
    {
      enabled = true;
      id = "media";
    }
    {
      enabled = true;
      id = "notifications";
    }
    {
      enabled = true;
      id = "weather";
    }
    {
      enabled = true;
      id = "wellbeing";
    }
    {
      enabled = true;
      id = "wallpaper";
    }
    {
      enabled = true;
      id = "settings";
    }
    {
      enabled = true;
      id = "plugin_homeAssistantDash";
    }
    {
      enabled = false;
      id = "profiles";
    }
  ];
  dashCards = [
    {
      col = 3;
      h = 1;
      id = "clock";
      row = 0;
      w = 2;
    }
    {
      col = 5;
      h = 1;
      id = "weather";
      row = 0;
      w = 1;
    }
    {
      col = 0;
      h = 5;
      id = "notifications";
      row = 0;
      w = 3;
    }
    {
      col = 3;
      h = 3;
      id = "calendar";
      row = 2;
      w = 3;
    }
    {
      col = 4;
      h = 2;
      id = "media";
      row = 5;
      w = 2;
    }
    {
      col = 3;
      h = 1;
      id = "user";
      row = 1;
      w = 3;
    }
    {
      col = 2;
      h = 1;
      id = "battery";
      row = 5;
      w = 1;
    }
    {
      col = 0;
      config = {
        graphInterval = 300;
        layout = "tiles";
        metrics = [
          {
            device = "net";
            graph = true;
            on = true;
            vals = [
              "down"
              "up"
            ];
          }
        ];
        style = "icon";
      };
      h = 1;
      id = "sysmon";
      instanceId = "network-7";
      row = 5;
      w = 2;
    }
    {
      col = 3;
      config = {
        graphInterval = 300;
        layout = "tiles";
        metrics = [
          {
            device = "memory";
            graph = true;
            on = true;
            vals = [
              "used"
            ];
          }
        ];
        style = "icon";
      };
      h = 1;
      id = "sysmon";
      instanceId = "memory-8";
      row = 6;
      w = 1;
    }
    {
      col = 0;
      h = 1;
      id = "wellbeing";
      row = 6;
      w = 2;
    }
    {
      col = 3;
      config = {
        graphInterval = 300;
        layout = "tiles";
        metrics = [
          {
            device = "cpu";
            graph = true;
            on = true;
            vals = [
              "usage"
              "temp"
            ];
          }
        ];
        style = "icon";
      };
      h = 1;
      id = "sysmon";
      instanceId = "cpu-10";
      row = 5;
      w = 1;
    }
    {
      col = 2;
      config = {
        graphInterval = 300;
        layout = "tiles";
        metrics = [
          {
            device = "disk";
            graph = true;
            mount = "/";
            on = true;
            vals = [
              "space"
            ];
          }
        ];
        style = "icon";
      };
      h = 1;
      id = "sysmon";
      instanceId = "disk-11";
      row = 6;
      w = 1;
    }
    {
      col = 0;
      h = 1;
      id = "plugin_wellbeingInsights";
      row = 7;
      w = 2;
    }
  ];
  dashOptions = {
    battery.color = "theme";
    calendar.weekends = true;
    clock = {
      date = true;
      weight = 700;
    };
    media = {
      animatedArt = true;
      artStyle = "squircle";
      panelColumns = 5;
    };
    notifications = {
      panelColumns = 5;
      panelRows = 8;
    };
    wallpaper = {
      columns = 5;
      filename = false;
    };
    weather.widgets = [
      {
        city = false;
        col = 2;
        h = 2;
        id = "conditions";
        row = 0;
        tone = "primary";
        w = 2;
      }
      {
        col = 1;
        forecast = "chart";
        h = 2;
        id = "hourly";
        row = 4;
        w = 3;
      }
      {
        col = 0;
        graphics = true;
        h = 2;
        id = "uv";
        row = 6;
        tone = "";
        w = 1;
      }
      {
        col = 0;
        graphics = true;
        h = 2;
        id = "precipitation";
        row = 4;
        tone = "";
        w = 1;
      }
      {
        col = 1;
        h = 2;
        id = "sun";
        row = 0;
        tone = "";
        w = 1;
      }
      {
        col = 2;
        graphics = true;
        h = 2;
        id = "humidity";
        row = 6;
        tone = "";
        w = 1;
      }
      {
        col = 0;
        h = 2;
        id = "moon";
        row = 0;
        tone = "";
        w = 1;
      }
      {
        col = 1;
        graphics = true;
        h = 2;
        id = "wind";
        row = 6;
        tone = "";
        w = 1;
      }
      {
        col = 3;
        graphics = true;
        h = 2;
        id = "visibility";
        row = 6;
        tone = "";
        w = 1;
      }
      {
        col = 0;
        forecast = "chart";
        h = 2;
        id = "daily";
        row = 2;
        w = 4;
      }
    ];
    wellbeing = {
      panelColumns = 5;
      panelRows = 8;
    };
  };
  wellbeingEnabled = true;
  networkPreference = "auto";
  iconThemeDark = "System Default";
  iconThemePerMode = false;
  iconFolderRecolor = true;
  iconAppStyle = "color";
  iconFinish = "flat";
  iconFinishStrength = 30;
  iconTileColor = "app";
  iconColorSource = "score";
  cursorSettings = {
    dwl.cursorHideTimeout = 0;
    hyprland = {
      hideOnKeyPress = true;
      hideOnTouch = true;
      inactiveTimeout = 0;
    };
    niri = {
      hideAfterInactiveMs = 0;
      hideWhenTyping = false;
    };
    size = 24;
    theme = "System Default";
  };
  notepadUseMonospace = true;
  notepadFontFamily = "";
  notepadFontSize = 14;
  notepadShowLineNumbers = false;
  notepadTransparencyOverride = (-1);
  notepadLastCustomTransparency = 0.7;
  soundsEnabled = true;
  useSystemSoundTheme = false;
  soundLogin = true;
  soundNewNotification = true;
  soundVolumeChanged = true;
  soundPluggedIn = true;
  acMonitorTimeout = 0;
  acLockTimeout = 0;
  acSuspendTimeout = 0;
  acSuspendBehavior = 0;
  acProfileName = "";
  batteryMonitorTimeout = 0;
  batteryLockTimeout = 0;
  batterySuspendTimeout = 0;
  batterySuspendBehavior = 0;
  batteryProfileName = "";
  batteryChargeLimit = 100;
  batteryScaleToChargeLimit = false;
  batteryPopoutStyle = "line";
  batteryPopoutPowerStyle = "segments";
  lockBeforeSuspend = false;
  loginctlLockIntegration = true;
  fadeToLockEnabled = true;
  fadeToLockGracePeriod = 5;
  fadeToDpmsEnabled = true;
  fadeToDpmsGracePeriod = 5;
  launchPrefix = "";
  syncModeWithPortal = true;
  terminalsAlwaysDark = false;
  muxType = "herdr";
  runDmsMatugenTemplates = true;
  matugenTemplateGtk = true;
  matugenTemplateNiri = true;
  matugenTemplateHyprland = true;
  matugenTemplateMangowc = true;
  matugenTemplateQt5ct = true;
  matugenTemplateQt6ct = true;
  matugenTemplateFirefox = true;
  matugenTemplatePywalfox = true;
  matugenTemplateZenBrowser = true;
  matugenTemplateVesktop = true;
  matugenTemplateEquibop = true;
  matugenTemplateGhostty = true;
  matugenTemplateKitty = true;
  matugenTemplateFoot = true;
  matugenTemplateAlacritty = true;
  matugenTemplateNeovim = true;
  matugenTemplateWezterm = true;
  matugenTemplateDgop = true;
  matugenTemplateKcolorscheme = true;
  matugenTemplateVscode = true;
  matugenTemplateEmacs = true;
  matugenTemplateZed = true;
  notificationOverlayEnabled = true;
  notificationPopupShadowEnabled = true;
  notificationPopupPrivacyMode = false;
  modalDarkenBackground = true;
  lockScreenPowerOffMonitorsOnLock = false;
  lockAtStartup = false;
  enableFprint = false;
  maxFprintTries = 15;
  enableU2f = false;
  u2fMode = "or";
  lockPamExternallyManaged = true;
  lockScreenInactiveColor = "#000000";
  lockScreenBlurStrength = 80;
  lockScreenScrimOpacity = 30;
  lockScreenVideoEnabled = false;
  notificationTimeoutLow = 5000;
  notificationTimeoutNormal = 8000;
  notificationTimeoutCritical = 30000;
  notificationCompactMode = true;
  notificationShowTimeoutBar = false;
  notificationPopupPosition = (-1);
  notificationHistoryEnabled = true;
  notificationHistoryMaxCount = 50;
  notificationHistoryMaxAgeDays = 7;
  notificationHistorySaveLow = true;
  notificationHistorySaveNormal = true;
  notificationHistorySaveCritical = true;
  notificationRules = [
  
  ];
  notificationFocusedMonitor = true;
  osdAlwaysShowValue = true;
  osdPosition = 4;
  osdPositionOverrides = {
    audioOutput = 0;
    capsLock = 0;
    mediaPlayback = 2;
    numLock = 0;
    powerProfile = 0;
    workspace = 3;
  };
  osdVolumeEnabled = true;
  osdMediaVolumeEnabled = true;
  osdMediaPlaybackEnabled = true;
  osdBreakReminderEnabled = true;
  osdBrightnessEnabled = true;
  osdIdleInhibitorEnabled = true;
  osdDoNotDisturbEnabled = true;
  osdMicMuteEnabled = true;
  osdCapsLockEnabled = true;
  osdKeyboardLayoutEnabled = true;
  osdPowerProfileEnabled = true;
  osdAudioOutputEnabled = true;
  osdWorkspaceEnabled = true;
  customPowerActionLock = "";
  customPowerActionLogout = "";
  customPowerActionSuspend = "";
  customPowerActionHibernate = "";
  customPowerActionReboot = "";
  customPowerActionPowerOff = "";
  updaterUseCustomCommand = false;
  updaterCustomCommand = "";
  updaterTerminalAdditionalParams = "";
  screenPreferences.wallpaper = [
    "all"
  ];
  showOnLastDisplay = {
  
  };
  displayProfiles = {
  
  };
  displayProfileAutoSelect = true;
  displayShowDisconnected = false;
  displaySnapToEdge = true;
  connectedFrameBarStyleBackups = {
  
  };
  barConfigs = [
    {
      attachToScreenEdge = false;
      autoHide = false;
      autoHideDelay = 250;
      barInsetPadding = (-1);
      batteryColorMode = "lowcharging";
      borderColor = "surfaceText";
      borderEnabled = false;
      borderOpacity = 1;
      borderThickness = 1;
      bottomGap = 0;
      centerWidgets = [
        {
          audioScrollMode = "volume";
          enabled = true;
          id = "music";
          mediaAdaptiveWidthEnabled = true;
          mediaShowCoverArt = true;
          mediaShowLyrics = false;
          mediaSize = 1;
          mediaSmoothLyrics = false;
          mediaStyle = "controls";
        }
        {
          enabled = true;
          id = "privacyIndicator";
        }
      ];
      clickThrough = false;
      dot = false;
      enabled = true;
      followInterfaceStyle = false;
      fontScale = 1;
      gothCornerRadiusOverride = false;
      gothCornerRadiusValue = 64;
      gothCornersEnabled = true;
      hideOnLastDisplay = false;
      hoverPopouts = true;
      id = "default";
      innerPadding = 2;
      island = true;
      islandCompactThickness = 38;
      islandDashTabs = true;
      islandFloating = false;
      islandHighContrast = false;
      islandHomeClockDisplay = "both";
      islandHomeCompactTight = true;
      islandHomeLayout = [
        {
          enabled = true;
          id = "mangoWmLayoutManager";
        }
        {
          enabled = true;
          id = "weather";
        }
        {
          enabled = true;
          id = "clock";
        }
        {
          enabled = true;
          id = "privacy";
        }
        {
          enabled = true;
          id = "notifications";
        }
        {
          enabled = true;
          id = "clipboard";
        }
      ];
      islandHomeVolumeDisplay = "both";
      islandHoverCloseDelay = 170;
      islandHoverOpenDelay = 190;
      islandInteractionMode = "hybrid";
      islandMediaAutoSwitch = true;
      islandMediaClockVisible = true;
      islandMediaLyrics = false;
      islandNotch = true;
      islandNotificationBadgeClearOnOpen = true;
      islandNotificationExpand = true;
      islandOuterGap = 0;
      islandPalette = "default";
      islandPlacement = "free";
      islandReserveThickness = 32;
      islandRouteLauncher = "follow";
      islandSatelliteBackground = true;
      islandSatelliteFollowInterfaceStyle = true;
      islandSatelliteGap = 12;
      islandSatelliteGothCorners = true;
      islandSatellitePosition = "edges";
      islandSatellitesEnabled = true;
      islandUseOverlayLayer = false;
      leftWidgets = [
        {
          dwlShowAllTags = true;
          enabled = true;
          groupWorkspaceApps = true;
          id = "workspaceSwitcher";
          maxWorkspaceIcons = 3;
          reverseScrolling = false;
          showOccupiedWorkspacesOnly = false;
          showWorkspaceApps = true;
          showWorkspaceIndex = true;
          showWorkspaceName = false;
          showWorkspacePadding = false;
          workspaceAppIconSizeOffset = 0;
          workspaceColorMode = "default";
          workspaceDragReorder = true;
          workspaceFocusedBorderColor = "primary";
          workspaceFocusedBorderEnabled = false;
          workspaceFocusedBorderThickness = 2;
          workspaceFollowFocus = false;
          workspaceIndicatorStyle = "pills";
          workspaceOccupiedColorMode = "none";
          workspaceUnfocusedColorMode = "default";
          workspaceUrgentColorMode = "default";
        }
        {
          enabled = true;
          id = "separator";
        }
        {
          enabled = true;
          id = "systemMonitorPlus";
        }
      ];
      maximizeWidgetIcons = false;
      maximizeWidgetText = false;
      name = "Main Bar";
      noBackground = false;
      openOnOverview = false;
      popupGapsAuto = true;
      popupGapsManual = 4;
      position = 0;
      rightWidgets = [
        {
          enabled = true;
          id = "githubHeatmapPlus";
        }
        {
          enabled = true;
          id = "githubNotifier";
        }
        {
          enabled = true;
          id = "hiddenBar";
        }
        {
          enabled = true;
          id = "aiOverviewControl";
        }
        {
          enabled = true;
          id = "systemTray";
        }
        {
          enabled = true;
          id = "spacer";
          size = 5;
        }
        {
          enabled = true;
          id = "dankKDEConnect";
        }
        {
          batteryDevices = [
            {
              id = "system";
              lowOnly = false;
              on = true;
            }
          ];
          batteryDirection = "vertical";
          batterySeparator = "gap";
          batteryStyle = "icon";
          enabled = true;
          id = "battery";
          showBatteryPercentOnlyOnBattery = true;
          showBatteryPowerCharging = false;
          showBatteryPowerDischarging = false;
          showBatteryTime = true;
          showBatteryTimeOnlyOnBattery = true;
        }
        {
          enabled = true;
          id = "spacer";
          size = 5;
        }
        {
          enabled = true;
          id = "notificationButton";
        }
        {
          enabled = true;
          id = "volumeMixer";
        }
        {
          controlCenterGroupOrder = [
            "audio"
            "bluetooth"
            "network"
            "vpn"
            "microphone"
            "brightness"
            "battery"
            "printer"
            "screenSharing"
            "idleInhibitor"
            "doNotDisturb"
          ];
          enabled = true;
          id = "controlCenterButton";
          showAudioIcon = true;
          showAudioPercent = true;
          showBatteryIcon = false;
          showBluetoothIcon = true;
          showBrightnessIcon = false;
          showBrightnessPercent = false;
          showDoNotDisturbIcon = true;
          showIdleInhibitorIcon = true;
          showMicIcon = false;
          showMicPercent = false;
          showNetworkIcon = true;
          showPrinterIcon = false;
          showScreenSharingIcon = true;
          showVpnIcon = true;
        }
      ];
      screenPreferences = [
        "all"
      ];
      shadowIntensity = 0;
      showOnLastDisplay = false;
      spacing = 0;
      squareCorners = true;
      transparency = 0.6;
      visible = true;
      widgetFollowInterfaceStyle = true;
      widgetOutlineColor = "primary";
      widgetOutlineEnabled = true;
      widgetOutlineOpacity = 0.2;
      widgetOutlineThickness = 1;
      widgetPadding = 8;
      widgetStyle = "segments";
      widgetTransparency = 1;
    }
    {
      attachToScreenEdge = false;
      autoHide = false;
      autoHideDelay = 250;
      barInsetPadding = (-1);
      borderColor = "surfaceText";
      borderEnabled = false;
      borderOpacity = 1;
      borderThickness = 1;
      bottomGap = 0;
      centerWidgets = [
        {
          audioScrollMode = "volume";
          enabled = true;
          id = "music";
          mediaAdaptiveWidthEnabled = true;
          mediaShowCoverArt = true;
          mediaShowLyrics = false;
          mediaSize = 1;
          mediaSmoothLyrics = false;
          mediaStyle = "controls";
        }
        {
          enabled = true;
          id = "privacyIndicator";
        }
      ];
      clickThrough = false;
      dot = true;
      enabled = false;
      followInterfaceStyle = false;
      fontScale = 1;
      gothCornerRadiusOverride = false;
      gothCornerRadiusValue = 64;
      gothCornersEnabled = true;
      hideOnLastDisplay = false;
      hoverPopouts = true;
      id = "dot1796921170180";
      innerPadding = 2;
      island = false;
      islandCompactThickness = 38;
      islandDashTabs = true;
      islandFloating = false;
      islandFreeIconMode = "os";
      islandHighContrast = false;
      islandHomeClockDisplay = "both";
      islandHomeCompactTight = true;
      islandHomeLayout = [
        {
          enabled = true;
          id = "volume";
        }
        {
          enabled = true;
          id = "clock";
        }
        {
          enabled = true;
          id = "privacy";
        }
        {
          enabled = true;
          id = "notifications";
        }
        {
          enabled = false;
          id = "media";
        }
        {
          enabled = false;
          id = "workspaces";
        }
        {
          enabled = false;
          id = "status";
        }
        {
          enabled = true;
          id = "weather";
        }
        {
          enabled = false;
          id = "brightness";
        }
        {
          enabled = false;
          id = "tray";
        }
        {
          enabled = false;
          id = "keyboardLayout";
        }
      ];
      islandHomeVolumeDisplay = "both";
      islandHoverCloseDelay = 170;
      islandHoverOpenDelay = 190;
      islandInteractionMode = "hybrid";
      islandMediaAutoSwitch = true;
      islandMediaClockVisible = true;
      islandMediaLyrics = false;
      islandNotch = true;
      islandNotificationBadgeClearOnOpen = true;
      islandNotificationExpand = true;
      islandOuterGap = 0;
      islandPalette = "default";
      islandPlacement = "free";
      islandReserveThickness = 32;
      islandRoutePowerMenu = "follow";
      islandSatelliteBackground = true;
      islandSatelliteFollowInterfaceStyle = true;
      islandSatelliteGap = 12;
      islandSatelliteGothCorners = true;
      islandSatellitePosition = "edges";
      islandSatellitesEnabled = true;
      islandUseOverlayLayer = false;
      leftWidgets = [
        {
          dwlShowAllTags = true;
          enabled = true;
          groupWorkspaceApps = true;
          id = "workspaceSwitcher";
          maxWorkspaceIcons = 3;
          reverseScrolling = false;
          showOccupiedWorkspacesOnly = false;
          showWorkspaceApps = true;
          showWorkspaceIndex = true;
          showWorkspaceName = false;
          showWorkspacePadding = false;
          workspaceAppIconSizeOffset = 0;
          workspaceColorMode = "default";
          workspaceDragReorder = true;
          workspaceFocusedBorderColor = "primary";
          workspaceFocusedBorderEnabled = false;
          workspaceFocusedBorderThickness = 2;
          workspaceFollowFocus = false;
          workspaceIndicatorStyle = "pills";
          workspaceOccupiedColorMode = "none";
          workspaceUnfocusedColorMode = "default";
          workspaceUrgentColorMode = "default";
        }
        {
          enabled = true;
          id = "separator";
        }
        {
          enabled = true;
          id = "mangoWmLayoutManager";
        }
        {
          enabled = true;
          id = "hiddenBar";
        }
        {
          enabled = true;
          id = "systemMonitorPlus";
        }
      ];
      maximizeWidgetIcons = false;
      maximizeWidgetText = false;
      name = "Dot";
      noBackground = false;
      openOnOverview = false;
      popupGapsAuto = true;
      popupGapsManual = 4;
      position = 0;
      rightWidgets = [
        {
          enabled = true;
          id = "githubHeatmapPlus";
        }
        {
          enabled = true;
          id = "githubInbox";
        }
        {
          enabled = true;
          id = "githubNotifier";
        }
        {
          enabled = true;
          id = "hiddenBar";
        }
        {
          enabled = true;
          id = "systemTray";
        }
        {
          enabled = true;
          id = "spacer";
          size = 5;
        }
        {
          enabled = true;
          id = "dankKDEConnect";
        }
        {
          enabled = true;
          id = "battery";
        }
        {
          enabled = true;
          id = "spacer";
          size = 5;
        }
        {
          enabled = true;
          id = "notificationButton";
        }
        {
          enabled = true;
          id = "volumeMixer";
        }
        {
          controlCenterGroupOrder = [
            "audio"
            "bluetooth"
            "network"
            "vpn"
            "microphone"
            "brightness"
            "battery"
            "printer"
            "screenSharing"
            "idleInhibitor"
            "doNotDisturb"
          ];
          enabled = true;
          id = "controlCenterButton";
          showAudioIcon = true;
          showAudioPercent = true;
          showBatteryIcon = false;
          showBluetoothIcon = true;
          showBrightnessIcon = false;
          showBrightnessPercent = false;
          showDoNotDisturbIcon = true;
          showIdleInhibitorIcon = true;
          showMicIcon = false;
          showMicPercent = false;
          showNetworkIcon = true;
          showPrinterIcon = false;
          showScreenSharingIcon = true;
          showVpnIcon = true;
        }
      ];
      screenPreferences = [
        "all"
      ];
      shadowIntensity = 0;
      showOnLastDisplay = true;
      spacing = 0;
      squareCorners = true;
      transparency = 0.6;
      visible = true;
      widgetFollowInterfaceStyle = true;
      widgetOutlineColor = "primary";
      widgetOutlineEnabled = true;
      widgetOutlineOpacity = 0.2;
      widgetOutlineThickness = 1;
      widgetPadding = 8;
      widgetStyle = "segments";
      widgetTransparency = 1;
    }
  ];
  desktopWidgetInstances = [
    {
      config = {
        barOrientation = "vertical";
        colorMode = "primary";
        customColor = "#ffffff";
        displayPreferences = [
          {
            model = "0x1618";
            name = "eDP-1";
          }
        ];
        graphInterval = 60;
        layout = "bars";
        metrics = [
          {
            device = "cpu";
            graph = true;
            on = true;
            vals = [
              "usage"
              "temp"
            ];
          }
          {
            device = "memory";
            graph = true;
            on = true;
            vals = [
              "used"
            ];
          }
          {
            device = "net";
            graph = true;
            on = true;
            vals = [
              "down"
              "up"
            ];
          }
          {
            device = "disk";
            graph = true;
            on = true;
            vals = [
              "read"
              "write"
              "space"
            ];
          }
        ];
        showHeader = true;
        showTopProcesses = true;
        style = "icon";
        topProcessCount = 3;
        topProcessSortBy = "cpu";
        transparency = 1;
      };
      enabled = true;
      group = null;
      id = "dw_1777310824911_teaguxvuv";
      name = "System Monitor";
      widgetType = "systemMonitor";
    }
    {
      config = {
        backgroundOpacity = 100;
        borderOpacity = 0;
        cookieRotation = true;
        displayPreferences = [
          {
            model = "Unknown";
            modelIndex = 0;
            name = "eDP-1";
          }
        ];
        filterDuplicates = true;
        lyricAlignment = "center";
        preferredPlayer = "auto";
        showLyrics = false;
        showVisualizer = true;
      };
      enabled = true;
      id = "dw_1794418999125_3nrzsnedr";
      name = "Material Player & Lyrics";
      widgetType = "materialPlayer";
    }
    {
      config = {
        animInterval = 500;
        animateWeather = true;
        displayPreferences = [
        
        ];
        showWeather = true;
        themeVersion = "dynamic";
        todMode = "game";
        widgetOpacity = 100;
      };
      enabled = true;
      id = "dw_1794948606276_1kz9o4hzj";
      name = "Persona 5 Calendar";
      widgetType = "persona5Calendar";
    }
    {
      config = {
        aiEnabled = false;
        backgroundOpacity = 100;
        displayPreferences = [
          {
            model = "Unknown";
            name = "HDMI-A-1";
          }
        ];
        enableBorder = false;
        feeds = [
          {
            addedAt = 1795544710491;
            enabled = true;
            intervalMinutes = 0;
            name = "MangoWM";
            url = "https://github.com/mangowm/mango/releases.atom";
          }
          {
            addedAt = 1795544749405;
            enabled = true;
            intervalMinutes = 0;
            name = "Noctalia";
            url = "https://github.com/noctalia-dev/noctalia/releases.atom";
          }
          {
            addedAt = 1795545308760;
            enabled = true;
            intervalMinutes = 0;
            name = "Nuvio Desktop";
            url = "https://github.com/NuvioMedia/NuvioDesktop/releases.atom";
          }
        ];
        rankingEnabled = false;
      };
      enabled = true;
      id = "dw_1795544587584_m7azxwd7n";
      name = "Dank RSS Widget";
      widgetType = "dankRssWidget";
    }
    {
      config = {
        accentColorSource = "primary";
        backgroundOpacity = 80;
        displayPreferences = [
          "all"
        ];
        style = "digital";
        themeMode = "dark";
      };
      enabled = true;
      id = "dw_1797877022760_q6tbt2a1r";
      name = "Nothing Clock";
      widgetType = "nothingClock";
    }
    {
      id = "dw_1798586010931_jyvpzkscu";
      widgetType = "appleNotes";
      name = "Apple Notes";
      enabled = true;
      config.displayPreferences = [
        {
          name = "eDP-1";
          model = "Unknown";
          modelIndex = 0;
        }
      ];
    }
    {
      id = "dw_1798586022153_6k851dyg2";
      widgetType = "appleWeather";
      name = "Apple Weather";
      enabled = true;
      config = {
        displayPreferences = [
          {
            name = "eDP-1";
            model = "Unknown";
            modelIndex = 0;
          }
        ];
        cardStyle = "frosted-dark";
        layout = "auto";
        showLocationArrow = true;
      };
    }
    {
      id = "dw_1798586030779_nc3w71tia";
      widgetType = "applePhotos";
      name = "Apple Photos";
      enabled = true;
      config = {
        displayPreferences = [
          {
            name = "eDP-1";
            model = "Unknown";
            modelIndex = 0;
          }
        ];
        showCaption = false;
        shuffle = true;
      };
    }
    {
      id = "dw_1798586042213_vvte6f02o";
      widgetType = "appleReminders";
      name = "Apple Reminders";
      enabled = true;
      config.displayPreferences = [
        {
          name = "eDP-1";
          model = "Unknown";
          modelIndex = 0;
        }
      ];
    }
  ];
  desktopWidgetGroups = [
  
  ];
  builtInPluginSettings = {
    dms_clipboard_search.trigger = "cb";
    dms_power.trigger = "pw";
    dms_qr_generator.trigger = "qrg";
    dms_settings_search.trigger = "?";
  };
  clipboardClickToPaste = false;
  clipboardEnterToPaste = false;
  launcherPluginVisibility = {
  
  };
  launcherPluginOrder = [
  
  ];
  frameEnabled = false;
  configVersion = 52;
}
