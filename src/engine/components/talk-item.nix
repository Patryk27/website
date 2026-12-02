fw:
{ talkId }:

let
  talk = fw.content.talks.${talkId};

  resources = builtins.concatStringsSep ", " (
    map ({ label, link }: ''<a href="${link}">${label}</a>'') talk.resources
  );

in
''
  <article class="talk">
    <h3 class="talk-title">
      ${if talk ? link then ''<a href="${talk.link}">${talk.title}</a>'' else "${talk.title}"}
    </h3>

    <div class="talk-meta">
      <div class="talk-meta-time">
        ${fw.components.date talk.when} @ ${talk.where}
      </div>

      ${
        if talk ? resources then
          ''
            <div class="talk-meta-resources">
              ${resources}
            </div>
          ''
        else
          ""
      }
    </div>
  </article>
''
