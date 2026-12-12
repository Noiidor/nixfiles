{
  lib,
  stdenvNoCC,
  stdenv,
  fetchurl,
  unzip,
  autoPatchelfHook,
  wrapGAppsHook3,
  gtk3,
  webkitgtk_4_1,
  libsoup_3,
  glib,
  cairo,
  dbus,
  gdk-pixbuf,
}:
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "konnect-eda";
  version = "0.25.0";

  src = fetchurl {
    url = "https://github.com/Orchis-ai-LLC/Konnect-EDA/releases/download/v${finalAttrs.version}/konnect-pcm-v${finalAttrs.version}-linux.zip";
    hash = "sha256-630eMJaJRbXlG2eHtwWtHakJMLgZD2RcdGjy2CWV9R0=";
  };

  sourceRoot = ".";
  nativeBuildInputs = [unzip autoPatchelfHook wrapGAppsHook3];
  buildInputs = [
    stdenv.cc.cc.lib
    gtk3
    webkitgtk_4_1
    libsoup_3
    glib
    cairo
    dbus
    gdk-pixbuf
  ];

  dontWrapGApps = true;
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/share/konnect-eda" "$out/bin"
    cp -R plugins "$out/share/konnect-eda/plugin"
    for program in konnect schematic-viewer; do
      chmod +x "$out/share/konnect-eda/plugin/bin/$program"
      ln -s "$out/share/konnect-eda/plugin/bin/$program" "$out/bin/$program"
    done
    runHook postInstall
  '';
  preFixup = ''
    wrapGApp "$out/share/konnect-eda/plugin/bin/schematic-viewer"
  '';

  meta = {
    description = "KiCad 10 plugin and MCP server for AI-assisted electronics design";
    homepage = "https://github.com/Orchis-ai-LLC/Konnect-EDA";
    license = lib.licenses.unfree;
    platforms = ["x86_64-linux"];
    mainProgram = "konnect";
  };
})
