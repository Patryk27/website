pkgs: {
  meta = import ./content/meta.nix;
  photos = import ./content/photos.nix;
  posts = import ./content/posts.nix pkgs;
  static = ./content/static;
  talks = import ./content/talks.nix pkgs;
}
