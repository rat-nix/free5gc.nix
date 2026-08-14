{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.ausf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "AUSF";
    package = mkPackageOption pkgs "free5gc-ausf" { };
  };
}
