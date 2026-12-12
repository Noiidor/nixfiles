{pkgs, ...}: let
  konnect = pkgs.callPackage ../../pkgs/konnect-eda.nix {};
  plugin = ".local/share/kicad/10.0/3rdparty/plugins/com_github_mixelpixx_konnect";
in {
  # KiCad writes settings.json beside the plugin. Link only upstream files.
  links = mkLink:
    map (file: mkLink "${plugin}/${file}" "${konnect}/share/konnect-eda/plugin/${file}") [
      "plugin.json"
      "__init__.py"
      "native_bridge.py"
      "settings_dialog.py"
      "bin/konnect"
      "bin/schematic-viewer"
      "resources/icon.png"
      "LICENSE"
      "THIRD_PARTY.md"
      "THIRD_PARTY_LICENSES.md"
    ];
}
