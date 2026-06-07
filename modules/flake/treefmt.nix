{ inputs, ... }:
{
  flake-file.inputs = {
    treefmt-nix.url = "github:numtide/treefmt-nix";
  };

  imports = [ inputs.treefmt-nix.flakeModule ];

  perSystem =
    {
      config,
      ...
    }:
    {
      formatter = config.treefmt.build.wrapper;

      treefmt = {
        projectRootFile = ".git/config";

        enableDefaultExcludes = true;

        settings = {
          on-unmatched = "warn";

          shellcheck.options = [
            "--shell=bash"
            "--check-sourced"
          ];

          yamlfmt.options = [
            "-formatter"
            "retain_line_breaks_single=true"
          ];
        };

        programs = {
          actionlint.enable = true;

          nixfmt.enable = true;

          nixf-diagnose = {
            enable = true;
            ignore = [
              "sema-unused-def-lambda-witharg-formal"
              "sema-unused-def-lambda-noarg-formal"
              "sema-primop-overridden"
            ];
          };

          yamlfmt.enable = true;

          shellcheck.enable = true;
        };
      };
    };
}
