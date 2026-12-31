---
layout: home
title: "Dinesh Yadav: agritech, agri inputs and AI"
redirect_from: /people_i_follow/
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

# The articles are the posts marked featured: true.
start_here:
  heading: Start here

latest:
  heading: Latest writing
  link: All COUNT articles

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

{% assign chosen = site.posts | where: "featured", true %}
{% if chosen.size > 0 %}
<section class="block">
<h2>{{ page.start_here.heading | escape }}</h2>
<ul class="chosen-list">
{%- for post in chosen limit: 3 %}
{%- assign topic = site.data.topics | where: "slug", post.topic | first %}
<li>
<h3><a class="chosen-link" href="{{ post.url | relative_url }}">{{ post.title | escape }}</a></h3>
<p class="chosen-text">{{ post.description | escape }}</p>
<p class="chosen-meta"><a class="topic-label" href="{{ topic.url | relative_url }}">{{ topic.name | escape }}</a> · <time datetime="{% include logic/post-date.html post=post format="machine" %}">{% include logic/post-date.html post=post format="medium" %}</time></p>
</li>
{%- endfor %}
</ul>
</section>
{% endif %}

{% if site.posts.size > 0 %}
<section class="block">
<h2>{{ page.latest.heading | escape }}</h2>
{% include post-rows.html posts=site.posts limit=5 format="medium" %}
<p class="more"><a href="{{ "/blog/" | relative_url }}">{{ page.latest.link | replace: "COUNT", site.posts.size | escape }}</a></p>
{% include topic-row.html hide_all=true %}
</section>
{% endif %}

{% include contact-card.html heading=page.contact.heading rss=page.contact.rss %}
