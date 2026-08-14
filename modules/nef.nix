{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.nef;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "NEF";
    package = mkPackageOption pkgs "free5gc-nef" { };
  };
}
