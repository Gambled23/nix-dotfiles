{
  lib,
  fetchFromGitHub,
  buildHomeAssistantComponent,
}:

buildHomeAssistantComponent rec {
  owner = "yangqian";
  domain = "cozylife";
  version = "1.0.2";

  src = fetchFromGitHub {
    owner = "yangqian";
    repo = "hass-cozylife";
    tag = "v${version}";
    hash = "sha256-iw5KkjfAswmpbNtFDjQEpWfuAB1K0l6vWfXlrQrt1mE=";
  };

  meta = {
    changelog = "https://github.com/yangqian/hass-cozylife/releases/tag/${src.tag}";
    homepage = "https://github.com/yangqian/hass-cozylife";
    description = "Home Assistant custom integration for controlling CozyLife smart lights and switches over the local network";
    maintainers = with lib.maintainers; [
      gambled23
    ];
    license = lib.licenses.mit;
  };
}