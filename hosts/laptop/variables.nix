{
  config,
  lib,
  ...
}: {
  imports = [
    # Choose your theme here:
    ../../themes/gruvbox.nix
  ];

  config.var = {
    hostname = "nixos";
    username = "mohammed";
    configDirectory =
      "/home/"
      + config.var.username
      + "/.config/nixos";

     keyboardLayout = "us";

    location = "Muscat";
    timeZone = "Asia/Muscat"; 


    defaultLocale = "en_US.UTF-8";
    extraLocale = "ar_OM.UTF-8";

    git = {
      username = "Mohammed";
      email = "88824957+m7medVision@users.noreply.github.com";
    };

    autoUpgrade = false;
    autoGarbageCollector = true;
  };

  # Let this here
  options = {
    var = lib.mkOption {
      type = lib.types.attrs;
      default = {};
    };
  };
}
