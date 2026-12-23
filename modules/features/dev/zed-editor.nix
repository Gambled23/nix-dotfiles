{ self, inputs, ... }: {
  flake.homeModules.zed-editor = { pkgs, ... }: {
    programs.zed-editor = {
      enable = true;
      enableMcpIntegration = true;
      defaultEditor = false;
      mutableUserDebug = true;
      mutableUserKeymaps = true;
      mutableUserSettings = true;
      mutableUserTasks = true;

      extensions = [
        "nix"
        "html"
      ];

      userKeymaps = [
        {
          context = "Workspace";
          bindings = {
            ctrl-shift-t = "workspace::NewTerminal";
          };
        }
      ];

      userSettings = {
        markdown_preview = {
          font_size = 17;
        };
        agent_buffer_font_size = 17;
        agent_ui_font_size = 18;
        edit_predictions = {
          provider = "copilot";
        };
        project_panel = {
          dock = "left";
        };
        outline_panel = {
          dock = "right";
        };
        collaboration_panel = {
          dock = "left";
        };
        git_panel = {
          dock = "left";
        };
        language_models = {
          ollama = {
            api_url = "http://10.243.2:11434";
          };
        };
        agent_servers = {
          github-copilot-cli = {
            type = "registry";
          };
          opencode = {
            type = "registry";
          };
        };
        agent = {
          tool_permissions = {
            tools = {
              create_directory = {
                default = "allow";
              };
            };
          };
          profiles = {
            agent = {
              default_model = {
                provider = "ollama";
                model = "qwen2.5-coder:7b";
                enable_thinking = false;
              };
              name = "Agent";
              tools = {
                terminal = true;
                update_plan = true;
                spawn_agent = true;
                save_file = true;
                restore_file_from_disk = true;
                read_file = true;
                open = true;
                now = true;
                move_path = true;
                list_directory = true;
                grep = true;
                find_path = true;
                edit_file = true;
                fetch = true;
                diagnostics = true;
                delete_path = true;
                copy_path = true;
                create_directory = true;
              };
              enable_all_context_servers = false;
              context_servers = {};
            };
          };
          default_profile = "agent";
          dock = "right";
          default_model = {
            provider = "ollama";
            model = "qwen3.5:9b";
            enable_thinking = true;
          };
          favorite_models = [];
          play_sound_when_agent_done = "always";
          model_parameters = [];
        };
        disable_ai = false;
        theme = "Noctalia Dark Transparent";
        vim = {
          cursor_shape = {
            normal = "block";
          };
          use_smartcase_find = true;
          toggle_relative_line_numbers = true;
        };
        session = {
          trust_all_worktrees = true;
        };
        vim_mode = true;
        base_keymap = "VSCode";
        icon_theme = {
          mode = "system";
          light = "Zed (Default)";
          dark = "Zed (Default)";
        };
        ui_font_size = 16.0;
        buffer_font_size = 16.0;
      };
    };
  };
}
