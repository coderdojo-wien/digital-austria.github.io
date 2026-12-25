# Events from Eventbrite and a clearer event list

Research for [issue #30](https://github.com/coderdojo-wien/digital-austria.github.io/issues/30), as of 25 December 2026. It changes nothing on the site. The decision is the maintainer's.

How to read the evidence:

- **Tested** means built, requested or viewed for this research. The [test section](#what-was-tested) says how.
- **Inferred** marks a conclusion that no source states and no test shows.
- **Not verified** marks what I couldn't check, and why.
- Links to repos and to Hugo point to fixed versions. Eventbrite and GitHub documentation has no fixed versions; it was read on the date above.

## Recommendation

1. **Display first.** Labels, dojo logos and an empty state need no Eventbrite access. They can start now, whatever is decided about the data.
2. **Data: fetch the events in CI, just before the build.** A small script asks the Eventbrite API and writes a data file in our own format. Hugo renders it like today's file. It runs on `main` only: on every merge, four times a day, and by hand.
3. **Keep `data/events.json` for what Eventbrite doesn't know:** events that aren't there, and additions such as a partner.
4. **If Eventbrite fails, the deploy stops and the live site stays as it was.**
5. **Hide ended events in the browser as well**, with a few lines of JavaScript. This covers late or missed scheduled runs. Without JavaScript the list still shows.
6. **Publish the finished list as `/events.json`.** The Wien site can then use it without a token of its own. This works whether that site stays or is merged.
7. **Not now:** a webhook (needs a server of ours), Eventbrite's widget (one event at a time, contacts Eventbrite) and calls to the API from the browser (exposes the token).

**Effort:** display S to M, data M, feed S. S is one file or a few lines, M several files, L more. New running costs: none found. New dependencies: an Eventbrite token, plus `curl` and `jq` in CI.

**Before the data work starts,** the maintainer has to create a token and confirm that it sees both dojos. No token was available for this research, so the real API was only tried without one.

## Where events are maintained today

The club keeps the same Vienna events in **three places**:

| Place | Covers | How it is kept |
| --- | --- | --- |
| Eventbrite | Both dojos | By hand; registration runs here |
| [`data/events.json`](https://github.com/coderdojo-wien/digital-austria.github.io/blob/06b44ec84e38f0a7d92f171e6c19ac2e52d0eb14/data/events.json) here | Both dojos | By hand |
| [`_data/events.yml`](https://github.com/coderdojo-wien/coderdojo-wien.github.io/blob/1a3732a5262dd4f19bd81166182569683191b206/_data/events.yml) of [wien.coderdojo.net](https://wien.coderdojo.net) | Wien | By hand; past events are commented out or removed by hand |

The copies have drifted apart. Checked on 25 December 2026 (**tested**):

| Event | Our home page says | Eventbrite says |
| --- | --- | --- |
| 28 December, Wien | "Anmelden" | Sold out |
| 8 January, Wien | "Anmelden" | Registration opens on 28 December, 17:30 |
| 22 January, Wien | "Anmelden" | Registration opens on 8 January, 17:30 |
| 26 February, Tulln | "Anmelden" | The linked page is a **404** |

## What Eventbrite offers

| Point | Finding |
| --- | --- |
| Both dojos | The maintainer says both are in **one account with two organizer profiles**. A token belongs to a user, and that user can [list all their organizations](https://www.eventbrite.com/platform/docs/organizations) and each organization's events. So one token should cover both. **Not verified** without a token |
| Which dojo | **The organizer identifies it.** The public pages show Wien as `13300214320` and Tulln as `62378201123` (**tested**). Each event has an `organizer_id`, and the event list can be filtered by it ([API reference](https://www.eventbrite.com/platform/new/api), "Event") |
| Joint events | An event has **one** organizer. The Weihnachtswerkstatt with TechnologyKids is listed under Tulln, and the partner appears only in the title (**tested**). The partner has to come from our own file |
| Access | Every request needs a token: without one, the API answers 401 `NO_AUTH` (**tested**). A private token comes from the account's API keys page ([docs](https://www.eventbrite.com/platform/docs/authentication)) |
| What the token can do | It acts for the user. The same API also returns **attendees**, so names of children. I found no read-only or events-only token in the documentation. Treat it like a password |
| Limits | 2,000 calls an hour and 48,000 a day ([docs](https://www.eventbrite.com/platform/docs/rate-limits)). We need about 2 to 4 per run |
| Cost | No fees for free events ([pricing](https://www.eventbrite.com/organizer/pricing/)). The API pages name no price |
| Freshness | Changes are usually visible in the API within 15 seconds, at most 5 minutes ("Eventual Consistency" in the [API reference](https://www.eventbrite.com/platform/new/api)) |
| Terms | **Not verified at the source.** The help centre blocks automated requests, and I didn't work around that. See below |

**Terms to read before starting.** I only saw search-engine excerpts, which may be old:

- The [API terms](https://www.eventbrite.com/help/en-us/articles/833731/eventbrite-api-terms-of-use/) seem to ask for the event title and a direct link without `nofollow`, and to restrict storing past events. Our list would meet the first point. For the second, avoid committing fetched events to Git.
- The [terms of service](https://www.eventbrite.com/tos/) seem to forbid extracting data from the web pages by automated means. So reading the public event pages instead of the API is **not** an alternative, although they contain most of the data.

## The data options

| | 1. JavaScript in the browser | 2. Fetch during the build | 3. Full integration | 4. As today, plus scheduled rebuild |
| --- | --- | --- | --- | --- |
| **How** | (a) builds the list from our own file, or (b) only hides ended events | Script or Hugo asks the API | Build on a schedule, by webhook, or Eventbrite's widget | `events.json` by hand |
| **Double maintenance ends** | No, unless combined with 2 | Yes | Yes | **No** |
| **Token** | None. Calling the API from the browser would [expose it](https://www.eventbrite.com/platform/docs/authentication) | GitHub secret | Same as 2; webhook also needs a GitHub token on a server; widget none | None |
| **Fork pull requests, local preview** | Work | Work, without Eventbrite events | Same as 2 | Work |
| **Eventbrite down** | No effect | Deploy stops, page stays | Same; widget: missing on the page | No effect |
| **New and cancelled events** | After an edit and a merge | At the next build | Schedule: hours. Webhook: minutes. Widget: at once | After an edit and a merge |
| **Past events disappear** | At once | At the next build | Same as 2 | At the next scheduled build |
| **Search engines, no JavaScript** | (a) No list without JavaScript; Google [renders it, but not all bots do](https://developers.google.com/search/docs/crawling-indexing/javascript/javascript-seo-basics). (b) Fine | Fine | Build: fine. Widget: only with JavaScript | Fine |
| **Data sent to Eventbrite by visitors** | None | None | Build: none. Widget: yes | None |
| **Wien site stays** | Can read our file | Can read our feed | Same as 2; a webhook would have to start two builds | Still kept twice |
| **Wien site is merged** | Works | Works | Works | Works |
| **Effort** | S | M | Schedule S on top of 2; webhook L; widget M | S |
| **Upkeep** | Almost none | Token, script | Webhook: a server | Every event by hand |

**Best combination: 2, on a schedule, plus 1(b).** It holds up in both cases for the Wien site.

### Why a script and not Hugo itself

Hugo can call an API with [`resources.GetRemote`](https://github.com/gohugoio/hugo/blob/v0.173.0/docs/content/en/functions/resources/GetRemote.md). A script before the build is better here:

| Point | Hugo `GetRemote` | Script before the build |
| --- | --- | --- |
| Token | Any template, including the theme's, could read it. By default Hugo only reads variables starting with `HUGO_`, and `CI` ([docs](https://github.com/gohugoio/hugo/blob/v0.173.0/docs/content/en/functions/os/Getenv.md)). `EVENTBRITE_TOKEN` stops the build with "access denied" (**tested**) | Only the script sees it |
| Old answers | Cached without an expiry date by default ([docs](https://github.com/gohugoio/hugo/blob/v0.173.0/docs/content/en/configuration/caches.md)). Three builds with a kept cache showed the first answer each time (**tested**) | No cache |
| Errors | An error stops the build unless caught with [`try`](https://github.com/gohugoio/hugo/blob/v0.173.0/docs/content/en/functions/go-template/try.md). A 404 is **not** an error but an empty value, so events would vanish silently (**tested**) | Every error stops the run (**tested**) |
| Several pages of results | Loop in a template | Simple loop |
| Check against a schema (#17) | Not possible before rendering | Possible |

`run.sh` passes no environment variables into the container. A local preview would therefore not see a token anyway, which is what we want.

### Why not a webhook

- Eventbrite sends a fixed message with a link to the changed object to an address of our choice ([docs](https://www.eventbrite.com/platform/docs/webhooks)). The documented event actions are publish, unpublish, create and update. There is none for "cancelled".
- GitHub's [dispatch address](https://docs.github.com/en/rest/repos/repos#create-a-repository-dispatch-event) needs its own message format and a token with write access to the repo's contents. Eventbrite's documentation shows no way to send either, so a small server in between would be needed.
- That is too much upkeep for a few events a month.

### Why not Eventbrite's widget

- The [documented widget](https://www.eventbrite.com/platform/docs/embedded-checkout) is the checkout for **one** event. I found no list for several events in the developer documentation. The help centre could not be read.
- It loads a script from eventbrite.com. In Austria, storing or reading data on a visitor's device needs consent unless it is strictly necessary for a service the visitor asked for ([§ 165 (3) TKG 2021](https://www.ris.bka.gv.at/NormDokument.wxe?Abfrage=Bundesnormen&Gesetzesnummer=20011678&Paragraf=165)). A plain request to an event page set three cookies (**tested**). The widget would probably need consent (**inferred**, not legal advice). The cookie banner is off on purpose.
- Plain links send nothing until someone clicks.

### Why not commit the fetched events

A scheduled job could write a new `events.json` into the repo. That fails on several points:

- `main` is protected: the four required checks also [apply to direct pushes](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches).
- A push with the workflow's own `GITHUB_TOKEN` [starts no other workflow](https://docs.github.com/en/actions/concepts/security/github_token), so nothing would be deployed. For pull requests it opens, a person has to approve the checks.
- It fills the history and stores past events for good.

## Recommended way in detail

```text
merge, schedule or button
  → job "events":  script + token  → checks the answer → events file
  → job "checks":  build with that file, link check
  → job "deploy":  as today
```

| Part | Proposal |
| --- | --- |
| Where the token lives | A secret in a GitHub [environment limited to `main`](https://docs.github.com/en/actions/reference/workflows-and-actions/deployments-and-environments). Only the job "events" uses it, so the build with its third-party actions never sees it. Secrets [aren't passed](https://docs.github.com/en/actions/how-tos/write-workflows/choose-what-workflows-do/use-secrets) to pull requests from forks |
| Whose token | Better a separate Eventbrite member with as few rights as possible. Eventbrite has [roles per organization](https://www.eventbrite.com/platform/docs/organizations). **Not verified:** which role is enough, and whether it blocks attendee data in the API |
| Request | `GET /organizations/{id}/events/` with `time_filter=current_future`, `status=live,started,canceled` and `expand=venue,organizer,ticket_availability`, following `continuation` for further pages |
| Filter | Leave out events with `listed: false`, so private events never reach the page |
| Schedule | `17 7,11,15,19 * * *` with `timezone: "Europe/Vienna"`. GitHub [supports time zones](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#schedule), and our `actionlint` version accepts the key (**tested**). 19:17 comes after dojos that end at 18:00 |
| Files | The fetched `data/eventbrite.json` is generated and goes in `.gitignore`. The template joins it with `data/events.json`. The build also works when it is missing (**tested**) |
| Local preview | Shows only the hand-kept events. To see real ones, download the published feed and keep the entries that have an Eventbrite ID |

### When something goes wrong

| Case | Result |
| --- | --- |
| Timeout, server error, wrong token | The script tries again twice, then fails (**tested**). The deploy is skipped and the old page stays. A merge during an outage waits until someone starts the run again |
| Answer is valid but empty | Could be the summer break or a wrong account. The script then asks once more for **all** events, past ones included. If there are none at all, it fails. If there are some, the page shows the empty state |
| Unknown organizer | The script fails and names it, instead of showing a wrong logo (**tested**) |
| Cancelled in Eventbrite | Stays in the list as "Abgesagt" until its date |
| Unpublished or deleted | Disappears at the next run |

### Limits of GitHub's schedule

- Runs [can be late, and some may be dropped](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#schedule) at busy times, above all on the hour. Hence minute 17, and the script that hides ended events.
- In a public repo, schedules are [switched off after 60 days without activity](https://docs.github.com/en/actions/how-tos/manage-workflow-runs/disable-and-enable-workflows). `main` had 81 days without a commit in summer 2025. Once nobody edits events by hand, such gaps get **more** likely. GitHub doesn't say whether deploys to `gh-pages` or Dependabot pull requests count. If it happens, someone switches the workflow on again.
- A failed scheduled run notifies the person who last changed the schedule ([docs](https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows#schedule)).
- Standard runners are [free for public repos](https://docs.github.com/en/billing/concepts/product-billing/github-actions).

**How fast:** a change shows after at most about four hours by day and twelve overnight, or in a few minutes with the "Run workflow" button. Add up to 10 minutes of browser cache (`max-age=600`, **tested**).

### Fields

| Our field | From Eventbrite | Gap or trap |
| --- | --- | --- |
| Title | `name.text` | **The titles need tidying.** Both January events in Vienna say "Jänner **2026**" but take place in 2027 (**tested**). Short titles without a date are best, since the page shows the date |
| Start, end | `start.local`, `end.local` | Use `local`, not `utc`: with `utc` today's template shows 15:00 instead of 16:00 (**tested**). `local` has no offset; `timeZone` in `hugo.yaml` adds the right one, in winter and summer (**tested**) |
| Dojo | `organizer_id` | Fixed table with two entries |
| Partner | – | From `data/events.json`, linked by Eventbrite ID |
| Type | `online_event` | Only yes or no. **Hybrid doesn't exist there** and has to come from `data/events.json` |
| Place, address | `venue` | Spelling differs from ours: "HAK/HAS Tulln", "Hauptbücherei am Gürtel". Correct it in Eventbrite |
| Sold out | `ticket_availability.is_sold_out` | – |
| Registration opens | `ticket_availability.start_sales_date` | Not shown today |
| Cancelled | `status: canceled` | – |
| Link | `url` | `?aff=web` can be added as today |
| Image | `logo` | Not needed: the dojo logo is in the repo. Photos would fall under the rule on children in AGENTS.md |

The fields used here are in the [API reference](https://www.eventbrite.com/platform/new/api) and in [Getting information on events](https://www.eventbrite.com/platform/docs/events).

## The two other sites

Whether the Wien site stays or is merged into digital-austria.at is **undecided**, and this research doesn't recommend either.

| | [wien.coderdojo.net](https://wien.coderdojo.net) | [tulln.coderdojo.net](https://tulln.coderdojo.net) |
| --- | --- | --- |
| Source | [`coderdojo-wien.github.io`](https://github.com/coderdojo-wien/coderdojo-wien.github.io/tree/1a3732a5262dd4f19bd81166182569683191b206) | [`coderdojo-tulln.github.io`](https://github.com/coderdojo-wien/coderdojo-tulln.github.io/tree/a329b102355292875ef0782a0ac3914ee7f04d8e) |
| Purpose | Own site with its own event list | Only forwards to `https://digital-austria.at`, the home page |
| How | Jekyll, built by GitHub Pages itself from `master`. Edits go to `dev` and reach `master` by pull request | A page with a `meta refresh` after 1 second and a canonical link ([source](https://github.com/coderdojo-wien/coderdojo-tulln.github.io/blob/a329b102355292875ef0782a0ac3914ee7f04d8e/_layouts/forward.html)). Not a real redirect |
| Activity | Last change 4 December 2026. Since January 2025, 62 changes to `events.yml` and one to the team page, nothing else | Last change November 2023 |
| Past events | Stay until someone removes them | – |

**How one source can feed both sites:**

| If the Wien site… | What to do | Later change |
| --- | --- | --- |
| stays, simplest | Its page loads `https://digital-austria.at/events.json` in the browser and shows the Wien events. Allowed across sites: GitHub Pages sends `access-control-allow-origin: *` (**tested**). No token, no Eventbrite contact. Without JavaScript only a link shows | Replace its template and drop `events.yml` |
| stays, with a list in the HTML | It needs its own scheduled workflow that downloads the feed before the build. The built-in Pages build [runs only supported plugins](https://docs.github.com/en/pages/setting-up-a-github-pages-site-with-jekyll/about-github-pages-and-jekyll), so it can't fetch by itself | More work, a second schedule |
| is merged | Nothing special. A page for Wien can filter the same data by dojo | Remove the feed if nobody else uses it |

Avoid these for two sites:

- **Each site asks Eventbrite itself:** the token would be in two repos, and the logic would exist twice.
- **One repo pushes to or triggers the other:** `GITHUB_TOKEN` is [limited to its own repo](https://docs.github.com/en/actions/concepts/security/github_token), so a stronger token would be needed.

**Reusable from there:** the template already [separates on-site from online events](https://github.com/coderdojo-wien/coderdojo-wien.github.io/blob/1a3732a5262dd4f19bd81166182569683191b206/_includes/sections/events.html) in the data for search engines, with a virtual location. That is the pattern we need. Visitors see no label there either. Its SVG logos are wide word marks, not the square dojo logos. The Tulln repo has a square [`favicon.svg`](https://github.com/coderdojo-wien/coderdojo-tulln.github.io/blob/a329b102355292875ef0782a0ac3914ee7f04d8e/favicon.svg), which may help with [#33](https://github.com/coderdojo-wien/digital-austria.github.io/issues/33).

## Display

**This can be done first, with today's file.** Dojo and type are already known for each event. Only "sold out" and "registration opens" should wait for Eventbrite, because by hand they would soon be wrong.

### Labels

Text always, colour and icon only in addition.

| State | Label | Instead of the address | [`eventAttendanceMode`](https://schema.org/eventAttendanceMode) | `location` |
| --- | --- | --- | --- | --- |
| `onsite` | **Vor Ort** | Place and address | `OfflineEventAttendanceMode` | `Place` |
| `online` | **Online** | "Den Link bekommst du nach der Anmeldung" (the maintainer confirms the wording) | `OnlineEventAttendanceMode` | [`VirtualLocation`](https://schema.org/VirtualLocation) with the event's address |
| `hybrid` | **Vor Ort und online** | Place, address and the sentence above | `MixedEventAttendanceMode` | Both |

| Situation | Shown as | Button | For search engines |
| --- | --- | --- | --- |
| Open | – | **Anmelden** | `EventScheduled`, `InStock` |
| Registration not open yet | "Anmeldung ab 28. Dezember, 17:30" | Link "Details" | `validFrom`, no `availability` |
| Sold out | **Ausgebucht** | Link "Details" | `SoldOut` |
| Cancelled | **Abgesagt**, title struck through | None | [`EventCancelled`](https://schema.org/EventStatusType), date and place stay |
| No events | "Gerade sind keine Termine geplant." with links to both Eventbrite profiles and the newsletter | – | – |

**Don't expect much from the data for search engines.** Google's [event guidelines](https://developers.google.com/search/docs/appearance/structured-data/event) want one page per event rather than a list. They exclude purely virtual events, and Austria isn't among the listed regions. Eventbrite's own page for each event already carries complete data (**tested**). Vienna events currently appear in three places. Correct the values when touching the template, but don't invest more.

### Logos

| File in `static/img` | Size | Use |
| --- | --- | --- |
| `coderdojo-wien.webp` | 600×600 px, 32 KB | Wien. Already loaded on the home page |
| `coderdojo-tulln.webp` | 800×800 px, 17 KB | Tulln. Already loaded on the home page |
| `partners/technologykids.webp` | 567×231 px | Joint events, as a small second logo or just as text |
| `logo-wien.png` | 185×30 px | Too small |
| `event/wien.jpg`, `event/tulln.jpg` | Photos | Not recommended: they don't tell the dojos apart, and the rule on children in photos applies |

At 56 px the names inside the logos are hardly readable (**tested**). So the dojo's name stays next to it as text. "CoderDojo" in the Tulln logo is black on transparent, which disappears in dark mode; give the logos a white background until #33 brings dark versions.

### Layout sketches

The events in the sketches are made up.

**A: list with logo (recommended).** Closest to today's page and independent of the theme.

```text
Desktop
┌──────┐  CoderDojo Wien                                [ Vor Ort ]
│ logo │  Freitag, 8. Jänner 2027, 16:00 bis 18:00
└──────┘  Hauptbücherei Wien, Urban-Loritz-Platz 2a       [Anmelden]
────────────────────────────────────────────────────────────────────
┌──────┐  CoderDojo Tulln mit TechnologyKids            [ Online ]
│ logo │  Freitag, 22. Jänner 2027, 16:00 bis 18:00
└──────┘  Link nach der Anmeldung                        Ausgebucht

Mobile
┌────┐ CoderDojo Wien
│logo│ [ Vor Ort ]
└────┘ Fr, 8. Jänner 2027
       16:00 bis 18:00
       Hauptbücherei Wien
       Urban-Loritz-Platz 2a
       [        Anmelden        ]
```

**B: cards.** Looks friendlier, but takes more room and depends more on the theme (#13).

```text
Desktop                                     Mobile
┌───────────────┐ ┌───────────────┐         ┌──────────────────────┐
│ logo  Vor Ort │ │ logo   Online │         │ logo         Vor Ort │
│ 8. Jänner     │ │ 22. Jänner    │         │ 8. Jänner, 16 bis 18 │
│ 16 bis 18 Uhr │ │ 16 bis 18 Uhr │         │ CoderDojo Wien       │
│ CoderDojo Wien│ │ CoderDojo     │         │ Hauptbücherei Wien   │
│ Hauptbücherei │ │ Tulln         │         │ [     Anmelden     ] │
│ [ Anmelden ]  │ │ Ausgebucht    │         └──────────────────────┘
└───────────────┘ └───────────────┘         one card per row
```

**C: one column per dojo.** Answers "which dojo" best, but joint events fit nowhere, and on a phone Tulln ends up below all Vienna events.

```text
Desktop                                     Mobile
logo CoderDojo Wien   logo CoderDojo Tulln  logo CoderDojo Wien
8. Jänner   Vor Ort   22. Jänner   Vor Ort  8. Jänner    Vor Ort
22. Jänner  Vor Ort   26. Februar  Vor Ort  22. Jänner   Vor Ort
                                            logo CoderDojo Tulln
                                            22. Jänner   Vor Ort
```

## Related issues

| Issue | Effect |
| --- | --- |
| [#17](https://github.com/coderdojo-wien/digital-austria.github.io/issues/17) schema | **Still needed**, for the hand-kept file and for the fetched one. It should include `dojo` (`wien`, `tulln`), `type` (`onsite`, `online`, `hybrid`), `status`, an optional partner and an optional Eventbrite ID. An address is required only for `onsite` and `hybrid` |
| [#12](https://github.com/coderdojo-wien/digital-austria.github.io/issues/12) deploy | Works with both ways to deploy, since fetching happens before the build. Today an unchanged site [creates no new commit](https://github.com/peaceiris/actions-gh-pages/blob/v4/README.md#%EF%B8%8F-allow-empty-commits-allow_empty_commit) on `gh-pages` |
| [#13](https://github.com/coderdojo-wien/digital-austria.github.io/issues/13) theme | The data part doesn't depend on it. Sketch A needs only our own template and CSS |
| [#29](https://github.com/coderdojo-wien/digital-austria.github.io/issues/29) English | Put labels and button texts in `i18n/` from the start. Eventbrite has one title per event; an English one can come from `data/events.json` |

## Bugs found on the way

In this repo:

- The link for 26 February in Tulln is a 404. Is the event not published yet? The link check only covers internal links.
- The Weihnachtswerkstatt link has `?aff==web`, with one `=` too many.
- The [event template](https://github.com/coderdojo-wien/digital-austria.github.io/blob/06b44ec84e38f0a7d92f171e6c19ac2e52d0eb14/layouts/_partials/events.html) always tells search engines "on site" and "scheduled".
- Each event has `itemprop="event"` but no surrounding item. In [microdata](https://html.spec.whatwg.org/multipage/microdata.html), an item with `itemprop` belongs to another one, so search engines may ignore all of them (**inferred**).
- `availability` is `LimitedAvailability`, which isn't among Google's supported values, and the image address has no domain.
- An event without an address shows a lonely comma (**tested**).
- With no upcoming event the whole section disappears, heading included (**tested**).

In Eventbrite:

- Two Vienna titles say 2026 instead of 2027.
- The Wien profile still lists a cancelled "CoderDojo online Event" that began in January 2024 and ends today.

On wien.coderdojo.net:

- All three events have an invalid start for search engines, such as `2026-12-28T1800:00+0100`. It should be 16:00.
- `conent` instead of `content` for the country in the event template, and a canonical link that starts with `http://`.
- The page source loads Google Analytics, Maps and Fonts directly. Whether its cookie script holds them back wasn't checked.

## What was tested

| Test | Result |
| --- | --- |
| Eventbrite API without a token, two addresses | 401 `NO_AUTH` |
| Six event pages linked from `events.json` and one linked from the Wien profile, both organizer pages; plain requests to paths that [`robots.txt`](https://www.eventbrite.at/robots.txt) allows | All but one answered. They show organizer, place, times, sold out, start of registration and online. No attendee data was requested |
| Fetch script against a local stand-in for the API, with real public event data and the documented field names | Two pages, filter for unlisted events, both dojos, sold out, cancelled and online all came out right. Server error, 404, timeout and wrong token stop it, and no file is written. An empty answer gives an empty list |
| That output in a copy of this site, Hugo 0.173.0 in the container from `run.sh` | Labels, states, local time, empty state and `/events.json` work. The build works without the fetched file |
| `GetRemote`: error, 404, timeout, cache, environment variables | As described [above](#why-a-script-and-not-hugo-itself) |
| `actionlint` 1.7.12 with `timezone` in a schedule | No complaint |
| Live headers of the two GitHub Pages sites | `max-age=600`, `access-control-allow-origin: *` |

**Not tested, because access was missing:** the real API with a token, so whether one token sees both dojos and which role is enough. Also not tested: the workflow on GitHub, the second request after an empty answer, hiding ended events in the browser, and the layouts in a browser. **Not read:** Eventbrite's help centre with both terms, and the website of the Austrian data protection authority, which refused the connection.

## Open questions for the maintainer

1. Who creates the token, and can it belong to a separate member with few rights? Does `GET /users/me/organizations/` return one organization or two, and does it list events of both dojos?
2. Do the API terms allow this use? Please read them in a browser.
3. Are four runs a day enough? How long may a cancelled event stay visible as open?
4. Can titles and place names be tidied up in Eventbrite, so that they can be shown as they are?
5. Are there events that aren't on Eventbrite? Are hybrid events planned?
6. Should cancelled events stay in the list until their date?
7. Which layout: A, B or C?
8. **Does the Wien site stay, or is it merged?** If it stays: is a list that needs JavaScript acceptable there?
9. Should tulln.coderdojo.net lead to the [Tulln page](https://digital-austria.at/dojos/tulln/) instead of the home page?

## Proposed follow-up issues

| Issue | Contains | Depends on |
| --- | --- | --- |
| **Show dojo and type with each event** | Layout, labels, logos, empty state, virtual events without address, correct data for search engines, texts in `i18n/`, hiding ended events in the browser. New field `dojo` in `events.json` | Question 7; best together with #17 |
| **Get events from Eventbrite** | Script, job, environment and secret, schedule, combined data, error cases, sold out and start of registration, rules in AGENTS.md | Questions 1 to 5 |
| **Publish the event list for other sites** | `/events.json` and a description of its fields | The previous issue |
| **Use the shared list on wien.coderdojo.net** (in that repo) | Replace `events.yml` | Question 8 |
| **Fix event links and titles** | The 404, `aff==web`, titles in Eventbrite | Nothing, can be done today |
