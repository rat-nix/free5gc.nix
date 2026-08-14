{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.tngf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "TNGF";
    package = mkPackageOption pkgs "free5gc-tngf" { };
  };
}
