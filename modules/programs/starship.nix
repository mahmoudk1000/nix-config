{ enable, x, ... }:

{
  programs.starship = {
    inherit enable;
    enableZshIntegration = true;
    settings = {
      scan_timeout = 100;
      add_newline = true;
      line_break = {
        disabled = false;
      };
      character = {
        success_symbol = "[⦂](bold fg:${x.base0B}) ";
        error_symbol = "[⦂\\(](bold fg:${x.base08}) ";
      };
      package = {
        disabled = true;
      };
      directory = {
        truncation_length = 5;
        truncate_to_repo = false;
        fish_style_pwd_dir_length = 2;
        format = "[ \$path ](\$style)[\$read_only](\$read_only_style)";
        repo_root_format = "[ \$before_root_path](\$style)[\$repo_root](\$repo_root_style)[\$path ](\$style)[\$read_only](\$read_only_style)";
        style = "fg:${x.base06}";
        read_only_style = "fg:${x.base08}";
        repo_root_style = "bold fg:${x.base0D}";
      };
      hostname = {
        disabled = false;
        ssh_only = true;
        trim_at = "-";
        style = "bold dimmed fg:${x.base0E}";
        format = "[󰇧 $hostname](\$style) in ";
      };
      cmd_duration = {
        disabled = false;
        style = "bold fg:${x.base0A}";
        format = "took [\$duration](\$style) ";
      };
      time = {
        disabled = true;
        format = "[\[ \$time \]](\$style) ";
        time_format = "%T";
        utc_time_offset = "+2";
        time_range = "00:00:00-24:00:00";
      };
      git_branch = {
        disabled = false;
        symbol = " ";
        style = "fg:${x.base01} bg:${x.base09}";
        format = "[[ ](fg:${x.base09})$symbol$branch[ ](fg:${x.base09})]($style)";
      };
      git_commit = {
        style = "fg:${x.base01} bg:${x.base0A}";
        commit_hash_length = 4;
        format = "[[ ](fg:${x.base09})#$hash[ ](fg:${x.base09})]($style)";
      };
      git_state = {
        style = "fg:${x.base01} bg:${x.base09}";
        rebase = "REBASING";
        merge = "MERGING";
        revert = "REVERTING";
        cherry_pick = "CHERRY-PICKING";
        bisect = "BISECTING";
        am = "AM";
        am_or_rebase = "AM/REBASE";
        format = "\([[ ](fg:${x.base09})$state($progress_current/$progress_total)[ ](fg:${x.base09})]($style)\)";
      };
      git_status = {
        style = "fg:${x.base01} bg:${x.base09}";
        stashed = " ⚑ \${count} ";
        ahead = " 󰜷 \${count} ";
        behind = " 󰜮 \${count} ";
        diverged = " 󰹹 \${ahead_count}\/\${behind_count} ";
        conflicted = "  \${count} ";
        deleted = "  \${count} ";
        renamed = "  \${count} ";
        modified = " 󰏫 \${count} ";
        staged = " 󰸞 \${count} ";
        untracked = "  \${count} ";
        format = "([[ ](fg:${x.base09})$stashed$staged$modified$renamed$untracked$deleted$conflicted$ahead_behind[ ](fg:${x.base09})]($style))";
      };
      nix_shell = {
        disabled = false;
        impure_msg = "[impure ](bold fg:${x.base08})";
        pure_msg = "[pure ](bold fg:${x.base0B})";
        symbol = "  ";
        heuristic = true;
        format = "via [$symbol$state(\($name\))]($style) ";
      };
      aws = {
        disabled = true;
      };
      gcloud = {
        disabled = true;
      };
      azure = {
        disabled = true;
      };
    };
  };
}
