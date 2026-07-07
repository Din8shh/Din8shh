---
layout: page
title: blog
permalink: /blog/
---
[Go Back]({{ site.baseurl }}/){: .back-link}

<p class="page-updated">Last updated on 7 August, 2026</p>

{% assign sorted_entries = site.data.blogs_data | reverse %}
<ul class="writing-list">
  {% for entry in sorted_entries %}
  <li>
    <a class="writing-link" href="{{ entry.link | relative_url }}">{{ entry.title | strip }}</a>
    <span class="writing-date">{{ entry.date }}</span>
  </li>
  {% endfor %}
</ul>
