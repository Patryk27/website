{
  title = "Look Ma: My computer is talking! - Markov chains and N-grams";
  body = builtins.readFile ./body.html;

  description = ''
    Can we create a ChatGPT-like trinket under 200 lines of code?
  '';

  tags = [
    "markov-chains"
    "n-grams"
    "rust"
  ];

  publishedAt = {
    y = 2023;
    m = 3;
    d = 23;
  };
}
