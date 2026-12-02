fw:
{
  photo,
  withExtra ? false,
}:

let
  inherit (fw.pkgs) lib;

in
''
  ${photo.alt}
  ${lib.optionalString withExtra photo.extra}

  <span class="photo-caption-date">
    ${fw.components.date photo.date}
  </span>
''
