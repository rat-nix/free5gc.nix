{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.smf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "SMF";
    package = mkPackageOption pkgs "free5gc-smf" { };
  };
}
