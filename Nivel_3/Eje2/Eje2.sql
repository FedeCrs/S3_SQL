-- Aquí se crea la vista 'InformeTecnico' obteniendo los 5 datos solicitados por la empresa (transaction_id, data_user_name, data_user_surname, credit_card_iban, company_company_name).
CREATE VIEW InformeTecnico AS
SELECT t.id AS id_transaction, du.name AS Nombre_Usuario, du.surname AS Apellido_Usuario, cc.iban AS Iban_Tarjeta, c.company_name AS Nombre_Compañía
FROM transaction t 
INNER JOIN data_user du ON t.user_id = du.id
INNER JOIN credit_card cc ON t.credit_card_id = cc.id
INNER JOIN company c ON t.company_id = c.id;
    
 -- Aquí se muestran los cinco datos solicitados por la empresa (ID de la transacción, nombre del usuario, apellido del usuario, iban de la tarjeta de crédito utilizada, nombre de la compañía que realizó la transacción).
SELECT * FROM InformeTecnico ORDER BY id_transaction DESC;