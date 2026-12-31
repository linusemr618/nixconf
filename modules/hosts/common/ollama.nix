{...}: {
  flake.modules.nixos.host-workstation = {...}: {
    services = {
      ollama = {
        #enable = true;
        # host = "0.0.0.0";
        loadModels = ["qwen3.5:9b"];
        # openFirewall = true;
        #package = pkgs.ollama-vulkan;
        environmentVariables = {
          OLLAMA_CONTEXT_LENGTH = "32768";
          #OLLAMA_IGPU_ENABLE = "1";
        };
      };
      open-webui = {
        #enable = true;
        port = 11111;
      };
    };
  };
}
