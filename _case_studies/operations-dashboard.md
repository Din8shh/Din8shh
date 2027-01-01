---
title: How I built our operations dashboard with AI
description: How I built a dashboard with AI that shows our teams which territory is behind, why, and what it takes to meet the target.
summary: How I built a dashboard with AI that shows our teams which territory is behind, why, and what it takes to meet the target.
date: 2027-01-01
role: I built it
period: "2026"
built_with:
  - AI
status: In use
order: 1
---

## What was going wrong

We used Excel to follow the daily work in farm mechanisation at UPL. It told us what was happening in every state and every territory, but it was difficult to see why. If a territory was behind, we couldn’t tell from the sheet whether it was because there was no operator or because of something else.

A spray machine can stop because it is waiting for a repair, because it has no operator, or because it just wasn’t put to use. In a sheet of acres all three look the same, because the number is zero each time.

Once we knew there was a problem, we couldn’t call the person responsible straight from the sheet. It also didn’t tell us what corrective action to take, or what run rate we had to maintain to meet our targets. And nobody could simulate that for themselves in Excel.

## What I wanted from it

So I wanted the dashboard to do what Excel didn’t. It should take us from the day’s number to the reason behind it, and from the reason to the person we need to call. And it should show what we have to do from there to meet the target.

I’ll explain it with one day. The names of the places are real, but the numbers, the people and the shops in the screenshots are all made up. Kaithal is behind in this example only because I needed one territory that is.

## One day on the dashboard

The first page has the numbers we want to see at a quick glance. The acres sprayed yesterday come first, with the season so far under them, and next to that is how many machines worked and how many have an operator. In this example it is 10,545 acres, and 857 of the 960 machines worked.

{% include case-study/shot.html name="daily" %}

If we stopped here, we would call it a normal day, and for most territories it was. But when all the territories are added together, the good ones can hide a weak one. That is why there is a map. The fewer acres a territory has done, the paler it looks, and in this example the pale one is Kaithal. Only 22 of its 80 machines ran, while the other territories ran almost all of theirs.

{% include case-study/shot.html name="map" %}

A table can also tell me which territory is the lowest. I wanted the map because it shows the neighbours as well. Here the territories around Kaithal worked as usual, so I wouldn’t put it down to rain or a slow week for spraying. The reason is probably inside that one territory.

Before we go into it, there is a page called Where to focus, because Kaithal may not be the only place that needs attention. In this example 103 machines stopped across all the territories, and the page estimates that they could bring back 866 acres a day. It takes each stopped machine at its own usual pace, and counts less of it when fewer machines nearby ran in the last three days. If hardly anyone nearby was spraying, most of those acres were not there to be done, and I didn’t want the page to promise them.

{% include case-study/shot.html name="focus" %}

It then puts the stopped machines into three groups by what we have to do: put the machine to use, find an operator, or get it fixed. I grouped them this way because it is usually not the same person who does all three. More than half of the acres here are with the machines that need fixing, so on this day I would start with the repairs.

Then we open Kaithal and see each machine with its reason. Of the 58 that didn’t run, 34 were under maintenance and 14 had no operator. This is the part that was difficult to see in Excel.

{% include case-study/shot.html name="reasons" %}

From the list we can open any machine. This one has been under maintenance for four days and last sprayed on 10 December. On a phone, the same page has buttons to call the operator or the cluster incharge, so we can call them directly and get to the bottom of it.

{% include case-study/shot.html name="unit" %}

### What it takes to meet the target

Everything up to here is about yesterday. The other half is what we have to do in the days that are left.

On the dashboard everyone knows the target, and there is a simulator to work out how to meet it. They can play around with how many machines have to run and how many acres each one has to do in a day, and see where the season ends. So they can find the run rate they need to maintain and plan accordingly.

In this example the target is last season’s average, 580 acres a machine by 31 December, and there are 17 days left. At the pace of the last seven days, with 858 machines running and each one doing 11.6 acres a day, the season ends at 552.

{% include case-study/shot.html name="simulator" %}

The first answer is to get the stopped machines running, and that is what the calls are for. But at 11.6 acres each we would need 994 machines running every day, and there are only 960. So even if every machine ran, we would still be short, and each machine has to do more acres as well. With 915 machines running and 12.6 acres from each, which is one acre more a day, we reach the target.

{% include case-study/pair.html name="plan" %}

I wanted the teams to try this themselves, because being told a target is different from working out how you will reach it. Getting one more acre from a machine is also different work from getting it repaired, so they have to plan for both.

### Each team sees its own work

I also made it multi-level. It is one dashboard, and the PIN decides what opens. The parent PIN shows every state and every team. A state team sees only its own state, and a field technician sees only the cases assigned to them. I felt a technician shouldn’t have to go through every state’s numbers to find their own cases.

{% include case-study/levels.html %}

A smaller view also shows things that the full one doesn’t. In this example 89% of the machines worked across all territories. When the same page is narrowed to Haryana it is 83%, because Kaithal is a bigger part of it, so you can tell from the first page that something is off.

{% include case-study/pair.html name="team" %}

## Building it with AI

I built all of this with AI, and it took a lot of iterations. The page that needed the most explaining was the first one, the home page.

AI could build what I described, but I was the one who had the business context. It didn’t know which metrics are crucial for us to track every day, so it would miss some of the ones we want to look at quickly. I had to handhold it there, and explain which metrics need to be on the home page.

What I explained came from our daily operational calls. I had seen how those calls happen and which metrics the discussion is usually around. If we talk about a number every day, it should be on the first page, where we can see it at a glance. It took multiple iterations to get there, and the first page in this example is how it came out.

The same thing happened with the machines that didn’t run. It started as a single count of idle machines. I asked for the reasons, because a count doesn’t tell us what to do. Then too many machines were sitting under “other”, so the ones with no signal for two days or more got their own group. After that I asked for the number of days each machine had been in repair.

{% include case-study/shot.html name="why" %}

I have written before that [AI doesn’t understand taste and you have to teach it]({{ "/AI_Doesnt_Understand_Taste_You_Have_to_Teach_It/" | relative_url }}). It was the same here with our daily work.

## What changed

The teams now use it for a quick update of the daily progress and to see where we need to focus. When something is out of the ordinary, they get to the root cause quickly and fix it. And if they are on a phone, they can call the person responsible from the same page. They also know the target, and what they have to run each day to meet it.

## What I’d tell someone else in operations

If you run operations and want to build something like this with AI, I’d say go for it, but keep enough time for the iterations.

Before you ask for a home page, listen to your daily calls and note which metrics the discussion is around. Those are the ones to put first. AI can build the page, but it doesn’t know what your team talks about unless you tell it.

And don’t stop at showing what happened. Show the reason and whom to call, and then what has to be done to meet the target.
