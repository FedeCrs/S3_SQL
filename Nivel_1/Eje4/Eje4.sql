-- Aquí mostramos la estructura de la tabla 'credit_card' y podemos observar que la columna 'pan' existe.
DESCRIBE credit_card;
-- Aquí eliminamos definitivamente la columna 'pan' de la tabla 'credit_card'.
ALTER TABLE credit_card
DROP COLUMN pan;
-- Aquí verificamos que la tabla 'credit_card' no tenga más la columna 'pan'.alter
DESCRIBE credit_card;