# Black Friday delivered badly. The worst month had no promotion.

A study of 96,478 delivered orders on a Brazilian e-commerce marketplace, asking what actually costs a store its reviews and its customers.
[olist-one-pager.pdf](olist-one-pager.pdf)
## The question

A marketplace runs its biggest promotion of the year in late November. Revenue rises, and so do the complaints. Does the promotion cause the damage, or was the damage already there?

## Data

The Olist Brazilian e-commerce public dataset: roughly 100,000 orders from September 2016 to October 2018, with items, payments, reviews, delivery timestamps and promised delivery dates. Raw CSVs loaded into MySQL 8, schema olist. Analysis restricted to delivered orders: 96,478 of them carry both a delivery date and a promised date.

## Method

All analysis is SQL, in the sql/ folder, run against the raw tables with no pre-aggregation. Two definitions were fixed before measuring: revenue is the sum of every payment recorded for an order, and late means the delivery timestamp is after the promised date. Every relationship that looked obvious was then tested by splitting the data rather than assuming it.

## Findings

*1. The promotion is concentrated in one week.* Black Friday week, 20 to 26 November 2017, carried 3.01% of all delivered revenue in the period (464,219.77 of 15,422,461.77), about two and a half times an average week.

*2. That week delivered badly.* Late deliveries ran 19.4% in Black Friday week against 7.8% for the rest of the period: one order in five, against one in thirteen.

*3. The reviews followed, and the lateness explains most of the gap.* Average review score that week was 3.85 against 4.17, and orders scoring one or two stars ran 19.8% against 12.6%. Split by delivery, orders that arrived on time scored 4.21 that week against 4.30 for the rest of the year, essentially the same number. Late orders scored 2.31 against 2.59. Holding that week's own scores fixed and substituting the normal share of late orders raises its average from 3.85 to 4.07, 3. so about 69% of the gap is the higher share of late orders, not a lower score for orders that arrived on time.

![Average review score by delivery outcome](charts/02_reviews.jpeg)

*4. But volume does not explain the late rate. * Across the twenty months with real volume the late rate ranges from 1.4% to 21.4%. In 2018 monthly volume sits between 6,099 and 7,069 delivered orders while the late rate swings from 1.4% in June to 21.4% in March. March 2018 was worse than Black Friday week, at the same monthly volume and with no promotion. The promotion coincided with a failure that happens anyway. 

![Delivered orders per month against the late rate](charts/01_late_by_month.jpeg)

*5. And the customers do not come back anyway.* Of 86,950 customers acquired between January 2017 and July 2018, 420 (0.48%) placed another delivered order in the following calendar month, and 1,683 of them (1.94%) ever placed another delivered order at any later point. The ones who do return do not become more loyal: for the January to July 2017 cohorts the next-month return rate falls from 0.47% in month 1 to 0.18% by month 12.

![Customers who came back, by month after their first order](charts/03_returns.jpeg)

## What I would do with it

Track the late rate weekly with a named owner, because it fails in bursts rather than drifting, and March 2018 shows a failure arriving with no campaign to blame. When a promotion week does arrive, staff for two and a half times the volume or promise longer dates. Judge the promotion on review score and late rate, not on revenue. And stop measuring success by new customers when the next-month return rate is 0.48%.

## Limits

One marketplace, one country, delivered orders only. August 2018 is incomplete because the data ends there. The review comparison is descriptive: both late and on-time orders scored slightly lower that week, and how late those orders actually were was not measured, so delivery timing is the largest identified part of the gap rather than the only one. The monthly series is descriptive too: this data shows when delivery failed, not why.

## Reproducing it

Load the raw CSVs into MySQL as schema olist, then run the files in sql/ in order. Each file is standalone and names the table it reads.

## Data and licence

Data: Olist, Brazilian E-Commerce Public Dataset by Olist, licensed CC BY-NC-SA 4.0. This study uses the data for non-commercial analysis, attributes Olist as the source, and shares any derived material under the same licence. No raw rows are redistributed here.