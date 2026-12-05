{pkgs, ...}: {
  config = (pkgs.formats.iniWithGlobalSection {}).generate "mpv.conf" {
    globalSection = {
      vo = "gpu-next";
      gpu-api = "vulkan";
      gpu-context = "waylandvk";
      # Follow the display's SDR/HDR capabilities reported by the compositor.
      target-colorspace-hint = "auto";
    };
    sections = {};
  };
}
