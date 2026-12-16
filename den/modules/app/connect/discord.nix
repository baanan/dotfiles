{ den, ... }:
{
  den.aspects.connect = {
    includes = [
      den.aspects.connect.discord
    ];
  };

  den.aspects.connect.discord = {
    includes = [
      (den.batteries.unfree [
        "discord-phoenix"
      ])
    ];

    homeManager = { ... }: {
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
