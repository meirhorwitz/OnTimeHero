# To learn more about how to use Nix to configure your environment
# see: https://firebase.google.com/docs/studio/customize-workspace
{ pkgs, ... }:
let
  androidSdk = "${pkgs.android-studio}/android-sdk";
in
{
  # Which nixpkgs channel to use.
  channel = "stable-24.05"; # or "unstable"

  # Use https://search.nixos.org/packages to find packages
  packages = [
    pkgs.jdk
    pkgs.android-studio
    pkgs.nodejs_20
  ];

  # Sets environment variables in the workspace
  env = {
    JAVA_HOME = "${pkgs.jdk}";
    ANDROID_HOME = androidSdk;
    PATH = [
      "${androidSdk}/platform-tools"
      "${androidSdk}/cmdline-tools/latest/bin"
      "${androidSdk}/emulator"
      "${androidSdk}/build-tools/33.0.0"
    ];
  };

  idx = {
    # Search for the extensions you want on https://open-vsx.org/ and use "publisher.id"
    extensions = [
      # "vscodevim.vim"
    ];

    # Enable previews
    previews = {
      enable = true;
    };
  };
}
