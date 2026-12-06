{config, ...}: {
  # MACHIN3tools (Blender 5.2 port) lives on the external drive so
  # updates/git pulls in that checkout are picked up immediately.
  xdg.configFile."blender/5.2/scripts/addons/MACHIN3tools".source =
    config.lib.file.mkOutOfStoreSymlink "/mnt/HardDriveOne/BlenderRelated/MACHIN3tools";
}
