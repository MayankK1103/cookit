# Journal

Real problems, how they were fixed, and what I learned.

## 2026-12-28: Testing a migration before Flyway runs it
Problem: once Flyway has run a file, it can't be edited, so a mistake in V2 would need a V3.
My drafts had some, such as INT for amount (no half cups) and CASCADE on ingredient_id
(deleting Flour would have removed it from every recipe).
Fix: reviewed the SQL, then ran it in a transaction, tried good and bad rows, and rolled back.
Learned: for each foreign key, ask if the row is part of the thing being deleted (CASCADE) or
only uses it (RESTRICT).
Numbers: 18 of 18 checks behaved as designed, run with psql on Postgres 16.

## 2026-12-26: Git was making up my email
Problem: no name or email was set, so git had been inventing addresses from my computer's
name, which GitHub can't link to my account.
Fix: set both with git config --global, using GitHub's private address.
Learned: check the author in git log on a new computer.
