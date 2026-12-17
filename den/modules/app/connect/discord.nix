{ den, inputs, ... }:
{
  den.aspects.connect = {
    includes = [
      den.aspects.connect.discord
    ];
  };

  flake-file.inputs = {
    nixcord.url = "github:4evy/nixcord";
  };

  den.aspects.connect.discord = {
    includes = [
      (den.batteries.unfree [
        "discord-phoenix"
        "discord-phoenix-unwrapped"
        "discord-phoenix-payload"
        "discord-phoenix-icons"
      ])
    ];

    homeManager = { ... }: {
      imports = [ inputs.nixcord.homeModules.nixcord ];

      programs.nixcord = {
        enable = true;

        discord.phoenix = {
          enable = true;
          patch.enable = true;
          clientMod = "sunbird";
        };

        config.plugins.sunbird = {
          # timer in calls
          call-timer.enable = true;
          # remove tracking parameters
          clear-urls.enable = true;
          # send gifs like :gif:
          gif-names.enable = true;
          # no more gift / voice message buttons
          hide-composer-buttons.enable = true;
          # show server member counts
          member-count.enable = true;
          # deleted message and edit logging
          message-logger = {
            enable = true;
            # i only want to see edits
            keepDeleted = false;
          };
          # hide call buttons
          no-accidental-calls.enable = true;
          # no nitro, shop, quests
          no-ads.enable = true;
          # for images
          reverse-image-search.enable = true;
          # time in backticks -> native timestamp
          send-timestamps.enable = true;
          # double tap to edit or reply
          taptap.enable = true;
          # translate messages
          translate.enable = true;
          # copy and save avatar icons
          view-icons.enable = true;
        };
      };
    };
  };
}
