{ pkgs, ... }:

{
  services.scx-loader = {
    enable = true;
    config.default_sched = "scx_cake";
  };

  environment.systemPackages = with pkgs; [
    scx-loader
  ];

  security.polkit.extraConfig = ''
    polkit.addRule(function (action, subject) {
      if (action.id.indexOf("org.scx.") === 0 && subject.isInGroup("wheel")) {
        return polkit.Result.YES;
      }
    });
  '';
}
