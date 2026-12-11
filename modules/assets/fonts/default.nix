{ config, pkgs, ... }:

let
  org = config.git.org;
in
{
  fonts = {
    packages = with pkgs; [
      nerd-fonts.symbols-only
    ] ++ (if stdenv.hostPlatform.isDarwin then [
      (stdenv.mkDerivation {
        name = "monolisa";
        src = fetchGit {
          url = "ssh://git@github.com/sciencefidelity/fonts.git";
          ref = "main";
          rev = "e93e98eccd9eee0e7eb42ee6dfa16d03cfe208ad";
          allRefs = true;
        };
        installPhase = /*bash*/ ''
          mkdir -p $out/share/fonts/truetype
          cp -a $src/monolisa-script/*.ttf $out/share/fonts/truetype
        '';
      })
    ] else [ ]);
  };
}
