-- Aquí seleccionamos el 'id' de la tarjeta de crédito que nos pasa RRHH para corroborar su número de 'iban' erroneo.
SELECT id, iban, pan, expiring_date
FROM credit_card
WHERE id = 'CcU-2938';

-- Aquí hacemos un 'UPDATE' del 'iban' de la cuenta de tarjeta que corroboramos colocando el número de 'iban correcto'.
UPDATE credit_card
SET iban = 'TR323456312213576817699999'
WHERE id = 'CcU-2938';

-- Luego del cambio volvemos a verificar si el registro nuevo de 'iban' es el mismo script en el 'id' CcU-2938.
SELECT id, iban, pan, expiring_date
FROM credit_card
WHERE id = 'CcU-2938';