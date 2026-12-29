# Design decisions

What was decided, why, and what was given up. Add to it at milestones (design, building,
deploying). If a decision changes, keep the old one and say what replaced it.

## Data model

**1. The amount lives on RecipeIngredient, between Recipe and Ingredient.**
"2 cups" only means something as "flour, in pancakes". On Ingredient, recipes would
overwrite each other's amounts. On Recipe, one field can't hold many ingredients' amounts.

**2. Ingredients are shared, not copied into each recipe.**
The grocery list combines flour across recipes by its id. Separate copies could only be
matched by name, and "Flour" and "all-purpose flour" wouldn't match.

**3. Servings and number of times live on MealPlanEntry, between MealPlan and Recipe.**
One plan has pancakes for 6 and chili for 4, and pancakes may be for 2 next week. So the
number belongs to neither the plan nor the recipe alone.

**4. The same recipe can appear more than once in a plan.**
Pancakes for 6 on Saturday and for 2 on Tuesday are two entries.

**5. A recipe can't list the same ingredient twice.**
This stops accidental duplicates from doubling the grocery amount. Given up: "butter for
the crust" and "butter for the filling" as separate lines.

**6. An ingredient line can have no amount or unit.**
Real recipes say "salt, to taste". The list then shows just "Salt".

**7. Steps have their own position.**
Tables have no order, and ids only show insertion order, so a step added later in the
middle would sort last.

**8. Meal plans have a start and end date instead of being fixed to a week.**
People also shop for a few days or for two weeks. The label is optional display text.

**9. Deletes follow ownership.**
Things a parent owns go with it: a recipe's steps and ingredient lines, a plan's entries.
Shared things are protected: a recipe used in a plan, an ingredient used in a recipe.

**20. Units are a fixed list of eight, and the database enforces it.** (2026-12-28)
G, ML, TSP, TBSP, CUP, OZ, LB, COUNT. A typo like CUPZ would quietly split one ingredient
into two grocery lines, so a CHECK rejects it. OZ and LB are there because US recipes use
them. Uppercase matches Java enum names. Given up: 1 lb + 8 oz shows as two lines, and a new
unit needs a migration. Claude brought it up, and we worked out the reasoning together.

**21. An amount and its unit come together, or both are empty.** (2026-12-28)
"2" with no unit could mean 2 cups or 2 eggs. Eggs are stored as 3 COUNT. Given up: typing
just "3 eggs" without picking a unit. Claude brought it up, and we worked out the reasoning
together.

## Grocery list

**10. Amounts are computed, not stored.**
Recipe and plan changes show up right away, and the per-recipe breakdown can't disagree
with the total. Given up: editing a recipe changes what past lists show.

**11. No grocery_list table in v1.**
Replaces the earlier decision to store the list. That was to hold checkmarks and extra
items, which aren't in v1. With only computed amounts, there is nothing to store. The
table comes back with those features.

**12. One grocery list per meal plan.**
Replaces "one list covers many plans", which was meant for two-week shopping trips.
Flexible plan dates (8) now cover that.

**13. Amounts are added only when units match.**
2 cups + 500 g isn't 502 of anything, and converting cups to grams depends on the
ingredient. For now they show as separate lines.

## Scope

**14. No users in v1.**
The app is for one person for now. Later, each recipe and plan gets an owner.

**15. Saved plans come later, starting with a simple "saved" flag.**
Reusing one would copy it to new dates. Move to separate template tables if saved plans
need to be edited on their own, shared or prebuilt.

**16. Recipes are typed in by hand,** picking an existing ingredient or adding a new one.

## Technology

**17. Spring Boot JSON API with separate clients.**
The web page and a later iOS app use the same API, so the rules exist in one place.

**18. Tables are written in SQL and run by Flyway. JPA handles rows.**
The rules are explicit, changes are recorded in order, and every copy of the project gets
the same tables. Letting JPA create them is quicker, but it handles changes such as
renames badly.

**19. Postgres runs in Docker.**
One command gives anyone the same database version, without installing Postgres.

## Not settled yet

- What a checkmark does when the amount changes after you tick it
- How extra items such as paper towels fit in, since they aren't ingredients
- What makes two ingredients the same ("Flour" and "flour" currently count as different)
