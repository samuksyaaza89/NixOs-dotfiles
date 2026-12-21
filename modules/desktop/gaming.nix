{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
  };

hardware.graphics = {
  enable = true;
  enable32Bit = true;
  extraPackages = with pkgs; [
    intel-media-driver   # VAAPI para Intel Gen9+ (seu Galaxy Book 2 provavelmente é Gen11+)
    vpl-gpu-rt           # ou intel-vaapi-driver se for hardware mais antigo
  ];
};

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    chiaki
  ];
}
