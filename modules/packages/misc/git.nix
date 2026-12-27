{inputs, ...}: {
  imports = [inputs.flake-parts.flakeModules.nixpkgs];
  perSystem = {
    pkgs,
    self',
    ...
  }: {
    packages.git = inputs.wrapper-modules.wrappers.git.wrap {
      inherit pkgs;
      package = pkgs.git;
      settings = {
        pull.rebase = "true";
        user.name = "Evelyn";
        user.email = "45495711+EvelynTheSilly@users.noreply.github.com. ";
      };
    };
  };
}
