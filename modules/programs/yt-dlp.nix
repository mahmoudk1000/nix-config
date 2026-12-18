{ enable }:

{
  programs.yt-dlp = {
    inherit enable;
    settings = {
      embed-thumbnail = true;
      embed-subs = true;
      sub-langs = "en*,ar*";
    };
  };
}
