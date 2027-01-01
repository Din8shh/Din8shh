---
layout: home
title: "Dinesh Yadav: agritech, agri inputs and AI"
redirect_from: /people_i_follow/
description: Dinesh Yadav is an agritech operator at UPL and a former founder. Unfiltered writing on agritech, agri inputs and what actually works with AI.
---

<div class="portrait-row">
<img class="portrait" src="{{ "/images/dinesh.jpg" | relative_url }}" alt="Illustrated portrait of Dinesh Yadav, with one side of the face fading into a pale background." width="400" height="400">
{% include seedlings.html %}
</div>

<p class="portrait-caption">writing to understand</p>

# Hi, I’m Dinesh 👋

I’m an agritech operator. I’ve worked with farmers since 2019, I write about what I learn, and I build with AI.

- **Work.** I’m Manager, Growth Strategies at [UPL]({{ site.data.profile.employer.url }}). I lead budgeting and P&L management for farm mechanisation, and I started our equipment leasing business from zero. [More about my work]({{ "/about/" | relative_url }}).
- **Writing.** I write unfiltered: hot takes on [agritech]({{ "/agri_tech/" | relative_url }}), [agri inputs]({{ "/agri_inputs/" | relative_url }}) and [AI]({{ "/ai/" | relative_url }}), and [random musings]({{ "/random_musings/" | relative_url }}) from time to time.
- **Exploring.** I’m obsessed with how AI is reshaping knowledge work, and what it can do for farmers. I use it daily and write about what actually works.

## Latest writing

{% include post-rows.html posts=site.posts limit=5 format="medium" %}

<p class="more"><a href="{{ "/blog/" | relative_url }}">All {{ site.posts.size }} articles</a></p>

<ul class="link-row" aria-label="Find me">
{%- for channel in site.data.profile.channels %}
<li><a href="{{ channel.url }}" rel="me">{{ channel.name | escape }}</a></li>
{%- endfor %}
</ul>
