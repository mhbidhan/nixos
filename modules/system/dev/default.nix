{device, lib, ...}: {
  imports = [
    ./caddy.nix
    ./databases.nix
    ./docker.nix
    ./keybase.nix
    ./wireshark.nix
  ] ++ lib.optionals (device == "desktop") [
    ./nomad.nix
  ];
}
