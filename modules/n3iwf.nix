{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.n3iwf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "N3IWF";
    package = mkPackageOption pkgs "free5gc-n3iwf" { };
  };
}
