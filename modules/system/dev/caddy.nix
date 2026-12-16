{pkgs, ...}: {
  services.caddy.enable = true;

  environment.etc."caddy/Caddyfile".text = ''
    # Caddyfile - add your sites here
    :8080 {
      respond "Caddy is running"
    }
  '';

  systemd.services.caddy.serviceConfig = {
    ExecStart = [
      ""
      "${pkgs.caddy}/bin/caddy run --config /etc/caddy/Caddyfile --adapter caddyfile"
    ];
    ExecReload = [
      ""
      "${pkgs.caddy}/bin/caddy reload --config /etc/caddy/Caddyfile --adapter caddyfile"
    ];
  };
}
