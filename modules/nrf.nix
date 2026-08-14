{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.nrf;
  inherit (lib)
    mkEnableOption
    mkPackageOption
    ;
in
{
  options = {
    enable = mkEnableOption "NRF";
    package = mkPackageOption pkgs "free5gc-nrf" { };
  };
}
