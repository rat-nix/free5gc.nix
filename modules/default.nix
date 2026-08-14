{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.services.free5gc;
  yaml = pkgs.formats.yaml { };
  inherit (lib)
    mkEnableOption
    mkIf
    mkOption
    types
    getExe
    getExe'
    ;
  components = [
    "amf" # Access and Mobility Management Function
    "ausf" # Authentication Server Function
    "bsf" # Binding Support Function
    "chf" # Charging Function
    "n3iwf" # Non-3GPP Interworking Function
    "nef" # Network Exposure Function
    "nrf" # Network Repository Function
    "nssf" # Network Slice Selection Function
    "pcf" # Policy Control (and Charging) Function
    "smf" # Session Management Function
    "tngf" # Trusted Non-3GPP Gateway Function
    "udm" # Unified Data Management
    "udr" # Unified Data Repository
    "upf" # User Plane Function
  ];
in
{
  meta.maintainers = with lib.maintainers; [ felbinger ];

  options.services.free5GC = {
    enable = mkEnableOption "free5GC";
  }
  // (builtins.listToAttrs (
    map (v: {
      name = "${v}";
      value = mkOption {
        type = types.submodule (
          import ./${v}.nix {
            inherit
              config
              lib
              yaml
              pkgs
              ;
          }
        );
        default = { };
        description = "${v} settings";
      };
    }) components
  ));

  config = mkIf cfg.enable {
    assertions = [
      # TODO
    ];

    users = {
      groups.free5gc = { };
      users.free5gc = {
        isSystemUser = true;
        group = "free5gc";
      };
    };

    # TODO
    #systemd = {
    #  services =
    #    builtins.listToAttrs (
    #      map (v: {
    #        name = "free5gc-${v}d";
    #        value = {
    #          description = "free5GC ${v} Daemon";
    #          after = [ "network-online.target" ];
    #          wants = [ "network-online.target" ];
    #          wantedBy = [ "multi-user.target" ];
    #          serviceConfig = {
    #            # TODO upf requires elevated privileges to create tunnel device, maybe with recursive update for this single service?
    #            #User = "open5gs";
    #            #Group = "open5gs";
    #            ExecStart = "${getExe' cfg.${v}.package "free5gc-${v}d"} -c ${cfg."${v}".configFile}";
    #            ExecReload = "${getExe' pkgs.busybox "kill"} -HUP $MAINPID";
    #            Restart = "always";
    #            RestartSec = 2;
    #            RestartPreventExitStatus = 1;
    #          };
    #        };
    #      }) (builtins.filter (v: cfg.${v}.enable) components)
    #    )
    #    // {
    #      # TODO webui
    #    };
    #};
  };
}
