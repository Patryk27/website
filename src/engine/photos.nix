fw:

let
  index = {
    name = "index.html";
    path = import ./photos/index.nix fw;
  };

in
fw.pkgs.symlinkJoin {
  name = "photos";

  paths = [
    (fw.pkgs.linkFarm "photos" [ index ])
  ];
}
