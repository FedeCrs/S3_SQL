-- Aquí verificamos que exista el registro: '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD' en la tabla 'transaction'.
SELECT * FROM transaction
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';
-- Aquí una vez verificada la existencia de esta transacción pasamos a eliminarla.
DELETE FROM transaction
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';
-- Aquí verificamos que el registro se haya eliminado correctamente y no exista más.
SELECT * FROM transaction
WHERE id = '000447FE-B650-4DCF-85DE-C7ED0EE1CAAD';