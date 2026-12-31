---
layout: profile
title: About
permalink: /about/
redirect_from:
  - /what_im_doin_now/
  - /uses_this/
description: Dinesh Yadav’s work at UPL, writing and experiments with AI, the jobs that came before, and three articles to start with.

# The words on this page live here: the summary and "What I do" below the second
# dashed line, the lists above it. The contact sentence and the channels live in
# _data/profile.yml.
updated: 2026-12-31
updated_label: Updated

# Newest first. Leave text out for a row with no description.
experience:
  heading: Experience
  rows:
    - dates: Apr 2024 to now
      role: Manager, Growth Strategies
      organisation: UPL
    - dates: Sep 2022 to Apr 2024
      role: Associate Product Manager, then Product Manager
      organisation: FarMart, Delhi NCR
      text: I led user research and built a crop calendar and a weather feature for farmers.
    - dates: Dec 2020 to Sep 2022
      role: Founder
      organisation: Farmer Amigo, rural Bengaluru
      text: >-
        We served over 2,000 farmers and delivered agri inputs (what farmers buy
        to grow a crop) within 24 hours. We paused for lack of funding.
    - dates: Oct 2019 to 2020
      role: Field Assistant
      organisation: SWAL Corporation, a UPL company
      text: I visited farmers’ fields and ran product trials with farmers and dealers around Hosur, Tamil Nadu.
    - dates: 2015 to 2019
      role: B.Sc in Agriculture
      organisation: PGP College of Agricultural Sciences

# Two to four results. With no rows, the whole section disappears.
selected_work:
  heading: Selected work
  rows:
    - fact: ₹199 a month
      label: "A farmer’s membership at Farmer Amigo: crop advice, weather advice and doorstep delivery."
    - fact: 1,300+ agriculture students
      label: From 13 states, in my volunteer-run Discord community, started in 2020.

contact:
  heading: Get in touch
---

I work at UPL, which sells farmers around the world seeds and products that protect their crops. There I work on farm mechanisation. I also write here about agritech, agri inputs and AI, and I’m exploring what technology and AI can do for farmers.

## What I do

### Work

I’m Manager, Growth Strategies at [UPL]({{ site.data.profile.employer.url }}), in Bengaluru, since April 2024. I work on farm mechanisation: farmers book services such as crop spraying by the acre. I work on pricing, costs and the yearly budget, on finding new customers and bringing past ones back, and on new services such as equipment leasing. I have also acted as product manager for crop monitoring projects, where we bring farmers on board and advise them through the season.

### Writing

I write unfiltered about [agritech]({{ "/agri_tech/" | relative_url }}) (technology for farming), [agri inputs]({{ "/agri_inputs/" | relative_url }}) and [AI]({{ "/ai/" | relative_url }}). I have written here since October 2022, mostly to understand a subject better.

{% comment %} The three articles are the posts marked featured: true, newest first. {% endcomment %}
{% assign chosen = site.posts | where: "featured", true %}
{% include post-rows.html posts=chosen limit=3 format="medium" %}

### Exploring

I use AI every day and build small tools around it to learn what actually works. One of them turns raw text into presentations, and [I wrote up what it taught me]({{ "/AI_Doesnt_Understand_Taste_You_Have_to_Teach_It/" | relative_url }}).
