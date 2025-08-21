{
  title = "kartoffels v0.6: Personal Roomba, Simplified API, Compression";
  body = builtins.readFile ./body.html;
  assets = ./assets;

  description = ''
    kartoffels is a game where you're given a potato and your job is to
    implement a firmware for it - what's changed in v0.6?
  '';

  tags = [
    "gamedev"
    "kartoffels"
    "release"
    "riscv"
    "rust"
  ];

  publishedAt = {
    y = 2024;
    m = 11;
    d = 20;
  };
}
