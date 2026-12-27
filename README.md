# CookIt

CookIt turns the recipes you plan to cook into one grocery list. You add recipes, put them in a meal plan with the number of servings you want, and get a combined list showing what to buy, how much, and which recipe each amount is for. The backend is a JSON API built with Java 21, Spring Boot and Postgres, and a React web page will use it. The project is in progress: the database setup is running, and the recipe and meal plan features are being built next. To run the backend, see [backend/README.md](backend/README.md).

## Data model

```mermaid
erDiagram
    recipe ||--o{ step : "has"
    recipe ||--o{ recipe_ingredient : "lists"
    ingredient ||--o{ recipe_ingredient : "used in"
    meal_plan ||--o{ meal_plan_entry : "contains"
    recipe ||--o{ meal_plan_entry : "planned in"

    ingredient {
        bigint id PK
        text name UK
    }
    recipe {
        bigint id PK
        text title
        int servings
    }
    step {
        bigint id PK
        bigint recipe_id FK "unique with position"
        int position
        text body
    }
    recipe_ingredient {
        bigint id PK
        bigint recipe_id FK "unique with ingredient_id"
        bigint ingredient_id FK
        numeric amount "optional"
        text unit "optional"
    }
    meal_plan {
        bigint id PK
        text label "optional"
        date start_date
        date end_date
    }
    meal_plan_entry {
        bigint id PK
        bigint meal_plan_id FK
        bigint recipe_id FK
        int desired_servings
        int number_of_times
    }
```

The grocery list has no table. It's computed from the meal plan, so it always matches the current recipes.
