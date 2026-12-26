CREATE TABLE ingredient (
    id    BIGSERIAL PRIMARY KEY,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE recipe (
    id        BIGSERIAL PRIMARY KEY,
    title     TEXT NOT NULL,
    servings  INT  NOT NULL CHECK (servings > 0)
);

-- A recipe owns its steps, so deleting the recipe deletes them.
CREATE TABLE step (
    id         BIGSERIAL PRIMARY KEY,
    recipe_id  BIGINT NOT NULL REFERENCES recipe(id) ON DELETE CASCADE,
    position   INT    NOT NULL CHECK (position > 0),
    body       TEXT   NOT NULL,
    UNIQUE (recipe_id, position)
);
