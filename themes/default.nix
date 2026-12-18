{
  pkgs,
  theme ? null,
}:

let
  themes = {
    blaulicht = import ./blaulicht.nix;
    blind = import ./blind.nix;
    bliss = import ./bliss.nix;
    bluewery = import ./bluewery.nix;
    coral = import ./coral.nix;
    crystal = import ./crystal.nix;
    benthic = import ./benthic.nix;
    darkgit = import ./darkgit.nix;
    fuji = import ./fuji.nix;
    iceberg = import ./iceberg.nix;
    idx = import ./idx.nix;
    jotai = import ./jotai.nix;
    kalt = import ./kalt.nix;
    kanagawa = import ./kanagawa.nix;
    late = import ./late.nix;
    melle = import ./melle.nix;
    mellow = import ./mellow.nix;
    midnight = import ./midnight.nix;
    momo = import ./momo.nix;
    mongo = import ./mongo.nix;
    mountain = import ./mountain.nix;
    night = import ./night.nix;
    oxo = import ./oxo.nix;
    poimandres = import ./poimandres.nix;
    rnvy = import ./rnvy.nix;
    rouge = import ./rouge.nix;
    seaul = import ./seaul.nix;
    techbase = import ./techbase.nix;
    tokyonight = import ./tokyonight.nix;
    uwu = import ./uwu.nix;
    winter = import ./winter.nix;
    yuro = import ./yuro.nix;
  };

  validThemes = builtins.attrNames themes;

  selected =
    if theme == null then
      throw "Error: No theme specified. Please choose one of the following themes: ${builtins.concatStringsSep ", " validThemes}"
    else if !(builtins.elem theme validThemes) then
      throw "Error: Invalid theme '${theme}'. Valid themes are: ${builtins.concatStringsSep ", " validThemes}"
    else
      builtins.getAttr theme themes;
in
selected
// {
  fontName = "Iosevka";
  fontTerm = "IosevkaTerm Nerd Font";
  fontPkg = pkgs.iosevka;
}
