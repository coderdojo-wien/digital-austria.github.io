# Pages, images and templates

Rules for changing what visitors see, in addition to the "Content rules" in [AGENTS.md](../../AGENTS.md#content-rules), which cover personal data and photos of children.

## Images

Default to the page folder, as a Hugo page bundle.

| Location | Use for | Embed as |
| --- | --- | --- |
| Page folder, next to `index.md` | Images used on one page only | `{{< figure src="name.webp" alt="Alt text" >}}` or `![Alt text](name.webp)` |
| `static/img/` | Images used on several pages, or by config, data or templates, such as logos, partners, mentors and events | `/img/name.webp` |

- **Alt text:** write it in German and say what the image shows. For a linked image, name the link's target.
- **Files:** WebP for photos, SVG for logos, descriptive lowercase names, at most about 1600 px wide. The hooks reject new files over 5 MB.
- **Cover images:** set `cover.image` in the front matter, with `relative: true` for an image in the page folder. `hidden: true` keeps it out of the page itself.
- **Check:** look at new images in the preview. The build doesn't report a wrong path; the link check does, except for images only used in social media previews.
- **Rights:** use only images the maintainer supplied or approved, because rights and consent of the people shown must be cleared.
- **Existing images:** leave existing images where they are unless asked, because moving them changes their URLs.
- **`static/`:** only for files served unchanged at a fixed address, such as images shared across pages, favicons and `CNAME`.

## Search and AI visibility

Write for the reader first. Search engines and AI assistants both rely on clear, specific text that can be quoted on its own.

- **Title:** specific to the page and understandable without the menu around it.
- **Description:** give each page its own `description` in the front matter, around 150 characters. Without one, the page falls back to the generic site description.
- **Opening:** say in the first paragraph what the page offers, for whom and by whom.
- **Headings:** start at `##`, since the title is already the page's `#`. Use headings that name the topic or the reader's question.
- **Facts:** name dojos, places, dates and partners in the text, not only in images.
- **Links:** link related pages with `relref` and link text that names the target.
- **Moved pages:** keep URLs stable. If one must change, add the old path to `aliases` in the front matter.
- **Generated files:** the sitemap, `robots.txt` and the search index come from templates. Change the template or the config.
