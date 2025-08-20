{
  title = "kruci: Post-mortem of a UI library";
  body = builtins.readFile ./body.html;
  assets = ./assets;

  description = ''
    Who didn't once want to roll their own user interface toolkit?
  '';

  tags = [
    "experiment"
    "post-mortem"
    "rust"
    "user-interface"
  ];

  publishedAt = {
    y = 2025;
    m = 8;
    d = 21;
  };
}
