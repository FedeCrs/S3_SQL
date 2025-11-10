-- Aquí ingresamos nuevo 'id' (b-9999) de nueva compañia.alter
INSERT INTO company (id)
VALUES ('b-9999');
-- Aquí corroboramos que se haya ingresado el dato correctamente a nuestra tabla 'company'.
SELECT 8 FROM company
WHERE id = 'b-9999';
-- Aquí ingresamos todos los datos de la transacción que nos han facilitado a la tabla 'transaction'.
INSERT INTO transaction (id, credit_card_id, company_id, user_id, lat, longitude, timestamp, amount, declined)
VALUES ('108B1D1D-5B23-A76C-55EF-C568E49A99DD', 'CcU-9999', 'b-9999', '9999', 829.999, -117.999, NOW(), 111.11, o);
-- Aquí corroboramos que todos los datos ingresados a la tabla 'company' aparezcan correctamente.alter
SELECT * FROM transaction
WHERE id = '108B1D1D-5B23-A76C-55EF-C568E49A99DD';