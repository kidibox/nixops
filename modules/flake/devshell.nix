{ inputs, ... }:
{
  flake-file.inputs.devshell = {
    url = "github:numtide/devshell";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  imports = [ inputs.devshell.flakeModule ];

  perSystem =
    {
      config,
      pkgs,
      ...
    }:
    {
      devshells.default = {
        packages = with pkgs; [
          nil
          nixd
          just
        ];

        commands = [
          {
            package = config.treefmt.build.wrapper;
            help = "Format all files";
          }
        ];
      };
    };
}
