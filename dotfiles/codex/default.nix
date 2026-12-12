{pkgs, ...}: let
  # Codex can cache the initial MCP tool list.
  konnectConfig = (pkgs.formats.json {}).generate "konnect-settings.json" {
    eager_toolsets = true;
  };
in {
  kicad = (pkgs.formats.toml {}).generate "kicad.config.toml" {
    mcp_servers.konnect = {
      command = pkgs.lib.getExe (pkgs.callPackage ../../pkgs/konnect-eda.nix {});
      args = ["--client" "codex" "--config" "${konnectConfig}"];
      env = {
        KICAD10_SYMBOL_DIR = "${pkgs.kicad-small.libraries.symbols}/share/kicad/symbols";
        KICAD10_FOOTPRINT_DIR = "${pkgs.kicad-small.libraries.footprints}/share/kicad/footprints";
      };
    };
  };
}
