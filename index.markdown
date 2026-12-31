---
layout: home
description: Dinesh Yadav works at UPL and writes about agritech, agri inputs and AI. Start with three chosen articles, or read the latest.

# The words on this page live here. The role line, areas of work, contact
# sentence and channels live in _data/profile.yml, because About shows them too.
portrait_alt: Illustrated portrait of Dinesh Yadav, with one side of the face fading into a pale background.
intro:
  heading: Hi, I’m Dinesh Yadav
  lede: >-
    I work on a service that brings machines to farmers’ fields. I write about
    what works, and what doesn’t, in technology for farmers and in AI.
  main_link: Read the writing
  plain_link: About my work

what_i_do:
  heading: What I do
  link: More about my work

contact:
  heading: Get in touch
  rss: RSS
---

<!-- Google tag (gtag.js) -->
<script async src="https://www.googletagmanager.com/gtag/js?id=G-N48S70CJWC"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());

  gtag('config', 'G-N48S70CJWC');
</script>

<header class="intro">
<img class="portrait" src="{{ "/images/dinesh.jpg" | relative_url }}" alt="{{ page.portrait_alt | escape }}" width="400" height="400">
<div class="intro-text">
<h1>{{ page.intro.heading | escape }}</h1>
<p class="role-line">{{ site.data.profile.role_line | escape }}</p>
<p class="lede">{{ page.intro.lede | escape }}</p>
<p class="actions"><a class="button" href="{{ "/blog/" | relative_url }}">{{ page.intro.main_link | escape }}</a> <a href="{{ "/about/" | relative_url }}">{{ page.intro.plain_link | escape }}</a></p>
</div>
</header>

<section class="block">
<h2>{{ page.what_i_do.heading | escape }}</h2>
{% include area-rows.html areas=site.data.profile.areas limit=3 %}
<p class="more"><a href="{{ "/about/" | relative_url }}">{{ page.what_i_do.link | escape }}</a></p>
</section>

{% include contact-card.html heading=page.contact.heading rss=page.contact.rss %}
