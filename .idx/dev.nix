{ pkgs, ... }:
let
  androidComposition = pkgs.androidenv.composeAndroidPackages {
    platformVersions = [ "34" ];
    buildToolsVersions = [ "34.0.0" ];
    includeEmulator = false;
    includeNDK = false;
    includeSources = false;
    includeSystemImages = false;
  };
  androidSdk = androidComposition.androidsdk;
in
{
  channel = "unstable";
  packages = [
    pkgs.jdk17
    pkgs.nodejs_20
  ];
  env = {
    JAVA_HOME = "${pkgs.jdk17}";
    ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
  };
  idx = {
    previews = {
      enable = true;
    };
  };
}