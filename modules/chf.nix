{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.chf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "CHF";
    package = mkPackageOption pkgs "free5gc-chf" { };
  };
}
