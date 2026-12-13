{
  # FORKED THIS REPO? THIS IS THE ONLY FILE YOU MUST EDIT.
  # Everything reads from here: git identity, the primary account, and the
  # checkout path that mutable dotfiles symlink into.
  flake.modules.generic.profile =
    { lib, ... }:
    {
      # Not readOnly: a fork with two Macs may use different account names or
      # clone to different paths, and a host needs to override these.
      options.profile = lib.mkOption {
        type = lib.types.submodule {
          options = {
            username = lib.mkOption {
              type = lib.types.str;
              description = "macOS account name; must match an existing local account.";
            };
            fullName = lib.mkOption {
              type = lib.types.str;
              description = "Git author name.";
            };
            email = lib.mkOption {
              type = lib.types.str;
              description = "Git author email.";
            };
            signingKey = lib.mkOption {
              type = lib.types.nullOr lib.types.str;
              default = null;
              example = "~/.ssh/id_ed25519.pub";
              description = ''
                SSH public key that signs commits and tags; null disables signing.
                Per host, since each Mac has its own key. Also add it on GitHub as
                a *signing* key, or commits show as unverified.
              '';
            };
            checkoutPath = lib.mkOption {
              type = lib.types.str;
              description = ''
                Absolute path to this checkout. mkOutOfStoreSymlink needs it literally
                at eval time, so it cannot be derived. A wrong value gives dangling
                symlinks rather than a build error.
              '';
            };
          };
        };
      };

      config.profile = {
        username = "zeeshans";
        fullName = "zee-sh";
        email = "2057695+zee-sh@users.noreply.github.com";
        checkoutPath = "/Users/zeeshans/projects/personal/zix";
      };
    };
}
