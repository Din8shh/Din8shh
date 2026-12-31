# din8sh.com

The personal site and blog of Dinesh Yadav, built with [Jekyll](https://jekyllrb.com).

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
- a Home or About description that no longer matches the role in `_data/profile.yml`
- a post with a missing field, an unknown topic or a badly formed file name
- an address in `test/addresses.txt` that no longer does what its line says
- a link to an address that only forwards to another one

Failures that existed before the check did are listed in `script/known-failures.txt`. When you fix one, delete its line.

## Addresses

A new post is published at `/blog/<words-from-its-file-name>/`. Don't rename the file once the post is live.

The 13 older articles and the topic pages keep the addresses they have. `test/addresses.txt` lists every address that was live before the relaunch and what it must do: open, or forward to another page. To retire a page, add its address to `redirect_from` on the page that replaces it, and change its line in that file.

## How a change reaches the site

The workflow in `.github/workflows/site.yml` builds and checks every pull request. On `main` it also publishes the site, but only when the check passes. It runs once a day at 00:05 India time too, so a post dated today appears without a push.

GitHub pauses the daily run after 60 days without a commit. Turn it back on in the Actions tab.

## Preview

`script/preview` builds the site into `_preview`, with drafts and future posts and without analytics. Its links are relative, so it works from any folder.
