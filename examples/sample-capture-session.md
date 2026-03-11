# Sample GTD Capture Session

This shows what a typical capture session might look like.

## User starts the session

```
/gtd-capture
```

## Claude responds

What's on your mind? Just brain-dump everything - tasks, projects, ideas, concerns. I'll help you process it all.

## User brain-dumps

```
Okay here's what's on my mind:
- Need to finish the quarterly report
- Website is loading slowly
- Should probably call mom
- Thinking about learning Rust
- Team retreat planning
- That bug Sarah reported
- Want to start a podcast
```

## Claude starts processing

Great, let's process these one by one. Starting with "finish the quarterly report":

What specifically needs to happen to finish it? Is this writing, reviewing, or something else?

## User clarifies

```
I've written most of it, but I need to add the Q4 projections section and then have Jane review it.
```

## Claude clarifies further

So there are two actions here:
1. Add Q4 projections to quarterly report
2. Get Jane's review on the quarterly report

For the first action - do you have the data you need for Q4 projections, or do you need to gather it first?

## User responds

```
I need to pull the data from the analytics dashboard first.
```

## Claude structures it

Perfect, so we actually have three sequential actions:

1. Pull Q4 data from analytics dashboard
2. Add Q4 projections section to quarterly report
3. Send quarterly report to Jane for review

I'll create these in Things. Which area should this go in - Work?

## User confirms

```
Yes, Work area. And the first one should be tagged @computer.
```

## Claude creates tasks

Created in Things:

**Area**: Work

**Tasks**:
1. ✅ "Pull Q4 data from analytics dashboard"
   - Tags: @computer
   - Notes: For Q4 projections in quarterly report

2. ✅ "Add Q4 projections section to quarterly report"
   - After: Task 1 completes
   - Tags: @computer

3. ✅ "Send quarterly report to Jane for review"
   - After: Task 2 completes
   - Tags: @email

---

Next item: "Website is loading slowly"

Is this something you need to investigate, fix, or delegate?

## User continues

```
I should investigate why it's slow. Probably check the performance metrics.
```

## Claude creates next task

Created:

**Task**: "Check website performance metrics to diagnose slow loading"
- Area: Work
- Tags: @computer
- Notes: Website reported as slow - investigate root cause

---

Next: "Should probably call mom"

What's the purpose of this call? Catching up, or is there something specific to discuss?

## User specifies

```
Just catching up - haven't talked to her in a few weeks.
```

## Claude creates task

Created:

**Task**: "Call mom to catch up"
- Area: Personal
- Tags: @calls
- Notes: Haven't talked in a few weeks

---

Next: "Thinking about learning Rust"

Is this something you want to start now, or more of a someday/maybe idea?

## User considers

```
Someday/maybe - I'm interested but don't have time right now.
```

## Claude organizes it

Perfect. I'll add this to your someday/maybe list:

**Task**: "Learn Rust programming language"
- Area: Personal
- Tags: someday-maybe
- Notes: Interested for future learning

---

Next: "Team retreat planning"

This sounds like a project. What's the desired outcome?

## User defines outcome

```
We need to plan and execute a 2-day team retreat in Q2. Nothing booked yet.
```

## Claude confirms project

That's definitely a project. What's the very next action you can take to move this forward?

## User identifies next action

```
I should probably talk to Sarah to see if she has dates in mind, since she mentioned it.
```

## Claude creates project

Created:

**Project**: "Plan and execute Q2 team retreat"
- Area: Work
- Notes: 2-day retreat, Q2 timeline

**Next Action**: "Ask Sarah about preferred dates for team retreat"
- Project: Q2 team retreat
- Tags: @agenda-sarah

---

Next: "That bug Sarah reported"

What's the specific bug?

## User explains

```
Users can't upload files over 10MB. She reported it yesterday.
```

## Claude creates task

**Task**: "Fix bug: File upload fails over 10MB"
- Area: Work
- Tags: @computer, bug
- Notes: Reported by Sarah yesterday - investigate file upload limit

---

Last one: "Want to start a podcast"

Is this something you want to actively work on, or more exploratory?

## User clarifies

```
I want to explore it. Maybe research what it takes before committing.
```

## Claude suggests next action

So the next action would be something like "Research what's involved in starting a podcast"?

## User agrees

```
Yes, exactly.
```

## Claude creates final task

**Task**: "Research what's involved in starting a podcast"
- Area: Personal
- Tags: @computer
- Notes: Exploring idea - need to understand time/equipment/process commitment

---

## Claude summarizes

Perfect! We've processed everything:

**Created 3 sequential tasks** for quarterly report
**Created 1 task** for website performance
**Created 1 task** for calling mom
**Created 1 someday/maybe** for learning Rust
**Created 1 project + next action** for team retreat
**Created 1 task** for bug fix
**Created 1 task** for podcast research

Your mind is clear! Everything is in your trusted system. Anything else on your mind?

## User confirms

```
Nope, that's everything. Thanks!
```

## Claude wraps up

Great session! You captured 7 things and now they're all organized in Things. You have clear next actions and nothing is floating in your head.

Feel free to run `/gtd-capture` anytime you need to process thoughts!
