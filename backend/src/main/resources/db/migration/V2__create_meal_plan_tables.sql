-- recipe_ingredient
CREATE TABLE recipe_ingredient (
    id BIGSERIAL PRIMARY KEY,
    recipe_id BIGINT NOT NULL REFERENCES recipe(id) ON DELETE CASCADE,
    ingredient_id BIGINT NOT NULL REFERENCES ingredient(id) ON DELETE RESTRICT,
    amount NUMERIC CHECK (amount > 0),
    unit TEXT CHECK (unit IN ('G', 'ML', 'TSP', 'TBSP', 'CUP', 'OZ', 'LB', 'COUNT')),
    UNIQUE(recipe_id, ingredient_id),
    CHECK ((amount IS NULL) = (unit IS NULL))
);

-- meal_plan
CREATE TABLE meal_plan (
    id BIGSERIAL PRIMARY KEY,
    label TEXT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    CHECK (end_date >= start_date)
);

-- meal_plan_entry
CREATE TABLE meal_plan_entry(
    id BIGSERIAL PRIMARY KEY,
    recipe_id BIGINT NOT NULL REFERENCES recipe(id) ON DELETE RESTRICT,
    meal_plan_id BIGINT NOT NULL REFERENCES meal_plan(id) ON DELETE CASCADE,
    desired_servings INT NOT NULL CHECK (desired_servings > 0),
    number_of_times INT NOT NULL CHECK (number_of_times > 0)
);
