{
  title = "Mimalloc Cigarette: Losing one week of my life catching a memory leak";
  body = builtins.readFile ./body.html;

  description = ''
    How do you solve a memory heisenbug?
  '';

  publishedAt = {
    y = 2024;
    m = 8;
    d = 21;
  };
}
