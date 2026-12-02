fw:

let
  inherit (fw.pkgs) lib;

  renderPhoto = photo: ''
    <figure class="photo">
      <a href="${photo.link}">
        <img
          src="${photo.thumb}"
          alt="${lib.escapeXML photo.alt}"
          loading="lazy" />
      </a>

      <figcaption class="photo-caption">
        ${
          fw.components.photoCaption {
            inherit photo;
            withExtra = true;
          }
        }
      </figcaption>
    </figure>
  '';

in
fw.components.page {
  id = "photos";
  title = "~/photos";
  layout = "photos";

  body = ''
    <div class="photos">
      ${toString (map renderPhoto fw.gallery)}
    </div>
  '';
}
