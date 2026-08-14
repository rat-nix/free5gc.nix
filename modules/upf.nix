{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.upf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "UPF";
    package = mkPackageOption pkgs "free5gc-upf" { };
  };
}
