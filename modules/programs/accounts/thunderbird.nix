{
  enable,
  pkgs,
  x,
}:

{
  programs = {
    mbsync = {
      inherit enable;
    };
    msmtp = {
      inherit enable;
    };
    mu = {
      inherit enable;
    };
    neomutt = {
      inherit enable;
      vimKeys = true;
      sort = "date-received";
      checkStatsInterval = 60;
      sidebar = {
        enable = true;
        shortPath = true;
        width = 25;
      };
    };
    thunderbird = {
      inherit enable;
      package = pkgs.thunderbird.override {
        extraPolicies = {
          DisableTelemetry = true;
          DisableThunderbirdStudies = true;
        };
      };
      profiles = {
        personal = {
          isDefault = true;
          withExternalGnupg = true;
          settings = import ./settings.nix;
          userChrome = import ./userChrome.nix { inherit x; };
          userContent = import ./userContent.nix { inherit x; };
        };
      };
    };
  };
}
