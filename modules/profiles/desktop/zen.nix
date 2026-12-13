{inputs, ...}: {
  flake.modules.homeManager.desktop = {pkgs, ...}: {
    imports = [inputs.zen-browser.homeModules.beta];
    programs.zen-browser = {
      enable = true;
      nativeMessagingHosts = [pkgs.gnomeExtensions.gsconnect];
      languagePacks = ["en-US" "en-GB" "de"];

      policies = {
        # Installed from AMO by add-on ID (latest release, auto-updated).
        # Attribute value is the icon's default_area: "navbar" or "menupanel".
        ExtensionSettings =
          builtins.mapAttrs (id: area: {
            install_url = "https://addons.mozilla.org/firefox/downloads/latest/${id}/latest.xpi";
            installation_mode = "force_installed";
            private_browsing = true;
            updates_disabled = false;
            default_area = area;
          }) {
            "78272b6fa58f4a1abaac99321d503a20@proton.me" = "navbar"; # Proton Pass
            "vpn@proton.ch" = "navbar"; # Proton VPN
            "uBlock0@raymondhill.net" = "navbar"; # uBlock Origin
            "gsconnect@andyholmes.github.io" = "menupanel"; # GSConnect
            "{a6c4a591-f1b2-4f03-b3ff-767e5bedf4e7}" = "menupanel"; # User-Agent Switcher and Manager
            "{b9db16a4-6edc-47ec-a1f4-b86292ed211d}" = "menupanel"; # Video DownloadHelper
          };

        # uBlock Origin managed storage: re-applied on every start, so dashboard
        # edits revert. Takes effect one restart late (uBO caches managed storage).
        "3rdparty".Extensions."uBlock0@raymondhill.net" = {
          userSettings = [["cloudStorageEnabled" "true"]];
          toOverwrite = {
            filterLists = [
              "user-filters"
              "ublock-filters"
              "ublock-badware"
              "ublock-privacy"
              "ublock-quick-fixes"
              "ublock-unbreak"
              "ublock-experimental"
              "easylist"
              "adguard-generic"
              "adguard-mobile"
              "easyprivacy"
              "adguard-spyware-url"
              "block-lan"
              "urlhaus-1"
              "curben-phishing"
              "plowe-0"
              "dpollock-0"
              "fanboy-cookiemonster"
              "ublock-cookies-easylist"
              "adguard-cookies"
              "ublock-cookies-adguard"
              "fanboy-social"
              "adguard-social"
              "fanboy-thirdparty_social"
              "fanboy-ai-suggestions"
              "easylist-chat"
              "easylist-newsletters"
              "easylist-notifications"
              "easylist-annoyances"
              "adguard-mobile-app-banners"
              "adguard-other-annoyances"
              "adguard-popup-overlays"
              "adguard-widgets"
              "ublock-annoyances"
              "DEU-0"
            ];
            trustedSiteDirectives = [
              "chrome-extension-scheme"
              "moz-extension-scheme"
              "192.168.69.20"
              "login.microsoftonline.com"
              "neverssl.com"
              "outlook.cloud.microsoft"
              "web.archive.org"
              "www.ucd.ie"
              "www.vodafone.de"
            ];
          };
        };
      };

      profiles.default = {
        search = {
          force = true;
          default = "startpage";
          engines = {
            nixpkgs-pr = {
              name = "Nixpkgs PR";
              urls = [{template = "https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+state%3Aopen+sort%3Arelevance+\"{searchTerms}\"";}];
              definedAliases = ["@npr"];
            };
            nixos-options = {
              name = "NixOS Options";
              urls = [{template = "https://search.nixos.org/options?channel=unstable&query={searchTerms}";}];
              definedAliases = ["@no"];
            };
            nixos-packages = {
              name = "NixOS Packages";
              urls = [{template = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}";}];
              definedAliases = ["@np"];
            };
            nixos-wiki = {
              name = "NixOS Wiki";
              urls = [{template = "https://wiki.nixos.org/w/index.php?search={searchTerms}";}];
              definedAliases = ["@nw"];
            };
            startpage = {
              name = "Startpage";
              urls = [
                {
                  method = "GET";
                  template = "https://www.startpage.com/sp/search";
                  params = [
                    {
                      name = "query";
                      value = "{searchTerms}";
                    }
                    {
                      name = "segment";
                      value = "startpage.apex.desktop";
                    }
                    {
                      name = "prfe";
                      value = "26b77e0ef13273610e32813c3233d92429c5426b277dcad41b2f2d38f94a44e839aa1abc7cf4223afd5872a185d5c9976949b9b1f0f83bbde3f9d4ac610d8fffa03947db6336c7a249ef62c2824adfd1";
                    }
                  ];
                }

                {
                  type = "application/x-suggestions+json";
                  template = "https://www.startpage.com/osuggestions?query={searchTerms}";
                }
              ];
              definedAliases = ["@sp"];
            };
          };
        };
        settings = {
          "browser.download.useDownloadDir" = false;
          "browser.ml.linkPreview.enabled" = true;
          "browser.ml.linkPreview.optin" = true;
          "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = true;
          "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = true;
          "browser.search.suggest.enabled" = true;
          "browser.search.suggest.enabled.private" = true;
          "browser.translations.neverTranslateLanguages" = "de";
          "browser.urlbar.showSearchSuggestionsFirst" = false;
          "dom.security.https_only_mode" = true;
          # Keep extension data/UUIDs if an add-on is ever removed and re-added
          # (e.g. when switching how it is installed).
          "extensions.webextensions.keepStorageOnUninstall" = true;
          "extensions.webextensions.keepUuidOnUninstall" = true;
          "intl.accept_languages" = "en-us,en-gb,en,de-de,de";
          #"network.trr.mode" = 3;
          #"network.trr.uri" = "https://mozilla.cloudflare-dns.com/dns-query";
          "privacy.history.custom" = false;
          "privacy.trackingprotection.allow_list.convenience.enabled" = true;
          #"zen.tabs.select-recently-used-on-close" = false;
          "zen.tabs.show-newtab-vertical" = false;
          "zen.view.show-newtab-button-top" = false;
          "zen.workspaces.continue-where-left-off" = true;

          "browser.contentblocking.category" = "strict";
          "network.http.referer.disallowCrossSiteRelaxingDefault.top_navigation" = true;
          "network.lna.blocking" = true;
          "privacy.annotate_channels.strict_list.enabled" = true;
          "privacy.bounceTrackingProtection.mode" = 1;
          "privacy.fingerprintingProtection" = true;
          "privacy.query_stripping.enabled" = true;
          "privacy.query_stripping.enabled.pbmode" = true;
          "privacy.trackingprotection.consentmanager.skip.pbmode.enabled" = false;
          "privacy.trackingprotection.emailtracking.enabled" = true;
          "privacy.trackingprotection.enabled" = true;
          "privacy.trackingprotection.socialtracking.enabled" = true;
        };
      };
    };
  };
}
