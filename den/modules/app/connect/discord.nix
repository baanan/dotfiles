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
        };
      };
    };
  };
}
