---
title: 'How to do: tolerance'
description: Using the tolerance for articles that are delivered in packs
---

Some suppliers don't deliver single items, but only full packs, which we can divide among ourselves. It is similar for goods that are ordered loose in a bulk package, from which each ordergroup then takes the amount it ordered. The orders of the ordergroups probably won't add up exactly to full packs. Example: 28 packets were ordered and there are 10 packets in each pack. So only 2 packs, i.e. 20 packets, are ordered, and many ordergroups end up with nothing. But if someone had been willing to take 2 extra packets in such a case, 30 packets (i.e. 3 packs) could have been ordered. This is what the tolerance is for: how many extra units would you take at most so that the numbers add up?

**Please note:** Foodsoft doesn't show how much the tolerance amount would cost you, and it doesn't stop you from overdrawing your account this way. Make sure that you have enough credit in your account by the time the order is settled!

You can only enter a tolerance for articles for which several ordergroups share a pack. All other articles don't have this field.

If the numbers don't add up at the moment, the row is reddish, and "Missing" shows how many units are currently still missing for the next full pack. There are two numbers each for the amount and the tolerance (here "0 + 0"): The first number is how many you would actually get at the moment (for yourself). The second is how many you might additionally get if the order changes. I recommend always simply adding the two numbers together and not going by the current state, because things can still change. To make this less confusing, here is an example of an order with three ordergroups. They are ordering eggs: the supplier delivers them in packs of 10, and the members can order them individually.

![](/uploads-de/tutorials-toleranz-01.png)

Nobody has ordered yet. Now the first ordergroup orders 1 egg:

![](/uploads-de/tutorials-toleranz-02.png)

The number under "Missing" now jumps to 9, because 9 more eggs would have to be ordered for the numbers to add up. That is why the 1 egg ordered is shown as the second number ("0 + 1"): at the moment, the ordergroup wouldn't get it.

![](/uploads-de/tutorials-toleranz-03.png)

The first ordergroup increases its tolerance by 1, i.e. it wants at least 1 egg, but would also take 2. This reduces the missing amount to 8.

![](/uploads-de/tutorials-toleranz-04.png)

Under "Ordered", the order overview now shows "amount + tolerance". Since this isn't enough for a pack, the ordergroup wouldn't get anything.

![](/uploads-de/tutorials-toleranz-05.png)

Now it is the second ordergroup's turn. The row is red right away, although this ordergroup hasn't ordered anything yet.

![](/uploads-de/tutorials-toleranz-06.png)

The second ordergroup wants 2 eggs, but could take up to 5 if necessary, so it enters 2 as the amount and 3 as the tolerance.

![](/uploads-de/tutorials-toleranz-07.png)

Now it is the third ordergroup's turn. As soon as it enters 2 as the amount, the row is no longer red but yellow, because only 1 more egg is needed for the numbers to add up.

![](/uploads-de/tutorials-toleranz-08.png)

The third ordergroup also enters a tolerance of 1. The numbers now add up, the row turns green, and the numbers jump to the left of the + (so the amount is "2 + 0" instead of "0 + 2" as before), because the ordergroup would now get this amount.

![](/uploads-de/tutorials-toleranz-09.png)

If the third ordergroup increases its tolerance by 1 again, however, this is added to the right of the +, because the ordergroup wouldn't get it as things stand.

![](/uploads-de/tutorials-toleranz-10.png)

But if the third ordergroup increases its amount by 1 instead, the tolerance is no longer relevant at the moment and moves completely to the right of the +.

![](/uploads-de/tutorials-toleranz-11.png)

Order result for the third ordergroup: "Ordered" shows amount + tolerance. But since it would currently only get the amount, "Available" shows 3.

![](/uploads-de/tutorials-toleranz-12.png)

Now a look at the order overview, which only admins can see: Foodsoft automatically works out how to fill the pack. Since "Anton und Co" and "Familie A." ordered first, their tolerance is used for this. The tolerance of "Franz B." (the third ordergroup) is then no longer needed, so "Received" only shows the amount.

![](/uploads-de/tutorials-toleranz-13.png)

The first ordergroup now increases its amount by 3.

![](/uploads-de/tutorials-toleranz-14.png)

This reduces the amount that the other ordergroups would get. Since the first ordergroup ordered first, its tolerance is still taken into account first, and the tolerance of the other ordergroups isn't relevant at the moment.

![](/uploads-de/tutorials-toleranz-15.png)

The first ordergroup increases its amount by 1 again, which makes its own tolerance irrelevant too.

![](/uploads-de/tutorials-toleranz-16.png)

Now the ordered amounts add up exactly even without tolerance, so the tolerance is ignored everywhere.

![](/uploads-de/tutorials-toleranz-17.png)

The first ordergroup increases its amount by 1 yet again. This one is no longer part of the pack, so it couldn't be delivered at the moment and is shown to the right of the +. "Missing" now shows "3", because three more eggs are needed to fill a second pack (thanks to the tolerance).

![](/uploads-de/tutorials-toleranz-18.png)

The order overview doesn't allocate the 6th egg to the first ordergroup, because it was the last one ordered.

![](/uploads-de/tutorials-toleranz-19.png)

Now the second ordergroup takes another look and increases its amount to 4. Only 1 more egg is now needed to order two packs, so the row turns yellow.

![](/uploads-de/tutorials-toleranz-20.png)

The second ordergroup also increases its tolerance by 1. Now the numbers add up and all of them jump to the left.

![](/uploads-de/tutorials-toleranz-21.png)

This is because the tolerance of all ordergroups is now used again to reach a total of 20 eggs (2 packs of 10).
