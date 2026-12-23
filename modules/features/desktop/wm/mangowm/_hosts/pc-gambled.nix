{...}:
{
  wayland.windowManager.mango.settings = {
    exec_once = [
      "spotify"
      "beeper"
      "discord"
      # "steam"
      "systemctl --user restart sunshine"
    ];
    monitor_rule = [
      "name:DP-3,width:3440,height:1440,refresh:180,x:0,y:0,vrr:0"
    ];
    bind = [
      "SUPER+SHIFT,d,spawn,display-device -d pc-gambled"
    ];

    tag_rule = [
      "id:1,scroller_default_proportion:0.5"
      "id:2,scroller_default_proportion:0.33"
      "id:7,scroller_default_proportion:0.33"
      "id:8,scroller_default_proportion:0.5"
      "id:9,scroller_default_proportion:0.5"
    ];
  };
}
