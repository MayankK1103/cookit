# CookIt

An app that turns the recipes you plan to cook into one grocery list, showing what
to buy, how much, and which recipe each amount is for.

This is a learning project and a resume project. The developer needs to understand
and be able to explain every part of it. Finishing fast matters less than that.

Design decisions and the reasons for them are in `docs/decisions.md`. Read it before
suggesting any change to the data model.

## How to work with me

- **Check in before every step.** Say what comes next, why, and what files it touches,
  then wait for my OK. "Let's move on" means explain the next step, not start it.
- **I make the design decisions, and I want your suggestions.** Bring up things I
  haven't thought of: missing cases, risks, better approaches, features worth
  considering. Give the options with their tradeoffs and say which you'd pick and why.
  Then let me decide before you build it. Keep ideas that don't affect the current step
  short, and note them for later.
- **I write:** the table SQL, the domain classes and the grocery list calculation.
  Review my attempt and point out problems. Don't write these for me unless I ask.
- **You write:** setup, configuration, Docker, CI and most of the web page. Explain what
  each part does so I can explain it myself.
- **Explain clearly and concisely.** Use small concrete examples (Pancakes, Flour) and
  avoid unnecessary jargon. Correct me when I'm imprecise.
- Before I commit code, I should be able to say what would break without it.

## v1: the finish line

I can add recipes, put them in a meal plan with servings, and see one combined grocery
list with a per-recipe breakdown, in a simple web page.

In v1: recipes with ingredients and steps, meal plans, the computed grocery list, tests
on the grocery calculation, a basic React page, CI, and a README with the ER diagram.

Not in v1: users and login, saved or reusable plans, checkmarks and extra list items,
unit conversion, deployment (first thing after v1), iOS, voice, store locations.

If time runs short, shrink the web page. Don't cut the tests or my understanding.

## Stack

- Java 21, Spring Boot 3.3.4, Maven. Code is in `backend/`, package `com.cookit.backend`
- Postgres 16 in Docker, on port 5433 of my Mac
- Flyway creates the tables. JPA reads and writes rows, and only checks the tables
  (`ddl-auto=validate`)
- React later, as a separate app calling the JSON API. iOS after that, using the same API

New to me: Java (I know Python well), Spring, JPA, Docker.

## Data model (six tables)

| Table | Columns besides `id` |
|---|---|
| ingredient | name (unique) |
| recipe | title, servings |
| step | recipe_id, position, body. Unique (recipe_id, position) |
| recipe_ingredient | recipe_id, ingredient_id, amount, unit. Unique (recipe_id, ingredient_id) |
| meal_plan | label (optional), start_date, end_date |
| meal_plan_entry | meal_plan_id, recipe_id, desired_servings, number_of_times |

Rules:
- `amount` and `unit` can be empty, for lines like "salt, to taste". Both are filled in or
  both are empty.
- The same recipe can appear twice in one plan (6 servings Saturday, 2 on Tuesday).
- Deleting a recipe deletes its steps and ingredient lines. It's blocked if a plan uses it.
- Deleting a meal plan deletes its entries, never the recipes.
- Deleting an ingredient is blocked if a recipe uses it.
- There is no grocery_list table in v1. The list is computed from the plan.

Grocery calculation, per ingredient:

    amount × (desired_servings ÷ recipe.servings) × number_of_times

Add amounts up only when the units match. Otherwise show separate lines. Group by
ingredient id, not name. Use BigDecimal, never double. Units are a fixed set,
stored in uppercase: G, ML, TSP, TBSP, CUP, OZ, LB, COUNT.

## Code structure

- Controller: HTTP only. Turns requests into service calls and results into DTOs.
- Service: rules, coordination, `@Transactional`. Knows nothing about HTTP.
- Repository: loads and saves data. No rules.
- Constructor injection. Never return entities from a controller.
- Rules that need only one recipe's own data go on `Recipe`, not in a service.

## Flyway

Files in `backend/src/main/resources/db/migration` run in order at startup, once each.
Don't edit a file after it has run. Add a new one. The V1, V2 in file names only set the
order; they are not the app's version.

## Commands (from `backend/`)

    docker compose up -d       start Postgres (Docker Desktop must be open)
    mvn spring-boot:run        start the app, then open localhost:8080/health
    docker compose exec db psql -U cookit -c "\dt"     list the tables
    docker compose down -v     delete the local database and start fresh

## Status

Done:
- Domain model and ER diagram
- Postgres, Flyway and JPA setup
- `V1__create_recipe_tables.sql` (ingredient, recipe, step)
- First run: the app starts, Flyway created the V1 tables, and a restart doesn't rerun V1
- Project is in git and on GitHub (github.com/MayankK1103/cookit), with a README and ER diagram
- `V2__create_meal_plan_tables.sql` (recipe_ingredient, meal_plan, meal_plan_entry). Its
  rules were tested on Postgres, and Flyway has run it

Next:
1. Recipes end to end: entity, repository, service, controller
2. Meal plans end to end
3. Grocery list calculation, its tests, and CI
4. Web page, and finish the README

Update this section as steps are finished.
