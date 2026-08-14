{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.nssf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "NSSF";
    package = mkPackageOption pkgs "free5gc-nssf" { };
  };
}
