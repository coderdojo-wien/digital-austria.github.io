# Hugo and PaperMod upgrade, Hugo conventions and an English version

Research for [issue #23](https://github.com/coderdojo-wien/digital-austria.github.io/issues/23), as of 24 December 2026. No upgrade is part of it.

How to read the evidence:

- **Tested** means built, checked or viewed for this research. The [test section](#what-was-tested) says how.
- **Inferred** marks a conclusion that no source states and no test shows.
- Links to this repo, Hugo and PaperMod point to fixed commits, so line numbers stay right.

## Recommendation

1. **Hugo: move to 0.173.0**, or to a later 0.173.x if one is out by then. Nothing on this site breaks.
2. **PaperMod: pin `2ede2cd`** of 20 December 2026. Its demo deployed successfully, and it needs Hugo 0.158.0 or later, as today.
3. **Do both in one pull request, as two commits**, Hugo first. Neither upgrade needs the other. Separate commits keep the differences readable.
4. **Then clean up in separate, small pull requests**, see the [follow-ups](#proposed-follow-up-issues). `footer.html` and about half of the theme settings can go. `extend_head.html` and `index_profile.html` stay.
5. **Setup: the site is already close to Hugo's current practice.** Rename `config.yaml` to `hugo.yaml` and use `menus` with `pageRef`. Keep YAML, one config file, `static/img` and the Git submodule.
6. **English: technically ready, but wait for the theme decision in [#13](https://github.com/coderdojo-wien/digital-austria.github.io/issues/13).** Translate by file name (`index.en.md`). German addresses stay as they are. Most of the effort is writing and maintaining the texts.

### Before or after the theme decision (#13)

| Work | When | Reason |
| --- | --- | --- |
| Upgrade Hugo and PaperMod | Before | Small and tested. Only the [search](#search) changes visibly: more precise, but stricter |
| Fix the bugs listed [below](#bugs-found-on-the-way) | Before | Visitors and search engines see them today |
| Remove dead settings and `footer.html` | Before | Less to carry into another theme |
| Rename to `hugo.yaml`, `menus` with `pageRef`, archetypes | Before | Independent of the theme |
| Data shape for English texts | With [#17](https://github.com/coderdojo-wien/digital-austria.github.io/issues/17) | The schema should allow it from the start |
| English config, menus, templates and pages | After | Settings and switcher depend on the theme; the texts don't |
| Own `header.html` for a better language switcher | After, if PaperMod stays | One more theme file to maintain |

## Hugo 0.169.0 to 0.173.0

### Which version

- The same site comes out of 0.172.4 and 0.173.0, apart from the `generator` tag. **Tested.**
- Four security fixes are only in 0.173.0. The two rated high concern malicious themes and modules: [GHSA-c5wr-hxc2-hqgj](https://github.com/gohugoio/hugo/security/advisories/GHSA-c5wr-hxc2-hqgj) and [GHSA-g5m6-2h97-7v27](https://github.com/gohugoio/hugo/security/advisories/GHSA-g5m6-2h97-7v27). The risk here is low, because the site builds the association's own content with one pinned theme and no Hugo modules.
- 0.173.0 is two days old. [0.170.1](https://github.com/gohugoio/hugo/releases/tag/v0.170.1), [0.171.1](https://github.com/gohugoio/hugo/releases/tag/v0.171.1) and [0.172.1](https://github.com/gohugoio/hugo/releases/tag/v0.172.1) each followed within five days of their .0 release, so a 0.173.1 is likely (**inferred**). [0.172.4](https://github.com/gohugoio/hugo/releases/tag/v0.172.4) is the fallback.
- No open issue found against 0.173.0 affects this site.

### Changes that matter here

| Change | Version | Effect on this site | Action |
| --- | --- | --- | --- |
| The extended edition is gone; the old archive names remain as aliases | [0.170.0](https://github.com/gohugoio/hugo/releases/tag/v0.170.0), [`hugoreleaser.yaml`](https://github.com/gohugoio/hugo/blob/v0.173.0/hugoreleaser.yaml#L46-L56) | None yet. The CI action still finds its file ([source](https://github.com/peaceiris/actions-hugo/blob/v3.3.0/src/get-url.ts)) | Remove `extended: true` from [`.github/workflows/checks.yml`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/.github/workflows/checks.yml#L111), update `AGENTS.md` |
| Hugo's own link render hook is on by default | [0.171.0](https://github.com/gohugoio/hugo/releases/tag/v0.171.0), [`c9ac14cd`](https://github.com/gohugoio/hugo/commit/c9ac14cd2e30150d4d934e9b28f74cfb90cfcac7) | One PDF link in [`content/projects/danubecamp-2024/index.md`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/content/projects/danubecamp-2024/index.md#L29) becomes root-relative, same target | None |
| New version of the CSS minifier | [0.171.0](https://github.com/gohugoio/hugo/releases/tag/v0.171.0), [`871a970b`](https://github.com/gohugoio/hugo/commit/871a970be4d76825609761004c5943a7914cddf7) | Fewer spaces in CSS colours | None |
| Shortcode output inside HTML attributes is escaped | [0.171.1](https://github.com/gohugoio/hugo/releases/tag/v0.171.1) | `relref` links are unchanged | None |
| `errorf` stops the build at once | [0.173.0](https://github.com/gohugoio/hugo/releases/tag/v0.173.0) | None; the theme uses it only for its version check, [`baseof.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/baseof.html#L1-L3) | None |
| Language keys deprecated in 0.158.0 now fail the build, [`59e45183`](https://github.com/gohugoio/hugo/commit/59e45183059452e9aeb0b9e6d3129c9aaf8b17e7) | 0.173.0 | None today, because the site uses `locale` | For English, use `label` and `locale` |
| `disableDefaultLanguageRedirect` deprecated | [0.172.0](https://github.com/gohugoio/hugo/releases/tag/v0.172.0) | Not used | Use `disableDefaultSiteRedirect` |
| `translationKey` and `imaging.exif` deprecated | [0.173.0](https://github.com/gohugoio/hugo/releases/tag/v0.173.0) | Not used | Don't start using them |
| Built-in search, experimental and off by default | [0.172.0](https://github.com/gohugoio/hugo/releases/tag/v0.172.0) | None | An option for #13 |

The remaining notes of the eleven releases (0.170.0 to 0.173.0) cover features this site doesn't use, such as Sass, roles, segments, math and the module commands.

### Deprecations

Hugo announces a deprecation at info level for three minor versions, warns for the next twelve, and then fails the build ([`hugo.go`](https://github.com/gohugoio/hugo/blob/v0.173.0/common/hugo/hugo.go#L357-L380)). Version 0.173.0 therefore fails on everything deprecated up to 0.158.0.

The site and both theme versions log no deprecation, even with `--logLevel info`. **Tested.**

## PaperMod `1181196` to `2ede2cd`

- `2ede2cd` was the tip of `master` on 24 December 2026. Its [demo deployment](https://github.com/adityatelange/hugo-PaperMod/actions/runs/50633146749) succeeded, with Hugo 0.172.4.
- The minimum Hugo version is 0.158.0 at both commits ([`theme.toml`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/theme.toml#L57)).
- No open issue reports a regression since `1181196`. The commits are only days old, so that says little.

| Commit | Change | Effect on this site |
| --- | --- | --- |
| [`e7295f3`](https://github.com/adityatelange/hugo-PaperMod/commit/e7295f36c2a2746245332ee57c06ff99afb64e98) | Own search instead of Fuse.js; new `index.json` | Visible, see [Search](#search) |
| [`cc79eaf`](https://github.com/adityatelange/hugo-PaperMod/commit/cc79eaff97c886ed04709fb3dbae8d57e503e873) | Removes old head tags: `keywords`, `X-UA-Compatible`, `mask-icon`, tile colour | Tags gone from all 50 full pages. The viewport tag loses `shrink-to-fit=no` |
| [`897ef7a`](https://github.com/adityatelange/hugo-PaperMod/commit/897ef7a6d3e238ece831e56c25160b1673469e63) | Footer script leaves links without a target to the browser | Not active here, because our `footer.html` hides it |
| [`fddd3ab`](https://github.com/adityatelange/hugo-PaperMod/commit/fddd3abd4ec201f782a951c4db28e06970d5f86c) | Width and height on Markdown images | On images in page folders; steadier page loading |
| [`c97b4a9`](https://github.com/adityatelange/hugo-PaperMod/commit/c97b4a9bcfa2701724548492e09b0ef11246e311) | Loads the main cover image first | On cover images |
| [`2ede2cd`](https://github.com/adityatelange/hugo-PaperMod/commit/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227) | Keeps the aspect ratio of sized images | None visible |
| [`7f5e10e`](https://github.com/adityatelange/hugo-PaperMod/commit/7f5e10ed0b609cc0cb01b3743adabc7e57459dce), [`2d21482`](https://github.com/adityatelange/hugo-PaperMod/commit/2d214825ab51d6ffa0fa7dea8093e47e25f8162a) | Search index loads earlier, search reacts faster | Search only |
| [`8915664`](https://github.com/adityatelange/hugo-PaperMod/commit/891566425463e82ea5a1fea102dc2067c46a8a30) | `.Keywords` instead of deprecated `.Params.keywords` | None |
| [`c3761df`](https://github.com/adityatelange/hugo-PaperMod/commit/c3761df54d934294b73b28d0fcbcccac363f2bd5) | Keeps code text in the structured data | None seen |
| [`101dc9d`](https://github.com/adityatelange/hugo-PaperMod/commit/101dc9dcdcc6efa1f7ec9a7df91f931490a31479), [`acf024d`](https://github.com/adityatelange/hugo-PaperMod/commit/acf024d746f864c733982ffa126cfefe522857e5), [`5d6f4a8`](https://github.com/adityatelange/hugo-PaperMod/commit/5d6f4a8437a68f89d70fe3e3cac5ee8929069cd9) | Faster builds | None |

### Search

Fuse.js found loosely similar text. The new search requires every word to occur in a page, and it allows typos only when nothing matches, and only in titles and tags ([`fastsearch.js`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/assets/js/fastsearch.js)).

Hits in the browser with today's `fuseOpts` still in place. **Tested.**

| Query | Today | New |
| --- | --- | --- |
| eltern | 15 | 3 |
| mentor | 15 | 7 |
| ehrenamt | 7 | 3 |
| Eltren (typo) | 14 | 1, the right one |
| Sponsering (typo) | 4 | 1, the right one |

Results get more precise, but two things are lost. **Weigh this before merging.** These counts come from both search engines, run outside the browser:

- **Other word forms no longer match.** "anmelden" found 13 pages and now finds none, because the pages say "Anmeldung". "weihnachten" found 4 and now finds none.
- **Typos are forgiven only in titles and tags.** "programieren" found 9 pages and now finds none.

Adding such words as `tags` to the right pages brings them back, once `fuseOpts.keys` is removed (**inferred**).

## Verdicts: overrides and own templates

Only `footer.html` changed upstream between the two commits. The other two overridden files are identical there.

| File | Verdict | Reason |
| --- | --- | --- |
| [`layouts/_partials/footer.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/footer.html) | **Remove** | The only change of ours is the Impressum link, lines 8 to 10. The theme now offers `params.footer.text` for it ([`footer.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/footer.html#L3-L15)). Our copy also misses [`897ef7a`](https://github.com/adityatelange/hugo-PaperMod/commit/897ef7a6d3e238ece831e56c25160b1673469e63): a link to a missing anchor stays dead. No page has such a link today |
| [`layouts/_partials/index_profile.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/index_profile.html) | **Keep, clean up** | Adds the dojo logos, events and the international section. The theme has no hook after the profile block ([`list.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/list.html#L3-L5)). The logos show at 150×150, because the template reads `imageWidth` and `imageHeight`, not the configured `width` and `height` |
| [`layouts/_partials/extend_head.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/extend_head.html) | **Keep, change line 6** | This file is the theme's hook for additions. The SVG icon and the manifest don't duplicate anything in [`head.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/head.html#L50-L54) |
| [`layouts/_partials/events.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/events.html) | **Keep, fix** | See [bugs](#bugs-found-on-the-way) |
| [`layouts/_partials/coderdojo_international.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/coderdojo_international.html) | **Keep, fix** | See [bugs](#bugs-found-on-the-way) |
| [`layouts/_partials/cookie-consent.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/cookie-consent.html) | **Keep, off** | Unused on purpose; AGENTS.md says not to re-enable it. The maintainer can delete it together with its CSS, without a change to the pages |
| [`layouts/_shortcodes/bankdetails.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_shortcodes/bankdetails.html) | **Keep** | Works. Its Bootstrap classes have no CSS |
| [`layouts/_shortcodes/mentors.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_shortcodes/mentors.html) | **Keep, fix** | See [bugs](#bugs-found-on-the-way). The theme's icon file still has all icons used |

The replacement for `footer.html` (**tested**):

```yaml
params:
  footer:
    text: "[Impressum](/page/imprint/)"
```

About line 6 of `extend_head.html`: Hugo still runs template code inside an HTML comment, and its [documentation](https://gohugo.io/templates/introduction/#comments) advises against it. The cookie partial therefore runs in every build, but nothing of it reaches the pages. `{{/* partial "cookie-consent.html" . */}}` stops that, and the banner stays off.

### CSS in `assets/css/extended/`

| File | Verdict | Reason |
| --- | --- | --- |
| [`assets/css/extended/profile-mode.css`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/assets/css/extended/profile-mode.css) | **Keep** | Without it the theme crops the dojo logos to circles ([`profile-mode.css`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/assets/css/common/profile-mode.css#L20-L22)) |
| [`assets/css/extended/mentors.css`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/assets/css/extended/mentors.css) | **Keep** | Still needed. Its two-column layout works once the shortcode is fixed. `flex-basis` on the image does nothing and can go |
| [`assets/css/extended/cookie-consent.css`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/assets/css/extended/cookie-consent.css) | **Keep with the partial** | Dead weight while the banner is off (538 bytes). Remove both or neither |

## Verdicts: theme settings in `config.yaml`

"Default" means that the value equals the theme's own. All "Remove" rows were removed together. Beyond the differences named here, only the form of the Impressum link and the footer script changed. **Tested.**

### Settings under `params`

| Key | Read by | Verdict |
| --- | --- | --- |
| `env` (commented out) | [`head.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/head.html#L3) | **Remove** the comment; `hugo build` is production already |
| `title` | Fallback for the site title | **Remove**, duplicate |
| `description` | [`head.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/head.html#L13-L16) | **Keep** |
| `keywords` | Nobody since [`cc79eaf`](https://github.com/adityatelange/hugo-PaperMod/commit/cc79eaff97c886ed04709fb3dbae8d57e503e873) | **Remove** |
| `author: Me` | [`author.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/author.html) | **Update**: "Me" appears on every page without its own `author`. The maintainer chooses the name |
| `images` | Only the first entry, [`get-page-images.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/templates/_funcs/get-page-images.html) | **Update**: keep one entry |
| `DateFormat` | [`post_meta.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/post_meta.html#L4) | **Remove**: shows "Mai 17, 2023". The default follows the language: "17. Mai 2023" |
| `defaultTheme`, `disableThemeToggle` | [`baseof.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/baseof.html), [`header.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/header.html) | **Remove**, default |
| `ShowReadingTime`, `ShowWordCount` | [`post_meta.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/post_meta.html) | **Keep**; [#16](https://github.com/coderdojo-wien/digital-austria.github.io/issues/16) decides where they show |
| `ShowShareButtons`, `ShowPostNavLinks` | [`single.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/single.html) | **Keep**; see #16 |
| `ShareButtons: []` | [`share_icons.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/share_icons.html) | **Remove**: an empty list means all buttons, not none |
| `ShowBreadCrumbs` | [`breadcrumbs.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/breadcrumbs.html) | **Keep** |
| `ShowCodeCopyButtons` | [`footer.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/footer.html) | **Keep** |
| `ShowRssButtonInSectionTermList` | [`list.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/list.html) | **Keep** |
| `UseHugoToc`, `showtoc` | [`toc.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/toc.html), [`single.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/single.html) | **Keep** |
| `disableSpecial1stPost` | [`list.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/list.html) | **Remove**, no effect in profile mode |
| `disableScrollToTop`, `comments`, `hidemeta`, `hideSummary`, `tocopen` | Footer, single, list and TOC templates | **Remove**, default |
| `mainSections` | [`main-section-pages.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/templates/_funcs/main-section-pages.html) | **Keep** |
| `assets.msapplication-TileColor` | Nobody; the old theme expected another spelling | **Remove** the whole `assets` block |
| `label.icon`, `label.iconHeight`, `label.text` | [`header.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/header.html#L4-L25) | **Keep** |
| `profileMode.enabled`, `title`, `subtitle`, `buttons`, `subImages` | [`layouts/_partials/index_profile.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/index_profile.html) | **Keep** |
| `profileMode.imageUrl`, `imageWidth`, `imageHeight`, `imageTitle` | Only the theme file that ours replaces | **Remove** |
| `profileMode.subImages` `width`, `height` | Nobody | **Remove** |
| `homeInfoParams` | [`list.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/list.html), not in profile mode | **Remove**, sample text |
| `socialIcons` | [`social_icons.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/social_icons.html) | **Keep** |
| `analytics` | [`head.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/head.html#L18-L28) | **Remove**, empty |
| `cover.linkFullImages` | [`cover.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/cover.html) | **Remove**, default |
| `editPost.URL`, `editPost.appendFilePath` | [`edit_post.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/edit_post.html) | **Keep** |
| `editPost.Text` | [`edit_post.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/edit_post.html) | **Remove**: the theme has a translated text, "Bearbeiten". A fixed one would also appear on English pages |
| `fuseOpts.shouldSort`, `location`, `distance`, `threshold`, `minMatchCharLength` | Nobody any more | **Remove** |
| `fuseOpts.isCaseSensitive` | [`fastsearch.js`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/assets/js/fastsearch.js), as an old name | **Remove**, default |
| `fuseOpts.keys` | [`index.json`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/index.json#L10), as an old name | **Remove**: leaves tags out of the search and matches addresses instead. The default is title, tags and content |

### Settings outside `params` that the theme needs

| Key | Verdict | Reason |
| --- | --- | --- |
| `outputs.home` with JSON | **Keep** | The search needs `index.json` |
| `markup.highlight.noClasses: false` | **Keep** | The theme's code colours need it ([`stylesheet.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/templates/stylesheet.html)) |
| `privacy.googleAnalytics.disable` | **Keep** | The theme still calls Hugo's Analytics template ([`head.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/head.html#L149-L151)) |

### Front matter

Six pages combine `cover.relative: true` with an address such as `/img/logo.webp`. The theme then builds a wrong address for the social media preview ([`opengraph.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/templates/opengraph.html#L38-L42)). On the live site, the preview image of `/dojos/wien/` is a 404. **Tested.**

**Remove `relative: true`** on both dojo pages, `about`, `kispecial`, `xmas-8ball` and the 2023 post. **Keep** it where the image is in the page folder. The remaining keys (`cover.hidden`, `alt`, `caption`, `placeholder`, `weight`) still work.

`author: Daniel` on two pages is fine. The empty `author:` in the 2023 post does nothing and can go.

## Verdicts: setup compared with Hugo's conventions

### Configuration

| Topic | Hugo's convention | Verdict | Reason |
| --- | --- | --- | --- |
| `config.yaml` | `hugo.toml`, `hugo.yaml` or `hugo.json` ([docs](https://gohugo.io/configuration/introduction/#configuration-file)) | **Adopt** `hugo.yaml` | Same output byte for byte (**tested**). `config.*` still works and isn't deprecated ([`configLoader.go`](https://github.com/gohugoio/hugo/blob/v0.173.0/config/configLoader.go#L33-L36)). Two mentions in AGENTS.md need the new name, and `menu.main` there becomes `menus.main` |
| YAML | TOML, YAML and JSON are equal; new projects start with TOML ([docs](https://gohugo.io/commands/hugo_new_project/)) | **Keep** | Workflows and front matter are YAML too, and a hook checks it |
| One file | One file or `config/_default/` ([docs](https://gohugo.io/configuration/introduction/#configuration-directory)) | **Keep** | About 130 lines after the cleanup, without comments. Look at it again if English menus make it hard to read |
| No environment overrides | `config/production/` and so on | **Keep** | Nothing differs between environments |
| Demo values and commented blocks | Set only what differs from the defaults ([docs](https://gohugo.io/configuration/introduction/#sensible-defaults)) | **Adopt** | Remove the commented `copyright`, `build…`, `author` list, `cv` icon, extra menu entries, highlight options, `assets`, `cover` and `analytics` lines, and the Fuse.js link. Leave `services.googleAnalytics`: it belongs to the cookie decision |
| `defaultContentLang` | Unknown key; the real one is `defaultContentLanguage` ([docs](https://gohugo.io/configuration/all/)) | **Adopt** (remove) | Hugo ignores unknown keys silently (**tested**) |
| `pygmentsUseClasses` | Old key, ignored when `noClasses` is set ([`config.go`](https://github.com/gohugoio/hugo/blob/v0.173.0/markup/highlight/config.go#L220-L222)) | **Adopt** (remove) | Duplicate |
| `menu` | `menus` ([docs](https://gohugo.io/configuration/menus/)) | **Adopt** | The old spelling still works |
| `url` in menu entries | `pageRef` for own pages, `url` for others ([docs](https://gohugo.io/configuration/menus/)) | **Adopt** | Same pages, and entries follow the language. `/search` becomes `/search/`, which saves a redirect (**inferred**). Set `title` too, otherwise the hover text changes to the page title |
| No `timeZone` | Zone for dates without an offset, UTC by default ([docs](https://gohugo.io/configuration/all/#timezone)) | **Adopt** `Europe/Vienna` | Changes nothing today. Later, events can leave out `+0100` or `+0200` |
| `locale: "de-at"` | Same key; `de-AT` is the usual spelling | **Adopt** `de-AT` | Cosmetic: changes the case in feeds, `og:locale` and redirect pages |
| `mainSections` under `params` | Top level | **Keep** | Hugo reads both, and the theme reads `params` |
| Comment on `minifyOutput` | – | **Keep**, update the version | Still true with 0.173.0 (**tested**) |
| `baseURL`, `defaultContentLanguage`, `title`, `theme`, `pagination`, `capitalizeListTitles`, `enableGitInfo`, `enableRobotsTXT`, `minify.disableXML` | Current keys | **Keep** | No difference. `defaultContentLanguage: de` also keeps German at the root once there is English |

### Folders, templates and content

| Topic | Hugo's convention | Verdict | Reason |
| --- | --- | --- | --- |
| `layouts/_partials`, `layouts/_shortcodes` | The same ([docs](https://gohugo.io/templates/types/)) | **Keep** | Current structure |
| Sections and page folders | Page bundles ([docs](https://gohugo.io/content-management/page-bundles/)) | **Keep** | Matches. Renaming `page/` would change addresses |
| Tags and categories | Can be turned off ([docs](https://gohugo.io/configuration/taxonomies/)) | **Keep** | Thin pages, but removing them breaks public addresses |
| Empty `.gitignore` in `data/`, `assets/`, `resources/` | – | **Adopt** (remove) | The folders have content, or Hugo creates them |
| Unused files in `static/` | Everything there is published as it is ([docs](https://gohugo.io/getting-started/directory-structure/)) | **Adopt** (remove), once the maintainer agrees | An old copy in `static/documents/` (`.pdf.old`), three portraits, four logos, `browserconfig.xml`, and after the upgrade `safari-pinned-tab.svg`. No page links them. Removing them ends their public addresses |
| `hugo.Data` | The same ([docs](https://gohugo.io/functions/hugo/data/)) | **Keep** | `site.Data` is the deprecated form |
| Events and mentors as data files | Content adapters can create pages from data ([docs](https://gohugo.io/content-management/content-adapters/)) | **Keep** | They are lists on one page, not pages |
| HTML comments in templates | `{{/* */}}` ([docs](https://gohugo.io/templates/introduction/#comments)) | **Adopt** | Also stops the cookie partial from running |
| Raw date in the event markup | ISO 8601 with offset ([Google](https://developers.google.com/search/docs/appearance/structured-data/event)) | **Adopt** | Print it with `time.Format`. Needed once events drop their offset |
| `rawhtml` shortcode | Not part of Hugo; comes from the theme | **Keep** | One page uses it. Copy it if the theme changes |
| Raw HTML in Markdown | Off by default ([docs](https://gohugo.io/configuration/markup/#rendererunsafe)) | **Keep** off | One `<br/>` in [`content/infos/eltern/index.md`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/content/infos/eltern/index.md#L75) causes the only build warning. Remove that tag |
| `relref` | Plain Markdown links work through the link hook; the docs call `relref` obsolete for them ([docs](https://gohugo.io/shortcodes/relref/)) | **Keep** | It fails the build when a page is missing |
| `archetypes/post.md` | File name equals the section ([docs](https://gohugo.io/content-management/archetypes/)) | **Adopt** `posts.md` | Today `hugo new content posts/…` uses `default.md` |
| `.Name` in archetypes | `.File.ContentBaseName` ([docs](https://gohugo.io/content-management/archetypes/)) | **Adopt** | The old form works, but is no longer documented |
| Archetype folders | Can create page folders with files ([docs](https://gohugo.io/content-management/archetypes/#leaf-bundles)) | **Keep** without | `hugo new content posts/x/index.md` already creates a folder |

### Images

| Topic | Hugo's convention | Verdict | Reason |
| --- | --- | --- | --- |
| Shared images in `static/img/` | Shared images go in `assets/`, or `static/` is mounted there ([docs](https://gohugo.io/render-hooks/images/)) | **Keep** | See below |
| `figure` from the theme | Hugo's version also finds shared images ([docs](https://gohugo.io/shortcodes/figure/)) | **Keep** | Another override would only add work |
| Image processing | Resize in the build | **Keep** as is | The theme already does it for cover images in page folders |

The home page loads a 4268×4268 px dojo logo of 242 KB and shows it at 150×150. `index_profile.html` could resize it, but looks only in `assets/`.

Mounting `static/img` to `assets/img` shrinks that logo to 4 KB (**tested**). It also shrinks the header logo on every page to exactly 35 px high ([`header.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/header.html#L10-L21)), which will look soft on phones with sharp screens (**inferred**). Replacing the one oversized file with a version around 600 px wide, under the same name, is simpler and has no side effect.

### Theme: submodule or Hugo module

**Keep the submodule.**

| Point | Submodule | Hugo module |
| --- | --- | --- |
| Needs | Git | Git and Go ([docs](https://gohugo.io/hugo-modules/use-modules/)) |
| Preview with the run scripts | Theme is on disk | Each start would download the theme again, unless it is vendored or cached (**inferred**) |
| Dependabot | Moves to the newest commit ([source](https://github.com/dependabot/dependabot-core/blob/main/git_submodules/lib/dependabot/git_submodules/file_parser.rb)) | Follows tagged versions, and PaperMod has no usable ones ([issue](https://github.com/dependabot/dependabot-core/issues/3017)) |
| Security | – | Exposed to [GHSA-g5m6-2h97-7v27](https://github.com/gohugoio/hugo/security/advisories/GHSA-g5m6-2h97-7v27) before 0.173.0, because `enableGitInfo` is on |

- **Adopt:** remove the leftover `themes/doors` entry from [`.gitmodules`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/.gitmodules#L1-L3).
- **Keep** updating the theme by hand. Dependabot checks neither the demo deployment nor the minimum Hugo version.

### Build

| Topic | Hugo's [Pages workflow](https://gohugo.io/host-and-deploy/deploy-to-github-pages/) | Verdict | Reason |
| --- | --- | --- | --- |
| No `--gc` and no cache | Uses both | **Keep** | CI starts empty, and a build takes seconds |
| `--cleanDestinationDir` | – | **Keep** | Only the config key is deprecated, not the flag ([`load.go`](https://github.com/gohugoio/hugo/blob/v0.173.0/config/allconfig/load.go#L209-L214)) |
| No `--printPathWarnings` | – | **Keep** without | It finds nothing today (**tested**) |
| No `--panicOnWarning` | – | **Keep** without | A new deprecation would block every pull request |

How to deploy is [#12](https://github.com/coderdojo-wien/digital-austria.github.io/issues/12).

## English version

Whether to offer English, and which pages, stays the maintainer's decision.

### What Hugo and PaperMod offer

| Part | Behaviour |
| --- | --- |
| Addresses | German stays at the root, English goes under `/en/` ([docs](https://gohugo.io/configuration/languages/)). All 201 German files keep their address (**tested**) |
| Language switcher | In the header, but it always leads to the other language's **home page** ([`header.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/header.html#L58-L80)). A translated page also has a link to its translation under the title |
| Interface texts | German and English are complete, 10 texts each ([`de.yaml`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/i18n/de.yaml), [`en.yaml`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/i18n/en.yaml)). A few are fixed in English, such as "Toggle theme" |
| Menus | One per language ([docs](https://gohugo.io/configuration/menus/)) |
| Search and RSS | One per language, with that language's pages only. The search needs its own `search.en.md` (**tested**) |
| Sitemap | `/sitemap.xml` becomes an index of `/de/sitemap.xml` and `/en/sitemap.xml` ([docs](https://gohugo.io/templates/sitemap/)) |
| `hreflang` | Correct on translated pages, in both directions ([`head.html`](https://github.com/adityatelange/hugo-PaperMod/blob/2ede2cdb9cdbfffdf2419a40d238bc80dd87c227/layouts/_partials/head.html#L60-L62)). No `x-default`, which Google [suggests](https://developers.google.com/search/docs/specialty/international/localized-versions) for other languages. The sitemaps have their own `hreflang` with the full locale, such as `en-GB`, while the pages say `en` (**tested**) |
| 404 page | GitHub Pages serves only the German one, for `/en/…` too (**tested** on the live site) |

New files outside `/en/` are `/de/index.html`, a redirect to `/`, and `/de/sitemap.xml`.

### File name or folder

**By file name:** `index.en.md` next to `index.md`.

- The German files stay where they are. The [folder method](https://gohugo.io/content-management/multilingual/) would move all of them.
- Both versions and their images sit together, so a missing or outdated translation is easy to see.
- English addresses come from `slug`: `/infos/eltern/` can become `/en/infos/parents/`. Don't use `translationKey`.

### Recommended setup

This builds and passes the link check, on top of the cleaned-up settings. **Tested** with one page plus the search. With both lists empty, the English home page has no logos and no buttons. The events and the CoderDojo section stay German until their texts move to `i18n/`.

```yaml
markup:
  goldmark:
    duplicateResourceFiles: true # otherwise figure images are missing on English pages

languages:
  de:
    label: Deutsch
    weight: 1
  en:
    label: English
    locale: en-GB
    weight: 2
    params:
      description: "…"
      footer:
        text: "[Imprint (German)](https://digital-austria.at/page/imprint/)"
      profileMode:
        subtitle: "…"
        buttons: [] # own list, replaces the German one
        subImages: [] # same
    menus:
      main:
        - { identifier: about, name: about us, title: about us, pageRef: /page/about, weight: 10 }
        - { identifier: offering, name: sponsoring (German), title: sponsoring (German), pageRef: /page/sponsor, url: "https://digital-austria.at/page/sponsor/", weight: 20 }
        - { identifier: search, name: search, title: search, pageRef: /search, weight: 80 }
```

Pitfalls, all **tested**:

- With only `languages` and one page added, the link check reports 32 errors: the German menu and home page links don't exist under `/en/`.
- A `relref` to a page without a translation fails the build. A plain Markdown link leads to the German page.
- A menu entry with `pageRef` to a page without a translation leads to `/en/`. Neither Hugo nor the link check reports it. Set `url` to the full German address as well: Hugo [uses it](https://gohugo.io/configuration/menus/) until the translation exists. Then only the "(German)" has to go.
- A section without `_index.en.md` gets an automatic title, such as "pages".
- `languageName` and `languageCode`, still found in many guides, fail the build with 0.173.0.

### What has to change here

| Place | Change |
| --- | --- |
| `events.html` | Move "Termine", "bis" and the description to `i18n/`. Dates already follow the language |
| `coderdojo_international.html` | Two paragraphs per language, and an alt text |
| `bankdetails.html` | Heading, alt text and the German PayPal button |
| `index_profile.html`, `mentors.html` | No fixed texts. `mentors.html` needs one line for the data shape below |
| `extend_head.html` | Add `x-default` for translated pages |
| `config.yaml` | English description, home page texts, buttons, logo links, footer and menu, as shown above |
| `data/events.json` | `sessionname`, and `eventname` for special events |
| `data/mentors.json` | `title`, four values |
| `content/` | `index.en.md` per translated page, `_index.en.md` per section used, `search.en.md` |
| `static/` | Nothing |

For the data files, an optional `en` block holds only what differs. Everything else stays shared:

```json
{
  "eventname": "Weihnachtswerkstatt",
  "sessionname": "Anmelden",
  "en": { "eventname": "Christmas workshop", "sessionname": "Register" }
}
```

Existing files stay valid, so this is a compatible change under [CODING_STANDARDS.md](../../CODING_STANDARDS.md) (**inferred**). The schema in #17 should allow the block. It was tested for events, not for mentors.

Two pages are partly or fully in English already, though marked as German: `danubecamp-2024` and the description of `dojos/wien`.

### Pages without a translation

Visitors of a German page notice only the new switcher in the header, which leads to the English home page. For the gaps on the English side:

| Option | Verdict | Reason |
| --- | --- | --- |
| Leave the page out and link to the German one, marked "(German)" | **Recommended** | Clear for readers, no mixed pages |
| Show German pages in English lists, through `sites.complements` ([docs](https://gohugo.io/content-management/content-dimensions/)) | Possible later | Needs a language label in the lists |
| Publish German text under `/en/` | **Avoid** | Marked as English although it is German. Google asks for [one language per page](https://developers.google.com/search/docs/specialty/international/managing-multi-regional-sites) |

Possible starting sets, as options:

- **Smallest:** home page, about, parents, imprint, search. About 1,700 words, plus the short texts of the home page.
- **Middle:** also mentors and both dojo pages. About 740 words more.
- **Wider:** also kids and teens, sponsoring, schools. About 2,150 words more.

### Effort

S is one file or a few lines, M several files or up to about 1,000 words, L more.

| Package | Size | Survives a theme change |
| --- | --- | --- |
| Language settings, English menu and home page settings | S | Partly |
| Texts of our own templates in `i18n/` | M | Yes |
| Data shape, together with #17 | M | Yes |
| `x-default`, a 404 page in both languages | S | Mostly |
| Switcher that leads to the translated page (own `header.html`) | S, plus work at each theme update | No |
| English texts, smallest set | L | Yes |
| English texts, middle set in addition | M | Yes |
| English texts, wider set in addition | L | Yes |
| Rules for editors in AGENTS.md | S | Yes |

The lasting cost is keeping two versions of each text in step. Publish the settings, template texts and first pages together. Otherwise `/en/` shows a German home page.

### Language criteria for the theme decision (#13)

1. The switcher leads to the translation of the current page. PaperMod's doesn't.
2. Interface texts are complete in German and English, including those for screen readers.
3. `hreflang` is correct, ideally with `x-default`.
4. Menus, home page, footer and search can differ per language.
5. Image shortcodes and preview images work with images shared between languages.
6. The theme uses Hugo's current language keys (`label`, `locale`).

## Bugs found on the way

All of them exist today, independent of the upgrade.

| Bug | Where | Effect |
| --- | --- | --- |
| Wrong preview image address | Six pages, see [front matter](#front-matter) | No image when a page is shared |
| `</span>` instead of `</div>` | [`layouts/_shortcodes/mentors.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_shortcodes/mentors.html#L25) | Board members are stacked and nested in the structured data. With the fix they show in two columns (**tested**) |
| Stray `</span>` and a `<br />` inside the list | [`layouts/_partials/events.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/events.html#L47-L48) | Invalid HTML |
| Past events stay listed | [`layouts/_partials/events.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/events.html#L6) | The event of 18 December still shows. A date filter works only when the site is rebuilt |
| Oversized logo | `static/img/coderdojo-wien.webp` | 242 KB for a small image on the home page |
| Image without alt text, two typos | [`layouts/_partials/coderdojo_international.html`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/layouts/_partials/coderdojo_international.html#L11-L16) | Accessibility, spelling |
| Wrong alt text | [`content/posts/2023-11-21-coding-weihnachtswerkstatt-tulln/index.md`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/3181c7a7bc3a03f1036dcb8117887970a6d7646f/content/posts/2023-11-21-coding-weihnachtswerkstatt-tulln/index.md#L24) | Names another partner's logo |

## What was tested

In a Git worktree and separate clones, with the official container images `ghcr.io/gohugoio/hugo` and `lycheeverse/lychee:0.24.2`. All test changes were reverted.

| Build | Hugo | PaperMod | Build and link check |
| --- | --- | --- | --- |
| Today | 0.169.0 | `1181196` | Pass, 201 files |
| Hugo only | 0.173.0 | `1181196` | Pass, 201 files |
| Theme only | 0.169.0 | `2ede2cd` | Pass, 201 files |
| **Both, recommended** | 0.173.0 | `2ede2cd` | **Pass, 201 files** |
| Both, plus the cleanup | 0.173.0 | `2ede2cd` | Pass, 201 files |
| Cleanup, plus `hugo.yaml`, `menus`, `timeZone`, `de-AT`, image mount | 0.173.0 | `2ede2cd` | Pass, 204 files |
| Cleanup, plus one English page | 0.173.0 | `2ede2cd` | Pass, 218 files |

Also checked:

- Hugo 0.172.4 builds with both themes. The new theme's files differ from 0.173.0 only in the `generator` tag.
- The search, before and after, in a browser and with both search engines outside it.
- The rename to `hugo.yaml`, `--printPathWarnings` and `minifyOutput`, each on its own.
- The English setup exactly as printed above, and each pitfall.
- The live site, for the 404 page and one preview image.

The link check doesn't cover social media preview images.

Differences between today's output and the recommended versions:

| Difference | From |
| --- | --- |
| `generator` tag | Hugo |
| Fewer spaces in CSS colours, so new CSS file names | Hugo |
| One PDF link is root-relative | Hugo |
| Old head tags are gone, and the viewport tag is shorter | PaperMod |
| Loading hints on cover images; width and height on images in page folders | PaperMod |
| One new CSS rule for sized images | PaperMod |
| New search script and `index.json`, now with relative addresses | PaperMod |

Pages, addresses, feeds and images are the same. Full-page screenshots of eight pages, at 1280 and 390 px width, are identical before and after.

The cleanup adds these visible differences: dates as "17. Mai 2023", "Bearbeiten" instead of "Ändern", correct preview images, dots between the footer entries, and the board in two columns.

## Proposed follow-up issues

Not created yet.

1. **Upgrade Hugo to 0.173.x and PaperMod to `2ede2cd`.** Two commits. Includes `.env`, `extended: true` in `checks.yml`, the text in `AGENTS.md` and the comment on `minifyOutput`. Before #13.
2. **Fix the bugs listed above.** Before #13. Can be split by page.
3. **Remove dead theme settings and the footer override.** After 1, because `fuseOpts` still works today. The maintainer chooses the author name. Before #13.
4. **Follow Hugo's conventions.** `hugo.yaml`, `menus` with `pageRef`, `timeZone`, `de-AT`, archetypes, `.gitmodules`, template comments, and unused files in `static/` that the maintainer releases. Before #13.
5. **Offer the site in English.** Wait for #13 and the maintainer's decision on pages. Depends on 1.

Two existing issues get a note: #17 for the optional `en` block, #13 for the language criteria.

## What stayed unclear

- **Hugo 0.173.0 is two days old.** PaperMod's demo has run on 0.172.4, not yet on 0.173.0.
- **CI:** the action's source and the release files were checked, but no workflow ran with 0.173.0.
- **Not tested:** `run.ps1`, Podman, ARM, and external links.
- **Dependabot:** its behaviour with submodules and modules was read in its source, not observed here.
- **`config.*`:** no announcement found on whether Hugo will drop the old file name.
- **`x-default`:** whether it should point to German or English is a judgement call.
- **`hreflang`:** how search engines treat the different codes in pages (`de`, `en`) and sitemaps (`de-AT`, `en-GB`).
- **English imprint:** whether one is legally needed or sufficient was not clarified. The [Austrian disclosure rules](https://www.usp.gv.at/themen/brancheninformationen/information-und-kommunikation/offenlegungspflicht-gemaess-para-25-mediengesetz.html) name the content, and no rule on the language was found.
- **Other themes:** their language support wasn't examined. That belongs to #13.
