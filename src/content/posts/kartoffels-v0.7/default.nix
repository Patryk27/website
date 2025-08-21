{
  title = "kartoffels v0.7: Cellular Automata, Statistics, 32-bit RISC-V";
  body = builtins.readFile ./body.html;
  assets = ./assets;

  description = ''
    kartoffels is a game where you're given a potato and your job is to
    implement a firmware for it - what's changed in v0.7?
  '';

  tags = [
    "gamedev"
    "kartoffels"
    "release"
    "rust"
  ];

  publishedAt = {
    y = 2025;
    m = 2;
    d = 17;
  };
}
