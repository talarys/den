{
  __findFile,
  inputs,
  ...
}:
{
  den.hosts.x86_64-linux.void.users.talarys = { };

  den.aspects.void = {
    nixos =
      { pkgs, ... }:
      {
        imports = [ inputs.nixos-wsl.nixosModules.wsl ];

        wsl = {
          enable = true;
          defaultUser = "talarys";
          docker-desktop.enable = true;
          extraBin = [
            { src = "${pkgs.coreutils}/bin/test"; }
          ];
        };
      };

    includes = [
      <overlays>
      <system/ssh>
    ];
  };
}
