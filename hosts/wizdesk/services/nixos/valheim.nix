{ pkgs, ... }:

{
  systemd.services.valheim = {
    enable = true;
    description = "Valheim Dedicated Server";

    after = [ "network.target" ];
    wantedBy = [ "default.target" ];

    serviceConfig = with pkgs; {
      ExecStart = "${tmux}/bin/tmux -L valheim new -d '${steam-run}/bin/steam-run ./start.sh'";
      ExecStop = "${tmux}/bin/tmux -L valheim kill-session";
      Restart = "always";
      Type = "forking";
      WorkingDirectory = "/srv/valheim/";
    };
  };
}
