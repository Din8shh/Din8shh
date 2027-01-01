---
layout: home
title: "Dinesh Yadav: agritech, agri inputs and AI"
redirect_from: /people_i_follow/
description: Dinesh Yadav works at UPL on services for farmers, writes about agritech, agri inputs and AI, and uses AI every day. Read the latest articles.
---

<div class="portrait-row">
<img class="portrait" src="{{ "/images/dinesh.jpg" | relative_url }}" alt="Illustrated portrait of Dinesh Yadav, with one side of the face fading into a pale background." width="400" height="400">
{% include seedlings.html %}
</div>

<p class="portrait-caption">writing to understand</p>

# Hi, I’m Dinesh 👋

I work in agriculture, I write about it, and I’m exploring what technology and AI can do for farmers.

- **Work.** I’m Manager, Growth Strategies at [UPL]({{ site.data.profile.employer.url }}). I work on farm mechanisation services for farmers. [More about my work]({{ "/about/" | relative_url }}).
- **Writing.** I write unfiltered about [agritech]({{ "/agri_tech/" | relative_url }}), [agri inputs]({{ "/agri_inputs/" | relative_url }}) and [AI]({{ "/ai/" | relative_url }}).
- **Exploring.** I’m digging into agritech and AI. I use AI every day and build small tools to learn what actually works.

## Latest writing

{% include post-rows.html posts=site.posts limit=5 format="medium" %}

<p class="more"><a href="{{ "/blog/" | relative_url }}">All {{ site.posts.size }} articles</a></p>

<ul class="link-row" aria-label="Find me">
{%- for channel in site.data.profile.channels %}
<li><a href="{{ channel.url }}" rel="me">{{ channel.name | escape }}</a></li>
{%- endfor %}
</ul>
