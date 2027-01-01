---
layout: profile
title: About
permalink: /about/
redirect_from:
  - /what_im_doin_now/
  - /uses_this/
description: Dinesh Yadav founded Farmer Amigo, built products for farmers at FarMart, and now leads budgeting and P&L management for farm mechanisation at UPL.

# The words on this page live here: the summary and "What I do" below the second
# dashed line, the lists above it. The contact sentence and the channels live in
# _data/profile.yml.
updated: 2027-01-01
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
      text: >-
        I built a crop calendar covering 23 crops. I also redesigned the app’s
        home screen, which cut user churn by 15%, and ran a farm credit project
        with women farmer groups near Pune.
    - dates: Dec 2020 to Sep 2022
      role: Founder
      organisation: Farmer Amigo, rural Bengaluru
      text: >-
        I built farming communities in groups of 20, each led by a farmer
        partner. We delivered agri inputs within 24 hours and ran a ₹199-a-month
        membership with crop and weather advisory. We had to pause for lack of
        funding.
    - dates: Oct 2019 to 2020
      role: Field Assistant
      organisation: SWAL Corporation, a UPL company
      text: >-
        I visited over 1,000 farmers and introduced three new products to the
        Hosur market in Tamil Nadu, through field trials with farmers and
        dealers.
    - dates: 2015 to 2019
      role: B.Sc in Agriculture
      organisation: PGP College of Agricultural Sciences

# Two to four results. Each fact runs on into its label as one line. With no
# rows, the whole section disappears.
selected_work:
  heading: Selected work
  rows:
    - fact: 20,000 farmers
      label: subscribed to the crop calendar I built at FarMart.
    - fact: 2,000+ farmers
      label: served by Farmer Amigo, the startup I founded.
    - fact: 1,300+ agriculture students
      label: from 13 states, in the Discord community I started in 2020.

contact:
  heading: Get in touch
---

I’m an agritech operator. I started in farmers’ fields in 2019, founded Farmer Amigo, then built products for farmers at FarMart. Now I’m on the business side of farm mechanisation at UPL. I also write here about agritech, agri inputs and AI.

## What I do

### Work

I’m Manager, Growth Strategies at [UPL]({{ site.data.profile.employer.url }}), based in Bengaluru. I lead budgeting and P&L management for farm mechanisation, where farmers book spraying and other services by the acre. I started our equipment leasing business from zero. I was product manager for crop monitoring too, from onboarding farmers to NDVI-based advisory and spray records. And I built an operations dashboard with AI that the team now uses.

### Writing

I write unfiltered about [agritech]({{ "/agri_tech/" | relative_url }}), [agri inputs]({{ "/agri_inputs/" | relative_url }}) and [AI]({{ "/ai/" | relative_url }}), mostly to understand things better: why farmers stick with their local retailer, or whether direct-to-farmer marketplaces can work. I’ve been at it since October 2022.

{% comment %} The three articles are the posts marked featured: true, newest first. {% endcomment %}
{% assign chosen = site.posts | where: "featured", true %}
{% include post-rows.html posts=chosen limit=3 format="medium" %}

### Exploring

I’m obsessed with how AI is reshaping knowledge work, and what it can do for farmers. I built a tool that turns raw text into presentations, and it taught me that [AI doesn’t understand taste until you teach it]({{ "/AI_Doesnt_Understand_Taste_You_Have_to_Teach_It/" | relative_url }}).
