fw:

let
  inherit (fw.pkgs) lib;

  objects =
    let
      render =
        { id, type, ... }:
        if type == "post" then
          (renderPost id)
        else if type == "talk" then
          (renderTalk id)
        else
          throw "unknown object type: ${type}";

      renderPost =
        postId:
        fw.components.postItem {
          inherit postId;
        };

      renderTalk =
        talkId:
        fw.components.talkItem {
          inherit talkId;
        };

    in
    map render (lib.lists.take 5 fw.content.objects);

  photos =
    let
      render = photo: ''
        <div class="photo-strip-item">
          <a href="${photo.link}" title="${lib.escapeXML photo.alt}">
            <img
              src="${photo.thumb}"
              alt="${lib.escapeXML photo.alt}"
              loading="lazy" />
          </a>

          <div class="photo-caption">
            ${fw.components.photoCaption { inherit photo; }}
          </div>
        </div>
      '';

    in
    map render (lib.lists.take 4 fw.gallery);

in
fw.components.page {
  id = "index";
  title = "pwy.io | Patryk Wychowaniec";
  layout = "index";

  body = ''
    ${fw.content.meta.about}
    ${fw.content.meta.contact}

    <hr>

    <h2 style="margin-bottom: 0.6em">
      Latest photos
    </h2>

    <section class="photo-strip">
      ${toString photos}
    </section>

    <p class="text-dim" style="margin-top: 0.6em; text-align: right">
      (<a href="/photos">see more</a>)
    </p>

    <hr>

    <h2 style="margin-bottom: 0.6em">
      Latest posts &amp; talks
    </h2>

    <section class="posts talks">
      ${toString objects}
    </section>

    <p class="text-dim" style="text-align: right">
      (see more <a href="/posts">posts</a> and <a href="/talks">talks</a>)
    </p>
  '';
}
