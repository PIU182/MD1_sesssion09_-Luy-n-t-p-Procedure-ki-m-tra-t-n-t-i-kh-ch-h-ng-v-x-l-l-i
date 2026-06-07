CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY ,
    name VARCHAR(100),
    email VARCHAR(100)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY ,
    customer_id INT REFERENCES customers(customer_id),
    amount NUMERIC(10, 2),
    order_date DATE
);

CREATE OR REPLACE PROCEDURE add_order (p_customer_id INT, p_amount NUMERIC(10, 2))
LANGUAGE plpgsql
AS $$
    DECLARE
        v_customer_id INT;
BEGIN
        SELECT c.customer_id INTO v_customer_id FROM customers c
        WHERE c.customer_id = p_customer_id;

    IF NOT FOUND THEN
        RAISE EXCEPTION 'customer not found';
    ELSE
        INSERT INTO orders (customer_id, amount, order_date) VALUES
            (p_customer_id, p_amount, '2026-06-06');
    end if;
end;
$$;