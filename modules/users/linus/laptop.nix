{...}: {
  flake.modules.nixos.user-linus-laptop = {...}: {
    networking.networkmanager.ensureProfiles.profiles = {
      Kaffeekanne_WG.connection.permissions = "user:linus:;";
      DE_348.connection.permissions = "user:linus:;";
    };
    services = {
      displayManager.autoLogin = {
        enable = true;
        user = "linus";
      };
      tailscale.extraSetFlags = ["--operator=linus"];
    };
    users.users.linus.extraGroups = [
      "docker"
      "libvirtd"
    ];
  };

  flake.modules.homeManager.user-linus-laptop = {config, ...}: {
    home.file = {
      ".ssh/id_ed25519.pub".text = ''
        ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKhGZTpuXrLUoXzA3u2PIr9Khq7ngrk1JdtMIEIg/3pX linus@laptop
      '';
    };
    sops = {
      secrets = {
        "laptop/gmail_mail" = {};
        "laptop/proton_mail" = {};
        "laptop/rwth_login" = {};
        "laptop/rwth_mail" = {};
        "laptop/ucd_mail" = {};
        "laptop/ssh_private_key" = {
          path = config.home.homeDirectory + "/.ssh/id_ed25519";
          mode = "0400";
        };
      };
      templates."accounts.conf" = {
        content = ''
          [Account account_1779291630_0]
          Provider=owncloud
          Identity=linusemmerich
          PresentationIdentity=linusemmerich@cloud.kaffeekanne.org
          Uri=https://cloud.kaffeekanne.org:443/remote.php/webdav/
          FilesEnabled=true
          CalendarEnabled=true
          CalDavUri=https://cloud.kaffeekanne.org:443/remote.php/dav/
          ContactsEnabled=true
          CardDavUri=https://cloud.kaffeekanne.org:443/remote.php/dav/
          AcceptSslErrors=false

          [Account account_1779555501_0]
          Provider=google
          Identity=${config.sops.placeholder."laptop/gmail_mail"}
          PresentationIdentity=${config.sops.placeholder."laptop/gmail_mail"}
          MailEnabled=true
          CalendarEnabled=true
          ContactsEnabled=true

          [Account account_1780015617_2]
          Provider=imap_smtp
          Identity=${config.sops.placeholder."laptop/proton_mail"}
          PresentationIdentity=${config.sops.placeholder."laptop/proton_mail"}
          Enabled=true
          EmailAddress=${config.sops.placeholder."laptop/proton_mail"}
          Name=Linus Emmerich
          ImapHost=127.0.0.1:1143
          ImapUserName=${config.sops.placeholder."laptop/proton_mail"}
          ImapUseSsl=false
          ImapUseTls=true
          ImapAcceptSslErrors=true
          SmtpHost=127.0.0.1:1025
          SmtpUseAuth=true
          SmtpUserName=${config.sops.placeholder."laptop/proton_mail"}
          SmtpAuthLogin=false
          SmtpAuthPlain=true
          SmtpUseSsl=false
          SmtpUseTls=true
          SmtpAcceptSslErrors=true

          [Account account_1779632516_0]
          Provider=imap_smtp
          Identity=${config.sops.placeholder."laptop/rwth_mail"}
          PresentationIdentity=${config.sops.placeholder."laptop/rwth_mail"}
          Enabled=true
          EmailAddress=${config.sops.placeholder."laptop/rwth_mail"}
          Name=Linus Emmerich
          ImapHost=mail.rwth-aachen.de
          ImapUserName=${config.sops.placeholder."laptop/rwth_login"}
          ImapUseSsl=true
          ImapUseTls=false
          ImapAcceptSslErrors=true
          SmtpHost=mail.rwth-aachen.de
          SmtpUseAuth=true
          SmtpUserName=${config.sops.placeholder."laptop/rwth_login"}
          SmtpAuthLogin=true
          SmtpAuthPlain=false
          SmtpUseSsl=false
          SmtpUseTls=true
          SmtpAcceptSslErrors=true

          [Account account_1788127109_0]
          Provider=google
          Identity=${config.sops.placeholder."laptop/ucd_mail"}
          PresentationIdentity=${config.sops.placeholder."laptop/ucd_mail"}
          MailEnabled=true
          CalendarEnabled=true
          ContactsEnabled=true
        '';
        path = "${config.xdg.configHome}/goa-1.0/accounts.conf";
      };
    };
  };
}
