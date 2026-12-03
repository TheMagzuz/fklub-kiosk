{
  pkgs,
  lib,
  ...
}: {
  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  isoImage = {
    compressImage = false;
    makeEfiBootable = true;
    makeUsbBootable = true;
    # enable if there is plenty of space on the usb and no/slow internet
    includeSystemBuildDependencies = false;
    configurationName = "F-klub kiosk";
    appendToMenuLabel = "";
  };
  users.users.kiosk = {
    isNormalUser = true;
  };

  services.cage = {
    enable = true;
    program = "${lib.getExe pkgs.firefox} --kiosk https://stregsystem.fklub.dk/kiosk";
    user = "kiosk";
  };

  system.stateVersion = "26.05";
}
