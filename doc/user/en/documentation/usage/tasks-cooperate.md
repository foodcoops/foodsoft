---
title: Getting involved
description: >-
  Functions for coordinating and distributing tasks transparently
---

Most foodcoops only work because their members help voluntarily and without pay. Some of this work, such as organising and settling orders, is essential for the foodcoop to function at all. To keep things fair, and so that nobody feels overburdened, it is important that you contribute too. This page explains how Foodsoft can help your foodcoop to share out tasks fairly.

> Not all foodcoops use these functions of Foodsoft. So they may not be activated and therefore not visible. Ask your foodcoop how you can get involved.
{.is-info}

# Tasks

If your foodcoop uses this function, you can find a list of the current tasks in Foodsoft [on the dashboard under *Open tasks*](/en/documentation/usage/navigation):

![Open tasks](/uploads-de/usage-tasks-cooperate-aufgaben-offen.png)

and there under *Show all tasks*, or in the menu [Foodcoop \> Tasks](/en/documentation/usage/navigation):

![List of tasks](/uploads-de/usage-tasks-cooperate-aufgaben1.png)

## Accepting a task

Please support your foodcoop by accepting tasks. If a task still needs people, there is a grey field with the number of people still needed in the column *Who is doing it?*. People shown in green have signed up for the task themselves. People shown in red were entered by someone else and haven't confirmed this yet.

The people in your foodcoop who created the tasks should have chosen titles that are self-explanatory. The estimated time in hours (h) is shown in brackets.

Click *Accept task* if you would like to take part. This takes you to the page *My tasks*. Here you can check at any time which tasks you have accepted (you can open it with the menu [Foodcoop > Tasks](/en/documentation/usage/navigation)).

> If you are new to your foodcoop, it is best to sign up for a task that another member has already signed up for, or to ask an experienced member to sign up together with you.
{.is-info}

> Foodsoft sends you a reminder the day before the task is due.
{.is-info}

> Pay special attention to the date of the task. There are often tasks with the same name that are repeated every week, for example.
{.is-warning}

> Just because you have signed up for a task doesn't mean that it is done. So don't click *Done?* yet, because the task would then be archived and no longer displayed. Only click *Done?* when you have completed 100% of the task.
{.is-warning}

> You can also sign up someone else by clicking *Edit* and entering that person's name under *Responsible users*. However, they then have to confirm it. Until they have done so, their name is shown in red.
{.is-info}

## Giving up a task

Did you sign up for a task by mistake, for example, and would like to remove yourself again?

1. Click the **task title** (blue link)
1. **Edit** (never Delete: that deletes the entire task, including the other people who have already signed up!)
1. Under **Responsible users**, remove your name from the list by clicking the x to the right of your name or ordergroup
1. Save with "Update Task"

![Editing a task](/uploads-de/usage-tasks-cooperate-aufgabe2.png)

## Creating a task yourself

If you need help from others in your foodcoop, you can also create a task yourself under *Foodcoop \> Tasks \> Create new task*.

> To make sure that someone signs up, you usually also have to [send a message to everyone](/en/documentation/usage/communication) that points out the task.
{.is-info}

## Task lists

There are several views of the task list, each showing a slightly different selection of tasks:
- **Open tasks** (dashboard): future tasks that still need people. Tasks are no longer displayed once the required number of people has been reached or the date of the task is in the past.
- **All tasks** (Dashboard > Show all tasks, Foodcoop > Tasks > All tasks): past and upcoming tasks that haven't been marked as done yet
- **My tasks** (Foodcoop > Tasks > My tasks): upcoming tasks that I have accepted
- **Completed tasks (archive)** (Foodcoop > Tasks > Completed tasks (archive))

## Group tasks

...

## Deleting a task

> Please don't delete a task that you didn't create yourself! There is no undo function. See "Giving up a task" above for how to remove yourself from a task.
{.is-warning}

# Apple point system

In short:

* Apple points **show personal commitment** in the last 6 months **compared** to everyone **in %**
  * 100 apple points = average of all members
* **COMPLETED tasks** and **closed orders change apple points**
  * → your own go up, and everyone else's go down
  * the duration (1-3h) of the task is taken into account
* You can define a **required number of apple points** for **ordering** (Configuration)
  * For exceptions, see [Required apple points and order stop](#required-apple-points-and-order-stop)

> **Tip: transparency without pressure or punishment**
> You can also set the required number of apple points for ordering to 0.
{.is-info}

> **Tip: creating and assigning tasks automatically**
> Assigned and recurring tasks can reduce the effort (of entering e.g. "all" tasks manually). However, they have to be marked as "done" later in order to count.
{.is-info}

> **Tip: combining tasks - all or nothing?**
> You can combine several tasks into one. A rule of thumb borrowed from elsewhere:
> "as much as necessary, as little as possible"
{.is-info}

> The **duration of a task (1-3h)** is taken into account and **can affect how meaningful the points are:**
>
> If not every task is weighted equally or the duration is wrong, the number of apple points becomes less meaningful. In extreme cases, this could lead to an unintended/"unfair" order stop.
{.is-warning}

> **Only COMPLETED tasks count:**
>
> Just accepting a task doesn't count -> the "done" box must be ticked, or the "Done?" button must be clicked.
{.is-warning}

> **Unintended order stops when using a minimum number of apple points:**
> If only certain tasks are entered, for example, the points may become less meaningful. In extreme cases, this may be seen as unfair or even lead to unwanted order stops.
>
> Tip: Discuss among yourselves which tasks can and should be recorded, and which should perhaps remain unseen. Also take the duration of the tasks into account, define tasks that take the "same" amount of time, or agree that every task counts the same.
>
> Work your way towards a minimum number of apple points that suits your foodcoop. If the limit is too high, it may lead to unpleasant situations or even cause arguments.
{.is-warning}

## Background

> If the apple point system is activated, members have to complete tasks in order to be able to order: you can only order if you have at least a certain number of apple points. You get apple points for every completed task.
>
> A foodcoop depends on its members getting involved. To create a bit of transparency, a point system was devised for the foodcoop "FC Schinke09", which ordergroups can use to compare their commitment with the rest of the foodcoop. This is how it works:
>
> There are points for every completed task, depending on its duration. These are then set in relation to the order sums (of all closed orders). Currently, all tasks and orders of the last 6 months are counted.
>
> The factor is then compared with the average of the whole foodcoop. So that the result isn't a cryptic number, the foodcoop average is normalised to 100. An example:
>
> If the group Sahneschnitten has 95 apples, it is only 5% below the average. Good job!

Source: https://github.com/foodcoops/foodsoft/wiki/%C3%84pfel-u.-Birnen (in German)

## Required apple points and order stop

> It is possible to stop ordergroups from ordering if their number of apples falls below a certain limit. This doesn't apply to
>
> * new ordergroups (fewer than 6 orders in total)
> * 'inactive' ordergroups (fewer than 3 orders in the last 6 months)
>
> Ordergroups can also be exempted from the stop manually (see Administration).

Source: https://github.com/foodcoops/foodsoft/wiki/%C3%84pfel-u.-Birnen (in German)
