{ inputs, ... }:
{
  # System side of mac-app-util: syncs /Applications/Nix Apps (apps from
  # environment.systemPackages) into /Applications/Nix Trampolines so macOS
  # indexes them. services.mac-app-util.enable defaults true, so importing is
  # enough. Platform plumbing, not a feature — always on, no toggle.
  flake.modules.darwin.macAppUtil = {
    imports = [ inputs.mac-app-util.darwinModules.default ];
  };
}
