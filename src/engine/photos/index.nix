fw:

let
  inherit (fw.pkgs) lib;

  getPhotoDate = photoFile: {
    y = lib.toIntBase10 (builtins.substring 0 4 photoFile);
    m = lib.toIntBase10 (builtins.substring 4 2 photoFile);
    d = lib.toIntBase10 (builtins.substring 6 2 photoFile);
  };

  renderPhoto =
    photoFile:
    let
      photoDescription = fw.content.photos."${photoFile}";
      photoParagraphs = lib.strings.splitString "\n\n" (lib.strings.trim photoDescription);
      photoAlt = builtins.head photoParagraphs;
      photoExtra = lib.strings.concatStringsSep "\n\n" (builtins.tail photoParagraphs);

      photoFileName' = lib.strings.splitString "." photoFile;
      photoFileName = (builtins.elemAt photoFileName' 0) + "." + (builtins.elemAt photoFileName' 1);

      photoLink = "https://files.pwy.io/photos/${photoFile}";
      photoThumbLink = "https://files.pwy.io/photos/${photoFileName}.thumb.jpg";

    in
    ''
      <figure class="photo">
        <a href="${photoLink}">
          <img
            src="${photoThumbLink}"
            alt="${lib.escapeXML photoAlt}"
            loading="lazy" />
        </a>

        <figcaption>
          ${photoAlt}
          ${fw.components.date (getPhotoDate photoFile)}
          ${lib.optionalString (photoExtra != "") "· ${photoExtra}"}
        </figcaption>
      </figure>
    '';

  photoNames = builtins.sort (a: b: a > b) (builtins.attrNames fw.content.photos);

in
fw.components.page {
  id = "photos";
  title = "~/photos";
  layout = "photos";

  body = ''
    <div class="photos">
      ${toString (builtins.map renderPhoto photoNames)}
    </div>
  '';
}
