-- 1. Crear una nueva columna temporal de tipo DATE
ALTER TABLE credit_card ADD COLUMN new_expiring_date DATE;

-- 2. Convertir los datos de la columna VARCHAR y copiarlos a la nueva columna DATE
-- Utilizamos STR_TO_DATE para interpretar el formato MM/DD/YY
UPDATE credit_card 
SET new_expiring_date = STR_TO_DATE(expiring_date, '%m/%d/%y');

-- 3. Eliminar la columna VARCHAR antigua
ALTER TABLE credit_card DROP COLUMN expiring_date;

-- 4. Renombrar la nueva columna a su nombre original
ALTER TABLE credit_card CHANGE COLUMN new_expiring_date expiring_date DATE NOT NULL;