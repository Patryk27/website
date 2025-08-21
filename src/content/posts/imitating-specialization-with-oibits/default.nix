{
  title = "Imitating specialization with OIBITs";
  body = builtins.readFile ./body.html;

  description = ''
    Why does the code below compile?
  '';

  tags = [
    "cursed"
    "rust"
  ];

  publishedAt = {
    y = 2020;
    m = 10;
    d = 25;
  };
}
