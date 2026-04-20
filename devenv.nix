{ config, ... }:

{
  services = {
    caddy = {
      enable = true;
      config = ''
        {
          auto_https off
        }
      '';
      virtualHosts = {
        "http://api.uedastack.localhost" = {
          extraConfig = ''
            reverse_proxy localhost:${toString config.processes.backend.ports.server.value}
          '';
        };
        "http://uedastack.localhost" = {
          extraConfig = ''
            reverse_proxy localhost:${toString config.processes.frontend.ports.server.value}
          '';
        };
      };
    };
  };
}
