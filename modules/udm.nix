{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.udm;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "UDM";
    package = mkPackageOption pkgs "free5gc-udm" { };
  };
}
