{ den, lib, ... }:
let
  inherit (lib) mkOption types;

  registryUserType = types.submodule (
    { name, config, ... }:
    {
      freeformType = types.attrsOf types.anything;
      imports = [ den.schema.user ];
      config._module.args.user = config;
      options = {
        name = mkOption {
          type = lib.types.str;
          default = name;
          description = "User name (from attrset key)";
        };
        userName = mkOption {
          type = lib.types.str;
          default = name;
          description = "User account name";
        };
        classes = mkOption {
          type = types.listOf lib.types.str;
          default = [ "user" ];
          description = "Home management nix classes";
        };
        aspect = mkOption {
          type = types.raw;
          default = den.aspects.${name} or { };
          defaultText = "den.aspects.<name>";
          description = "Aspect that configures this user";
        };
      };
    }
  );

  # Submodule for group-based access grants.
  accessGrantType = types.submodule {
    options.groups = mkOption {
      type = types.listOf types.str;
      default = [ ];
      description = "Groups granted access";
    };
  };

  extendUserSchema =
    { ... }:
    {
      options = {
        email = mkOption {
          type = types.str;
          description = "User email address";
        };
        groups = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "Group memberships for access policy selection";
        };
        sshKeys = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "SSH public keys for authorized_keys";
        };
        hashedPassword = mkOption {
          type = types.str;
          description = "Hashed password for user account";
        };
      };
    };
in
{
  # Registry: standalone, not under fleet.
  options.den.users.registry = mkOption {
    type = types.attrsOf registryUserType;
    default = { };
    description = "External user registry with extended schema";
  };

  # Access mappings: under fleet.
  options.fleet.user-access = {
    by-environment = mkOption {
      type = lib.types.attrsOf accessGrantType;
      default = { };
      description = "Grant user groups access to all hosts in an environment";
    };
    by-host = mkOption {
      type = types.attrsOf accessGrantType;
      default = { };
      description = "Grant user groups access to a specific host";
    };
  };

  config = {
    # Expose registry as flake output for nix eval.
    # flake.den.users = config.den.users;

    # Promote users to real entities.
    den.schema.user.isEntity = true;

    # Extend user schema with registry fields.
    den.schema.user.imports = [ extendUserSchema ];

    den.users.registry = {
      kid = {
        email = "arnaud.rebts@gmail.com";
        groups = [
          "admin"
          "wheel"
        ];
        hashedPassword = "$6$CPWrIfFl0l9n8Rj7$sX/j2PQmU3t7DXWJ44V6HnAu3Si0It9bPQBdT6j2Yq5vPoEIEINM6Q3.UQhzOXDgf3uDp.htYVi7fAQoqRwHu1";
        sshKeys = [
          "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIAcnmLrPeTJeKsasfU0qn4sP4lBNeOUgRG4iZDS8nyEo kid@vulkan"
        ];
      };
    };

    fleet.user-access = {
      by-environment = {
        dev.groups = [ "admin" ];
        prd.groups = [ "admin" ];
      };
    };
  };
}
