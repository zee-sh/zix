{ inputs, ... }:
{
  # Home-manager side of mac-app-util: on activation, replaces the store symlinks
  # under ~/Applications/Home Manager Apps (e.g. zapfast) with trampolines macOS
  # treats as real apps, so they show up in Spotlight/Launchpad. Platform
  # plumbing — always on, no toggle.
  flake.modules.homeManager.macAppUtil =
    { ... }:
    {
      imports = [ inputs.mac-app-util.homeManagerModules.default ];
      targets.darwin.mac-app-util.enable = true;
    };
}
