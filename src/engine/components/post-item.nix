fw:
{ postId }:

let
  post = fw.content.posts.${postId};

in
''
  <article class="post">
    <h3 class="post-title">
      <a href="/posts/${postId}">
        ${post.title}
      </a>
    </h3>

    <div class="post-meta">
      <div class="post-meta-time">
        ${fw.components.date post.publishedAt}
      </div>
    </div>

    <div class="post-description">
      <p>
        ${post.description}
      </p>
    </div>
  </article>
''
