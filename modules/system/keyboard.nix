{ pkgs, ... }:
{
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "monsgeek-udev-rules";
      destination = "/etc/udev/rules.d/70-monsgeek.rules";
      text = ''
        SUBSYSTEM=="hidraw", ATTRS{idVendor}=="3151", ATTRS{idProduct}=="5029", MODE="0660", TAG+="uaccess"
      '';
    })
  ];
}
