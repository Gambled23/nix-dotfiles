{ pkgs, config, lib, ... }:
let
  scrcpy-desktop = "scrcpy-desktop";
  scrcpy-phone = "scrcpy-phone";
  terminal="${pkgs.kitty}/bin/kitty";
  modal_terminal="${pkgs.kitty}/bin/kitten quick-access-terminal";
  file_manager = "${terminal} --class yazi zsh -ic \"y; exec zsh\" ";
  menu = "vicinae toggle";
  web_browser = "google-chrome-stable";
  noctaliaEnabled = lib.attrByPath [ "programs" "noctalia" "enable" ] false config;
  dmsEnabled = lib.attrByPath [ "programs" "dank-material-shell" "enable" ] false config;
in
{
  wayland.windowManager.mango.settings = {
    focus_cross_monitor = 1;
    exchange_cross_monitor = 1;
    # Use lists for duplicate keys like bind and tagrule
    bind = [
      # Tags
      "SUPER,1,comboview,1"
      "SUPER,2,comboview,2"
      "SUPER,3,comboview,3"
      "SUPER,4,comboview,4"
      "SUPER,5,comboview,5"
      "SUPER,6,comboview,6"
      "SUPER,7,comboview,7"
      "SUPER,8,comboview,8"
      "SUPER,9,comboview,9"
      "SUPER,Tab,view,-1"
      "SUPER+SHIFT,1,tagsilent,1"
      "SUPER+SHIFT,2,tagsilent,2"
      "SUPER+SHIFT,3,tagsilent,3"
      "SUPER+SHIFT,4,tagsilent,4"
      "SUPER+SHIFT,5,tagsilent,5"
      "SUPER+SHIFT,6,tagsilent,6"
      "SUPER+SHIFT,7,tagsilent,7"
      "SUPER+SHIFT,8,tagsilent,8"
      "SUPER+SHIFT,9,tagsilent,9"

      "ALT,Tab,overcircle,next"

      # "SUPER,Escape,spawn,${terminal} --class btop -e btop"

      "SUPER,q,killclient"
      "SUPER+SHIFT,q,quit" # close mangowm
      "ALT,e,set_proportion,1.0"
      "ALT,x,switch_proportion_preset"
      "SUPER,e,spawn,${file_manager}"
      "SUPER+SHIFT,e,spawn,nautilus"
      "SUPER,r,spawn,${menu}"
      "SUPER+SHIFT,r,reload_config"
      "SUPER,o,spawn,moonlight stream 'el sunchine' 'dev-gambled'"
      "SUPER,p,spawn,${scrcpy-phone}"
      "SUPER+SHIFT,p,spawn,${scrcpy-desktop}"

      # Special tags
      "SUPER+SHIFT,s,tag_special_silent"
      "SUPER,s,toggle_special_tag"

      "SUPER,f,spawn,${web_browser}"
      "SUPER,g,spawn,${terminal} --class lazygit -e lazygit"
      "SUPER,Return,spawn,${modal_terminal}"
      "SUPER+SHIFT,Return,spawn,${terminal}"

      "SUPER,x,togglefloating"
      "SUPER,c,spawn,zeditor"
      "SUPER,v,spawn,${terminal} --class vim -e vim"
      "SUPER,b,spawn,flatpak run com.artemchep.keyguard"
      # "SUPER,b,spawn,bitwarden"
      "SUPER,n,spawn,${terminal} --class nix-rbd -e nh os switch"


      # Windows
      # Focus
      "SUPER,Up,focusdir,up"
      "SUPER,Down,focusdir,down"
      "SUPER,Left,focusdir,left"
      "SUPER,Right,focusdir,right"
      "SUPER,h,focusdir,left"
      "SUPER,j,focusdir,down"
      "SUPER,k,focusdir,up"
      "SUPER,l,focusdir,right"

      # Exchange
      "SUPER+SHIFT,Up,exchange_client,up"
      "SUPER+SHIFT,Down,exchange_client,down"
      "SUPER+SHIFT,Left,exchange_client,left"
      "SUPER+SHIFT,Right,exchange_client,right"
      "SUPER+SHIFT,h,exchange_client,left"
      "SUPER+SHIFT,j,exchange_client,down"
      "SUPER+SHIFT,k,exchange_client,up"
      "SUPER+SHIFT,l,exchange_client,right"

      # Move
      "SUPER+ALT,Up,movewin,+0,-50"
      "SUPER+ALT,Down,movewin,+0,+50"
      "SUPER+ALT,Left,movewin,-50,+0"
      "SUPER+ALT,Right,movewin,+50,+0"
      "SUPER+ALT,k,movewin,+0,-50"
      "SUPER+ALT,j,movewin,+0,+50"
      "SUPER+ALT,h,movewin,-50,+0"
      "SUPER+ALT,l,movewin,+50,+0"

      # Resize
      "SUPER+CTRL,Up,resizewin,+0,-50"
      "SUPER+CTRL,Down,resizewin,+0,+50"
      "SUPER+CTRL,Left,resizewin,-50,+0"
      "SUPER+CTRL,Right,resizewin,+50,+0"
      "SUPER+CTRL,k,resizewin,+0,-50"
      "SUPER+CTRL,j,resizewin,+0,+50"
      "SUPER+CTRL,h,resizewin,-50,+0"
      "SUPER+CTRL,l,resizewin,+50,+0"


      # "SUPER+SHIFT,h,scroller_stack,left"
      # "SUPER+SHIFT,j,scroller_stack,down"
      # "SUPER+SHIFT,k,scroller_stack,up"
      # "SUPER+SHIFT,l,scroller_stack,right"

      # Media
      "ALT,1,spawn,${pkgs.playerctl}/bin/playerctl previous"
      "ALT,2,spawn,${pkgs.playerctl}/bin/playerctl play-pause"
      "ALT,3,spawn,${pkgs.playerctl}/bin/playerctl next"

      "NONE,XF86AudioMute,spawn,${pkgs.playerctl}/bin/playerctl play-pause"
      # keyboard scrollwheel

      "SUPER,XF86AudioRaiseVolume,viewtoright_have_client"
      "SUPER,XF86AudioLowerVolume,viewtoleft_have_client"
      "ALT,XF86AudioRaiseVolume,spawn,${pkgs.playerctl}/bin/playerctl next"
      "ALT,XF86AudioLowerVolume,spawn,${pkgs.playerctl}/bin/playerctl previous"

      # Keymaps
      "ALT,c,setkeymode,resize"
      "ALT,v,setkeymode,vicinae"

      # Specific keybindings for shells
    ]
    ++ lib.optionals noctaliaEnabled [
      "ALT,0,spawn,noctalia msg volume-up 1"
      "ALT,9,spawn,noctalia msg volume-down 1"
      "ALT,8,spawn,noctalia msg volume-mute"
      "NONE,XF86AudioRaiseVolume,spawn,noctalia msg volume-up 1"
      "NONE,XF86AudioLowerVolume,spawn,noctalia msg volume-down 1"
      "NONE,XF86MonBrightnessUp,spawn,noctalia msg brightness-up"
      "NONE,XF86MonBrightnessDown,spawn,noctalia msg brightness-down"
      "none,Print,spawn,noctalia msg screenshot-region"
      "SUPER,z,spawn,noctalia msg panel-toggle ezequiel/mango_layouts:panel"
      "SUPER,m,spawn,noctalia msg session lock"
    ]
    ++ lib.optionals dmsEnabled [
      "ALT,0,spawn,dms ipc call audio increment 1"
      "ALT,9,spawn,dms ipc call audio decrement 1"
      "ALT,8,spawn,dms ipc call audio mute"
      "NONE,XF86AudioRaiseVolume,spawn,dms ipc call audio increment 1"
      "NONE,XF86AudioLowerVolume,spawn,dms ipc call audio decrement 1"
      "NONE,XF86MonBrightnessUp,spawn,dms ipc call brightness increment 1"
      "NONE,XF86MonBrightnessDown,spawn,dms ipc call brightness decrement 1"
      "none,Print,spawn,dms ipc call screenshotPlus capture"
      "SUPER,m,spawn,dms ipc call lock lock"
      "CTRL+ALT,Delete,spawn,dms ipc call powermenu toggle"
      "SUPER,Escape,spawn,dms ipc call processlist toggle"

    ];

    mousebind = [
      "SUPER,btn_left,moveresize,curmove"
      "SUPER,btn_right,moveresize,curresize"
    ];

    axisbind = [
      "SUPER,UP,viewtoleft_have_client"
      "SUPER,DOWN,viewtoright_have_client"
    ];

    gesturebind = [
      "none,left,3,focusdir,left"
      "none,right,3,focusdir,right"
      "none,up,3,focusdir,up"
      "none,down,3,focusdir,down"

      "SUPER,left,3,exchange_client,left"
      "SUPER,right,3,exchange_client,right"
      "SUPER,up,3,exchange_client,up"
      "SUPER,down,3,exchange_client,down"

      "none,left,4,viewtoleft,0"
      "none,right,4,viewtoright,0"
      "none,up,4,toggleoverview"
      "none,down,4,toggleoverview"

      "SUPER,left,4,focusmon,left"
      "SUPER,right,4,focusmon,right"
      "SUPER,up,4,view,-1"
      "SUPER,down,4,view,-1"
    ];

    # Keymodes (submaps) for modal keybindings
    key_mode = {
      resize = {
        bind = [
          "NONE,Escape,setkeymode,default"
          "NONE,z,moveresize,curmove"
          "NONE,x,moveresize,curresize"
        ];
      };
      vicinae = {
        bind = [
          "NONE,Escape,setkeymode,default"
          "SUPER,r,spawn,${menu}"
          "SUPER,p,spawn,vicinae vicinae://launch/@knoopx/vicinae-extension-nix-0/packages"
          "SUPER,o,spawn,vicinae vicinae://launch/@knoopx/vicinae-extension-nix-0/options"
          "SUPER,e,spawn,vicinae vicinae://launch/core/search-emojis"
          "SUPER,k,spawn,vicinae vicinae://launch/@leonkohli/vicinae-extension-process-manager-0/kill"
          "SUPER,z,spawn,vicinae vicinae://launch/@c4n4m1/vicinae-extension-zoxide-recent-directories-0/recent-directories"
        ];
      };
    };
  };
}
