{ pkgs, config, ... }:

{
  languages = {
    javascript = {
      enable = true;
      package = pkgs.nodejs_24;
      pnpm.enable = true;
      directory = "frontend";
    };
  };

  processes.frontend = {
    ports.server.allocate = 5173;
    exec = "pnpm dev --port ${toString config.processes.frontend.ports.server.value}";
  };
}
