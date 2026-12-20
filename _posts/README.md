# Publish a blog post

1. [Create a file in `_posts`](https://github.com/DengXianqi/dengxianqi.github.io/new/master/_posts) or copy [sample_template.md](sample_template.md).
2. Choose a unique filename ending in lowercase `blog.md`, such as `masking-blog.md`.
3. Write a single `#` heading in English or Chinese. Leave a blank line before the first paragraph. The blog lists the date and title of each post, grouped by year.
4. Commit to `master`. The [publishing workflow](https://github.com/DengXianqi/dengxianqi.github.io/actions/workflows/pages.yml) updates the [blog](https://dengxianqi.github.io/blog/) and [feed](https://dengxianqi.github.io/feed.xml).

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

In [Settings → Pages](https://github.com/DengXianqi/dengxianqi.github.io/settings/pages), set **Build and deployment → Source** to **GitHub Actions** once. The workflow uses the full Git history to supply dates before Jekyll builds the site. A plain local Jekyll build only sees posts that already have dates in their filenames.
