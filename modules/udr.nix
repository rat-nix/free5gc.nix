{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.udr;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "UDR";
    package = mkPackageOption pkgs "free5gc-udr" { };
  };
}
