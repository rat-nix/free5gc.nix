{
  config,
  lib,
  yaml,
  pkgs,
  ...
}:
let
  cfg = config.services.free5gc.amf;
  inherit (lib)
    mkOption
    mkEnableOption
    mkPackageOption
    types
    ;
in
{
  options = {
    enable = mkEnableOption "AMF";
    package = mkPackageOption pkgs "free5gc-amf" { };

    configFile = mkOption {
      type = types.path;
      visible = false;
      default = yaml.generate "amf.yaml" (lib.filterAttrsRecursive (_k: v: v != null) cfg.settings);
      description = ''
        AMF configuration file
      '';
    };

    settings = {
      info = mkOption {
        type = types.submodule {
          freeformType = yaml.type;
          options = {
            version = mkOption {
              type = types.str;
              default = "1.0.9";
            };
            description = mkOption {
              type = types.str;
              default = "AMF initial local configuration";
            };
          };
        };
        default = { };
      };
      configuration = mkOption {
        type = types.submodule {
          freeformType = yaml.type;
          options = {
            amfName = mkOption {
              type = types.str;
              description = "Name of this AMF";
              default = "AMF";
            };
            ngapIpList = mkOption {
              type = with types; listOf str;
              description = "IP list of N2 interfaces on this AMF";
              default = [ "127.0.0.18" ];
            };
            ngapPort = mkOption {
              type = types.port;
              description = "SCTP port listened by NGAP";
              default = 38412;
            };

            sbi = mkOption {
              type = types.nullOr (
                types.submodule {
                  freeformType = yaml.type;
                  options = {
                    scheme = mkOption {
                      type = types.enum [
                        "http"
                        "https"
                      ];
                      description = "the protocol for sbi (http or https)";
                      default = "http";
                    };
                    registerIPv4 = mkOption {
                      type = types.str;
                      description = "IP used to register to NRF";
                      default = "127.0.0.18";
                    };
                    bindingIPv4 = mkOption {
                      type = types.str;
                      description = "IP used to bind the service";
                      default = "127.0.0.18";
                    };
                    port = mkOption {
                      type = types.port;
                      description = "port used to bind the service";
                      default = 8000;
                    };
                    tls = mkOption {
                      type = types.nullOr (
                        types.submodule {
                          freeformType = yaml.type;
                          options = {
                            pem = mkOption {
                              type = with types; nullOr path;
                              description = "AMF TLS Certificate";
                              default = null;
                            };
                            key = mkOption {
                              type = with types; nullOr path;
                              description = "AMF TLS Private key";
                              default = null;
                            };
                          };
                        }
                      );
                      default = { };
                    };
                  };
                }
              );
              description = "Service-based Interface (SBI) Configuration";
              default = { };
            };

            serviceNameList = mkOption {
              type = with types; listOf str;
              description = "SBI Services offered by this AMF, as per TS 29.518";
              default = [
                "namf-comm" # Namf_Communication service
                "namf-evts" # Namf_EventExposure service
                "namf-mt" # Namf_MT service
                "namf-loc" # Namf_Location service
                "namf-oam" # OAM service
                "namf-callback" # Namf_Callback service
              ];
            };

            # TODO servedGuamiList ...
          };
        };
        default = { };
      };
    };
  };
}
