{
  self,
  inputs,
  ...
}: {
  flake.nixosModules.ssh = {...}: {
    services.openssh.enable = true;

    programs.ssh.extraConfig = ''
      Host homelab
        HostName ssh.eve.software
        Port 2222
        User evelyn
    '';
  };
}
