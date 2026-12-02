fw:

let
  inherit (fw.pkgs) lib;

  parse =
    file:
    let
      description = fw.content.photos.${file};
      paragraphs = lib.strings.splitString "\n\n" (lib.strings.trim description);

      name' = lib.strings.splitString "." file;
      name = (builtins.elemAt name' 0) + "." + (builtins.elemAt name' 1);

    in
    {
      inherit file;

      alt = builtins.head paragraphs;
      extra = lib.strings.concatStringsSep "\n\n" (builtins.tail paragraphs);

      date = {
        y = lib.toIntBase10 (builtins.substring 0 4 file);
        m = lib.toIntBase10 (builtins.substring 4 2 file);
        d = lib.toIntBase10 (builtins.substring 6 2 file);
      };

      link = "https://files.pwy.io/photos/${file}";
      thumb = "https://files.pwy.io/photos/${name}.thumb.jpg";
    };

in
map parse (builtins.sort (a: b: a > b) (builtins.attrNames fw.content.photos))
