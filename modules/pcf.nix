{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.pcf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "PCF";
    package = mkPackageOption pkgs "free5gc-pcf" { };
  };
}
