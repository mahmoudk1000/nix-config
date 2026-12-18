{ enable, config }:
{
  programs.rbw = {
    inherit enable;
    settings = {
      email = "mahmoudk1000@gmail.com";
      pinentry = config.services.gpg-agent.pinentry.package;
      lock_timeout = 600;
    };
  };
}
