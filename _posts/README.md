# Publish a blog post

1. [Create a file in `_posts`](https://github.com/DengXianqi/dengxianqi.github.io/new/master/_posts) or upload a Markdown file to this folder.
2. Name it `YYYY-MM-DD-short-title.md`. Use the publication date and a short, unique name with lowercase letters and hyphens.
3. Start with a single `#` heading in English or Chinese. Leave a blank line before the first paragraph, which becomes the preview.
4. Commit to `master`. GitHub Pages updates the [blog](https://dengxianqi.github.io/blog/) and [feed](https://dengxianqi.github.io/feed.xml) automatically. Check the [deployment status](https://github.com/DengXianqi/dengxianqi.github.io/actions) if needed.

## Example

`_posts/2026-12-20-masking-notes.md` creates `/blog/2026/12/20/masking-notes/`.

```markdown
# Choosing which tokens to mask

Which parts of a molecular sequence should a model learn to predict together?

## A small example

Write the rest of the post here.
```

Edit the same file to update a post without changing its URL. Keep drafts outside `_posts` until they are ready. This site publishes future-dated posts immediately.

The four numbered sample posts and the 2199 sample are excluded from the build. Give your post a new filename.
