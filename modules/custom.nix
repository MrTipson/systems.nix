{ lib, pkgs, ... }:
let
  assertNoHomeDirs =
    paths:
    assert lib.assertMsg (!lib.any (lib.hasPrefix "/home") paths) "/home used in a root persist!";
    paths;
  mkPersistOption =
    description:
    lib.mkOption {
      inherit description;
      type = lib.types.listOf lib.types.str;
      default = [ ];
      apply = paths: assertNoHomeDirs (lib.unique paths);
    };
in
{ 
  options.custom = {
    persist = {
      directories = mkPersistOption "Directories to persist in root filesystem";
      files = mkPersistOption "Files to persist in root filesystem";
      cache = {
        directories = mkPersistOption "Directories to persist, but not to snapshot";
        files = mkPersistOption "Files to persist, but not to snapshot";
      };
    };
  };
}
