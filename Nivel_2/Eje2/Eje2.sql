-- Aquí se crea la vista 'VistaMarketing' solicitada obteniendo los 3 datos solicitados de la tabla 'company' (company_name, phone y country) y haciendo un INNER JOIN con la media de las compras (amount) de la tabla transaction para obtener el cuarto dato solicitado por marketing.
CREATE VIEW VistaMarketing AS
SELECT c.company_name, c.phone, c.country, AVG(t.amount) AS avg_purchase_amount
FROM company c INNER JOIN transaction t ON c.id = t.company_id
GROUP BY c.id, c.company_name, c.phone, c.country;
    
 -- Aquí se muestran los cuatro datos solicitados por marketing (nombre, teléfono, país y media) de todas las compañías ordenadas según la media de compras desde la mayor a la menor media.
SELECT company_name, phone, country, avg_purchase_amount FROM VistaMarketing
ORDER BY avg_purchase_amount DESC;