{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.bsf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "BSF";
    package = mkPackageOption pkgs "free5gc-bsf" { };
  };
}
