{ config, ... }:

{
  languages = {
    python = {
      enable = true;
      version = "3.14";
      uv = {
        enable = true;
        sync.enable = true;
      };
      directory = "backend";
    };
  };

  processes.backend = {
    ports.server.allocate = 8000;
    exec = "uv run fastapi dev --port ${toString config.processes.backend.ports.server.value}";
  };
}
