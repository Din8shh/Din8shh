---
title: How I built a dashboard with AI that shows why a territory is behind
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

I built the dashboard our farm mechanisation teams at UPL use to follow the daily work. It shows which territory is behind, why it is behind and whom to call, and it lets each team work out how to meet its target. I built it with AI, and it took a lot of iterations, because AI didn’t know our work.

## What was going wrong

A spray machine can do zero acres for three different reasons. It is waiting for a repair, it has no operator, or it just wasn’t put to use. We followed the daily work in Excel, and in a sheet of acres all three look the same, because the number is zero each time.

So when a territory was behind, we could see that it was behind, but it was difficult to see why. Once we knew there was a problem, we couldn’t call the person responsible straight from the sheet. It also didn’t tell us what corrective action to take, or what run rate we had to maintain to meet our targets. And nobody could simulate that for themselves.

## What I wanted from it

So I wanted a dashboard that takes us from the day’s number to the reason behind it, and from the reason to the person we need to call. From there it should show what we have to do each day to meet the target.

In the screenshots below, the names of the places are real, but the numbers, the people and the shops are all made up.

## Building it with AI

I built it with AI, and it could build what I described. But it didn’t have the business context. It didn’t know which metrics are crucial for us to track every day, so it would miss some of the ones we want to look at quickly. The home page needed the most explaining.

What I explained came from our daily operational calls. I had seen how those calls happen and which metrics the discussion is usually around. If we talk about a number every day, it should be on the first page. It took multiple iterations to get there, and this is how it came out.

{% include case-study/shot.html name="daily" %}

The same thing happened with the machines that didn’t run. It started as a single count of idle machines. But a count doesn’t tell us what to do, so I asked for the reasons. Then too many machines were sitting under “other”, so the ones with no signal for two days or more got their own group. After that I asked for the number of days each machine had been in repair.

{% include case-study/shot.html name="why" %}

I have written before that [AI doesn’t understand taste and you have to teach it]({{ "/AI_Doesnt_Understand_Taste_You_Have_to_Teach_It/" | relative_url }}). It was the same here with our daily work.

## One day on the dashboard

On this day the first page shows 10,545 acres, and 857 of the 960 machines worked. If we stopped here, we would call it a normal day. But when all the territories are added together, the good ones can hide a weak one.

So there is a map. The fewer acres a territory has done, the paler it looks, and here the pale one is Kaithal. Only 22 of its 80 machines ran, while the other territories ran almost all of theirs. Kaithal is behind only because I needed one territory that is.

{% include case-study/shot.html name="map" %}

A table can also tell me which territory is the lowest. I wanted the map because it shows the neighbours as well. The territories around Kaithal worked as usual, so I wouldn’t put it down to rain or a slow week for spraying. The reason is probably inside that one territory.

So we open Kaithal and see each machine with its reason. Of the 58 that didn’t run, 34 were under maintenance and 14 had no operator. This is the part that was difficult to see in Excel.

{% include case-study/shot.html name="reasons" %}

From the list we can open any machine. This one has been under maintenance for four days and last sprayed on 10 December. On a phone, the same page has buttons to call the operator or the cluster incharge, so we can get to the bottom of it.

{% include case-study/shot.html name="unit" %}

But Kaithal may not be the only place that needs attention, so there is also a page called Where to focus. It takes the machines that stopped in all the territories, 103 on this day, and estimates that they could bring back 866 acres a day. If hardly anyone nearby was spraying, most of those acres were not there to be done, and I didn’t want the page to promise them. So it takes each stopped machine at its own usual pace, and counts less of it when fewer machines nearby ran in the last three days.

It then puts the machines into three groups: put the machine to use, find an operator, or get it fixed. I grouped them this way because it is usually not the same person who does all three. More than half of the acres here are with the machines that need fixing, so on this day I would start with the repairs.

{% include case-study/shot.html name="focus" %}

### What it takes to meet the target

The calls are there to get the stopped machines running. But that alone may not meet the target.

In this example the target is last season’s average, 580 acres a machine by 31 December, and there are 17 days left. The dashboard has a simulator that shows where the season will end. At the pace of the last seven days, with 858 machines running and each one doing 11.6 acres a day, it ends at 552.

{% include case-study/shot.html name="simulator" %}

At 11.6 acres each we would need 994 machines running every day, and there are only 960. So even if every machine ran, we would still be short, and each machine has to do more acres as well. With 915 machines running and 12.6 acres from each, which is one acre more a day, we reach the target.

{% include case-study/pair.html name="plan" %}

I wanted the teams to work this out themselves, because being told a target is different from working out how you will reach it. In the simulator they can change how many machines run and how many acres each one does in a day, and see where the season ends. So they can find the run rate they need to maintain and plan accordingly. Getting one more acre from a machine is also different work from getting it repaired, so they have to plan for both.

### Each team sees its own work

I felt a field technician shouldn’t have to go through every state’s numbers to find their own cases. So it is one dashboard, and the PIN decides what opens. The parent PIN shows every state and every team, a state team sees only its own state, and a technician sees only the cases assigned to them.

{% include case-study/levels.html %}

A smaller view also shows things that the full one hides. Across all territories 89% of the machines worked. When the same page is narrowed to Haryana it is 83%, because Kaithal is a bigger part of it, so you can tell from the first page that something is off.

{% include case-study/pair.html name="team" %}

## What changed

The teams now use it for a quick update of the daily progress and to see where we need to focus. When something is out of the ordinary, they get to the root cause quickly and fix it, and on a phone they can call the person responsible from the same page. They also know the target, and what they have to run each day to meet it.

## What I’d tell someone else in operations

If you run operations and want to build something like this with AI, I’d say go for it, but keep enough time for the iterations.

Before you ask for a home page, listen to your daily calls and note which metrics the discussion is around. Put those first. AI can build the page, but it doesn’t know what your team talks about unless you tell it.
