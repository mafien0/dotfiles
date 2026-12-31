# MADE BY CLANKER
{
  lib,
  pkgs,
  ...
}: let
  notify = pkgs.writeTextFile {
    name = "ssh-login-notify";
    destination = "/bin/ssh-login-notify";
    executable = true;
    text = /* nu */ ''
      #!${lib.getExe pkgs.nushell}

      # SSH login -> Discord webhook, invoked by pam_exec on session open.

      def main [] {
          try {
              if ($env.PAM_TYPE? | default "") != "open_session" { return }

              # Impure: webhook URL is a secret, kept out of Nix and read from disk at access time.
              let webhook_url = ($env.DISCORD_SSH_WEBHOOK_URL? | default "" | str trim)
              let webhook_url = if $webhook_url == "" {
                  try { open --raw /etc/ssh-login-notify.webhook | str trim } catch { "" }
              } else { $webhook_url }
              if $webhook_url == "" { return }

              let user = $env.PAM_USER? | default ($env.USER? | default "unknown")
              let client_ip = $env.SSH_CONNECTION?
                  | default ""
                  | split row " "
                  | first
                  | default "unknown"
              let host = try { sys host | get hostname } catch { "unknown" }

              let payload = {
                  username: "SSH Login Alert"
                  embeds: [{
                      title: "SSH login"
                      color: 16711680
                      timestamp: (date now | to json | str trim -c '"')
                      fields: [
                          { name: "User" value: $user inline: true }
                          { name: "Source IP" value: $client_ip inline: true }
                          { name: "Host" value: $host inline: true }
                      ]
                  }]
              }

              http post --content-type "application/json" --max-time 5sec --allow-errors $webhook_url $payload
          } catch { }
      }
    '';
  };
in {
  services.openssh = {
    enable = true;
    openFirewall = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = ["mafien0"];
      MaxAuthTries = 3;
      PerSourcePenalties = "crash:3600s authfail:3600s max:86400s";
    };
  };
  programs.ssh.startAgent = true;
  services.gnome.gcr-ssh-agent.enable = false;
  security.pam.services.sshd.text = lib.mkDefault (lib.mkAfter ''
    session optional ${pkgs.linux-pam}/lib/security/pam_exec.so ${notify}/bin/ssh-login-notify
  '');
}
