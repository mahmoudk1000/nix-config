{
  enable,
  inputs,
  pkgs,
  x,
}:

{
  programs.spicetify =
    let
      stripHexPrefix = color: builtins.substring 1 6 color;
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.system};
    in
    {
      inherit enable;
      windowManagerPatch = true;
      themes = spicePkgs.themes.text;
      enabledExtensions = with spicePkgs.extensions; [
        shuffle
        history
        fullAppDisplay
        hidePodcasts
        seekSong
        adblock
      ];
      enabledCustomApps = with spicePkgs.apps; [
        newReleases
        lyricsPlus
        ncsVisualizer
      ];
      colorScheme = "custom";
      customColorScheme = {
        accent = stripHexPrefix x.base02;
        accent-active = stripHexPrefix x.base06;
        accent-inactive = stripHexPrefix x.base02;
        banner = stripHexPrefix x.base06;
        border-active = stripHexPrefix x.base06;
        border-inactive = stripHexPrefix x.base02;
        header = stripHexPrefix x.base02;
        highlight = stripHexPrefix x.base02;
        main = stripHexPrefix x.base00;
        notification = stripHexPrefix x.base0A;
        notification-error = stripHexPrefix x.base03;
        subtext = stripHexPrefix x.base0F;
        text = stripHexPrefix x.base0F;
      };
    };

  xdg.desktopEntries = {
    spotify = {
      name = "Spotify";
      type = "Application";
      icon = "spotify";
      exec = "spotify";
      terminal = false;
      genericName = "Music Player";
      categories = [
        "Audio"
        "Music"
        "Player"
        "AudioVideo"
      ];
    };
  };
}
