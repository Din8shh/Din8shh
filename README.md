# din8sh.com

The personal site and blog of Dinesh Yadav, built with [Jekyll](https://jekyllrb.com).

## Publish a post

Add one file to `_posts/`. Its name is the date and the address: `2027-01-05-how-credit-reaches-a-farmer.md` is published at `din8sh.com/blog/how-credit-reaches-a-farmer/`. Use lower case, with hyphens between words.

```markdown
---
title: How credit reaches a farmer
date: 2027-01-05
topic: agri-inputs
description: One sentence of 50 to 155 characters, for search results and shared links.
---

The post starts here. Leave out the title, because the page prints it.

## A heading inside the post

Link to another post like this: [fake products]({% post_url 2024-11-17-fake-agri-input-products %}).
```

`topic` is one of `agritech`, `agri-inputs`, `ai` or `notes`. If a line's text contains a colon followed by a space, put the text in double quotes.

You can do this on GitHub: open `_posts`, choose **Add file**, then **Create new file**, and commit to `main`. The post is live a few minutes later, on the writing list, its topic page, the home page, the feed and the sitemap. If something is wrong, the check fails, GitHub emails you, and the site stays as it was. The message names the file and the field.

- **Schedule it.** Give it a future date. It appears on that day, usually by early morning India time. GitHub can start the nightly runs hours late, so to publish at a time you choose, commit the post on the day itself. It is then live within a few minutes.
- **Keep a draft.** Put it in `_drafts/` without the date in its name.
- **Add a picture.** Put the file in `images/` and copy the line at the top of `_includes/figure.html`. Screenshots for a case study work differently, as described below.
- **Correct a live post.** Edit the file, and add `updated: 2027-01-20` if the change matters to readers. Don't rename it.
- **Choose the articles under "Start here".** They are the three posts with `featured: true`.

This repository is public, so anyone can read drafts and scheduled posts on GitHub.

## Add a case study

Add one file to `_case_studies/`. Its name is its address: `name-of-the-tool.md` is published at `din8sh.com/case-studies/name-of-the-tool/`. The Case studies page lists it by itself. Don't rename the file once it is live.

```markdown
---
title: What the tool is or does
description: One sentence of 50 to 155 characters, for search results and shared links.
summary: One sentence for the Case studies page.
date: 2027-01-05
role: What you did
period: "2027"
built_with:
  - One tool
  - Another tool
status: In use
order: 2
---

The text starts here. Leave out the title and the facts above, because the page prints them.
```

- `date` is the day it first goes live, and never changes. A future date schedules it, as with a post. Add `updated: 2027-02-10` after a change that matters to readers.
- `status` is `In use`, `In progress` or `Retired`.
- `order` is its place on the Case studies page. Two studies can't share a number.
- Sample screens go in `<figure class="screen sample-screen">`, and end with a `figcaption` that starts with "Screenshot with sample data" or "Drawn with sample data". Their made-up values go in `_data/case_studies/`, in a file with the same name that ends in `.yml`.

Show made-up data only. Files in `_data/` are public too.

For screenshots, keep the PNG originals outside this repository and run `script/screenshots FOLDER name-of-the-tool`. Name each original after its entry under `shots` in the data file: `summary.png` for a desktop, `summary-phone.png` for a phone. Every desktop screenshot needs one for a phone too, and that one may be at most 1.14 times as tall as it is wide, so that it fits on the screen. Any other PNG in the folder stops the script. It writes small WebP files to `images/case-studies/name-of-the-tool/`, without hidden data. Show Dinesh those exact files before you commit them, because a public repository keeps every picture in its history. Then add their lines to `test/pictures.txt`. A picture that is not on that list, or that its study's page doesn't show, can't go live.

## Undo a change

- **Take a post down.** Delete its file from `_posts/` on GitHub and commit.
- **Undo a pull request.** Open it on GitHub, choose **Revert**, and merge the pull request that this creates.
- **Undo any other commit.** Run `git revert COMMIT`, then `git push`.

Each one builds and checks the site again, and the earlier version is live a few minutes later. If the check itself is what fails, the live site has not changed, so there is nothing to undo.

## Run it on your computer

You need Ruby 3.3.

```sh
bundle install
bundle exec jekyll serve    # opens at http://localhost:4000
```

If the build stops with an "invalid byte sequence" error, run `export LANG=C.UTF-8` first.

## Check it

```sh
bundle exec jekyll build
script/check
```

To check the build that gets published, run `export JEKYLL_ENV=production` first.

`script/check` fails on:

- a link or image that leads nowhere
- a page with almost no text, or with placeholder text
- a page without exactly one main heading
- a title or description that is missing or shared, or a description outside 50 to 155 characters
- a page that counts visits twice, or not at all in a production build, or that counts them in any other build
- a page that loads a font, image or script from another site, apart from analytics
- a page without a tab icon, or without a share image of 1200 by 630 that is under 300 KB
- a Home or About page that no longer gives the role in `_data/profile.yml`, or whose description no longer names the employer
- a post with a missing field, an unknown topic, a badly formed file name or a date that differs from its file name
- a case study with a missing or wrong field, a badly formed file name, or a published date that differs from its `date`
- a Case studies page that does not link to every study exactly once
- a sample screen without its caption, without its data file, or with a link, form, script or main heading in it, and a data file whose study shows no sample screen
- a case study page with "Placeholder", a draft mark such as `[GAP]`, "machine" (except in "machine learning"), a phone number, an email address or an amount in rupees
- a picture in a sample screen without `alt`, `width`, `height` or `loading="lazy"`, or that is not a WebP file in `images/case-studies/`, a wide picture without a phone version, and a screenshot outside a sample screen
- a file in `images/case-studies/` that is too wide or too large, is a phone picture more than 820 pixels tall, holds hidden data, is not in `test/pictures.txt` with its exact fingerprint, or is not shown on the page of its study, and a page whose pictures add up to more than 600 KB on a phone or 1,200 KB on a laptop
- the employer's name in a sample screen or in `_data/case_studies/`
- the case study styles missing from a case study page, or loaded on any other page
- an address in the sitemap that has no page
- an address in `test/addresses.txt` that no longer does what its line says
- a link to an address that only forwards to another one

Failures that existed before the check did are listed in `script/known-failures.txt`. When you fix one, delete its line.

## Addresses

A new post is published at `/blog/<words-from-its-file-name>/`. Don't rename the file once the post is live.

The 13 older articles and the topic pages keep the addresses they have. `test/addresses.txt` lists every address that was live before the relaunch and what it must do: open, or forward to another page. To retire a page, add its address to `redirect_from` on the page that replaces it, and change its line in that file.

## How a change reaches the site

The workflow in `.github/workflows/site.yml` builds and checks every pull request. On `main` it also publishes the site, but only when the check passes. It also runs three times each night, at 00:05, 02:35 and 05:35 India time, so a post dated today appears without a push. GitHub can start these runs late or skip one.

This depends on one repository setting: **Settings**, **Pages**, **Build and deployment**, **Source** must read **GitHub Actions**. If it is set back to **Deploy from a branch**, GitHub builds `main` by itself and publishes it without the check, so a broken page can go live. To repair that, choose **GitHub Actions** again, then open the Actions tab, choose **Site**, and press **Run workflow** on `main`.

At launch, if you use Google Search Console, submit `https://din8sh.com/sitemap.xml` there and remove the old `/sitemaps.xml`.

On Mondays, `.github/workflows/weekly.yml` looks for dead links to other sites, for an About page not updated for 180 days, and for a handwritten caption that differs from the words its font was cut for. When it finds one the run fails and GitHub emails you. The site itself is not affected.

A new caption shows as soon as you commit it, with plainer letters until its font is cut again. To do that, put the words in `script/fonts` and run `script/fonts caveat`.

GitHub pauses both after 60 days without a commit. Turn them back on in the Actions tab.

## Preview

`script/preview` builds the site into `_preview`, with drafts and future posts and without analytics. Its links are relative, so it works from any folder.
