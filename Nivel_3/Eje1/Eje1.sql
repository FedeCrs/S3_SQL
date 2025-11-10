-- Aquí deshabilitamos temporalmente la verificación de las claves foráneas para poder modificar las columnas sin tener problemas.
SET FOREIGN_KEY_CHECKS = 0;

-- Renombrar la tabla de 'user' a 'user_data'.
RENAME TABLE user TO data_user;

-- Aquí se modifica la tabla 'data_user',  primero eliminamos la 'PK', modificamos el tipo de dato en la columna 'id' INT NOT NULL para luego designar la 'PK' con el tipo de dato correctamente modificado a INT.
ALTER TABLE data_user DROP PRIMARY KEY;
ALTER TABLE data_user Modify COLUMN id INT NOT NULL;
ALTER TABLE data_user ADD PRIMARY KEY (id);

-- Aquí se modifica la tabla 'credit_card', primero eliminamos la restricción de 'PK' cambian los tipos de datos y se agrega la columna 'fecha_actual'.
ALTER TABLE credit_card MODIFY COLUMN iban VARCHAR(50), MODIFY COLUMN pin VARCHAR(4), MODIFY COLUMN cvv INT, MODIFY COLUMN expiring_date VARCHAR(100), ADD COLUMN fecha_actual DATE;     

-- Aquí se modifica la tabla 'transaction' para que user_id sea de tipo de dato INT.
ALTER TABLE transaction MODIFY COLUMN user_id INT NOT NULL;

-- Aquí se restaura la 'FK' de la tabla 'transaction' que se eliminó accidentalmente.
ALTER TABLE transaction
ADD CONSTRAINT fk_transaction_company_restored
FOREIGN KEY (company_id) REFERENCES company(id)
ON DELETE CASCADE;

-- Aquí se crea la 'FK' para la nueva tabla 'data_user'.
ALTER TABLE transaction
ADD CONSTRAINT fk_transaction_data_user
FOREIGN KEY (user_id) REFERENCES data_user(id)
ON DELETE CASCADE;

-- Aquí modificamos el tipo de dato en la columna 'credit_card_id' VARCHAR(15) en la tabla 'transaction' para que sea como en la tabla 'credit_card' que 'id' es VARCHAR(20).
ALTER TABLE transaction MODIFY COLUMN credit_card_id VARCHAR(20) DEFAULT NULL;

-- Aquí una vez que los tipos de datos coinciden creamos la restricción de 'FK'.
ALTER TABLE transaction 
ADD CONSTRAINT fk_transaction_credit_card 
FOREIGN KEY (credit_card_id) REFERENCES credit_card(id)
ON DELETE CASCADE;

-- Aquí se habilita la verificación de claves foráneas.
SET FOREIGN_KEY_CHECKS = 1;