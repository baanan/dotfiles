{ den, ... }:
{
  den.aspects.personal = {
    includes = [
      den.aspects.audio-picture
    ];
  };

  den.aspects.audio-picture = {
    includes = [
      (den.batteries.unfree [ "obsidian" ])
    ];

    homeManager = { pkgs, ... }: {
      home.packages =
        with pkgs;
        let
          # FIXME: remove the gst stuff once `af461c4` is added
          gthumb-fixed = gthumb.overrideAttrs (oldAttrs: {
            buildInputs = (oldAttrs.buildInputs or [ ]) ++ [
              gst_all_1.gst-plugins-base
              gst_all_1.gst-plugins-rs
              giflib
            ];
          });
        in
        [
          obsidian
          gimp
          ffmpeg
          anki
          spotdl
          presenterm

          gthumb-fixed
        ];

      services.flatpak.packages = [
        "com.github.johnfactotum.Foliate"
        "io.gitlab.news_flash.NewsFlash"
      ];

      programs.yt-dlp = {
        enable = true;
      };
    };
  };
}
