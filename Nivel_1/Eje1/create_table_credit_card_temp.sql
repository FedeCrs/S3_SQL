USE transactions;

CREATE TABLE credit_card_temp (
    id INT AUTO_INCREMENT PRIMARY KEY,
    iban VARCHAR(45),
    pan VARCHAR(45),
    pin VARCHAR(20),
    cvv VARCHAR(45),
    expiring_date VARCHAR(20),
    company_id VARCHAR(15)
);
