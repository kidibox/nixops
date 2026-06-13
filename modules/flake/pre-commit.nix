{
  inputs,
  ...
}:
{
  flake-file.inputs.git-hooks-nix.url = "github:cachix/git-hooks.nix";

  imports = [ inputs.git-hooks-nix.flakeModule ];

  perSystem =
    {
      self',
      config,
      inputs',
      pkgs,
      ...
    }:
    {
      devshells.default.devshell.startup.git-hooks.text = config.pre-commit.installationScript;

      pre-commit = {
        check.enable = false;

        settings = {
          package = inputs'.git-hooks-nix.packages.prek or pkgs.prek;

          hooks = {
            treefmt = {
              enable = true;
              package = self'.formatter;
            };

            # statix = {
            #   enable = true;
            # };
          };
        };
      };
    };
}
