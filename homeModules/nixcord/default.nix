{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.nixcord.homeModules.nixcord
  ];

  stylix.targets.nixcord.enable = true;

  programs.nixcord = {
    enable = true;
    user = "mafien0";
    discord.enable = false;
    equibop = {
      enable = true;
      # <https://vesktop.dev/wiki/linux/troubleshooting/#some-videos-dont-play-or-only-play-audio>
      package = pkgs.equibop.overrideAttrs (old: {
        postFixup =
          (old.postFixup or "")
          + ''
            wrapProgram $out/bin/equibop \
              --add-flags "--enable-features=VaapiIgnoreDriverChecks,Vulkan,DefaultANGLEVulkan,VulkanFromANGLE,VaapiOnNvidiaGPUs,AcceleratedVideoDecodeLinuxGL,AcceleratedVideoDecodeLinuxZeroCopyGL"
          '';
      });
    };

    quickCss = ''
      @import url("https://codeberg.org/ridge/Discord-Adblock/raw/branch/main/discord-adblock.css");
    '';

    config = {
      useQuickCss = true;
      frameless = false;

      plugins = {
        permissionFreeWill.enable = true;
        showHiddenChannels.enable = true;
        showHiddenThings.enable = true;
        serverInfo.enable = true;
        hideMedia.enable = true;
        callTimer.enable = true;
        fakeNitro.enable = true;
        keepCurrentChannel.enable = true;
        mentionAvatars.enable = true;
        noF1.enable = true;
        customRpc.enable = true;
      };
    };
  };
}
