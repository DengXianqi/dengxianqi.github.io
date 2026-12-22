# Publish a blog post

1. [Create a file in `_posts`](https://github.com/DengXianqi/dengxianqi.github.io/new/master/_posts) or copy [sample_template.md](sample_template.md).
2. Choose a unique filename ending in lowercase `blog.md`, such as `masking-blog.md`.
3. Start the Chinese post with a single `#` heading. Leave a blank line before the first paragraph. The blog lists posts newest first and shows only the titles, publication date and estimated reading time.
4. Commit to `master`. The [publishing workflow](https://github.com/DengXianqi/dengxianqi.github.io/actions/workflows/pages.yml) updates the [blog](https://dengxianqi.github.io/blog/) and [feed](https://dengxianqi.github.io/feed.xml).

## Optional English translation

Add `-en` immediately before `.md` in the same folder. Write the English title as the first `#` heading and the translated body below it. You can add the translation in a later commit.

| Chinese original | English translation |
| --- | --- |
| `2026-12-20-blog.md` | `2026-12-20-blog-en.md` |
| `masking-blog.md` | `masking-blog-en.md` |

The [Chinese index](https://dengxianqi.github.io/blog/) and [English index](https://dengxianqi.github.io/blog/en/) each list a post once. The English title opens the translation and the Chinese title opens the original. Readers can also switch languages above the article. Until you add a translation, only the Chinese title appears.

Each translation keeps the original date and has an `en/` URL under the original URL. Only the original enters the Atom feed. An English file without its matching original stays unpublished.

Reading time is estimated from the selected language, using 300 characters per minute for Chinese and the site's `words_per_minute` for English.

## Blog Categories

Set `categories` at the top of the Chinese Markdown file, before the title. The English translation inherits the full list unless its own front matter specifies `categories` or `category`. The header displays the first category (default `personal`) and the footer links to all assigned categories.

```markdown
---
categories: [personal, research, academic]
---

# 准备在下一年的尝试
```

## Dates and URLs

| Filename | Publication date | Result |
| --- | --- | --- |
| `2026-12-20-blog.md` | December 20, 2026 | `/blog/2026/12/20/blog/` |
| `masking-blog.md` | First Git commit for this file | `/blog/YYYY/MM/DD/masking-blog/` |
| `sample_template.md`, `2026-12-20-notes.md` | — | Visible in the repository only |

The workflow adds missing dates in its temporary checkout. Editing a post in place keeps its URL and date. This site publishes future-dated posts immediately. Keep private drafts out of this public repository.

## Example

```markdown
# Choosing which tokens to mask

Which parts of a molecular sequence should a model learn to predict together?

## A small example

Read about [my masking project](/research/#learned-masking) or see [all publications](/publications/).
```

## Site setup

In [Settings → Pages](https://github.com/DengXianqi/dengxianqi.github.io/settings/pages), set **Build and deployment → Source** to **GitHub Actions** once. To preview both languages locally, run `ruby .github/prepare-blog.rb` in a fresh disposable checkout with full Git history before running Jekyll. The script creates dated copies and a temporary `_translations` collection.
