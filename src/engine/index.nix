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

in
fw.components.page {
  id = "index";
  title = "pwy.io | Patryk Wychowaniec";
  layout = "index";

  body = ''
    ${fw.content.meta.about}
    ${fw.content.meta.contact}

    <hr>

    <h2 style="margin-bottom: 1em">
      Latest publications
    </h2>

    <section class="posts talks">
      ${toString objects}
    </section>

    <p class="text-dim">
      (see more <a href="/posts">posts</a> and <a href="/talks">talks</a>)
    </p>
  '';
}
