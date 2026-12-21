SELECT current_database() AS database_name, current_user AS user_name;

SELECT product_id, product_name, category_id
FROM public.dml_products
ORDER BY product_id ASC;

SELECT category_id, category_name, category_description
FROM public.product_categories
ORDER BY category_id ASC;

CREATE TABLE public.stock_receipts (
    receipt_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES public.dml_products (product_id),
    received_on DATE NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0)
);

INSERT INTO public.stock_receipts (receipt_id, product_id, received_on, quantity)
VALUES
    (101, 1, DATE '2026-01-05', 6),
    (102, 1, DATE '2026-01-08', 4),
    (103, 3, DATE '2026-01-07', 10),
    (104, 4, DATE '2026-01-08', 8),
    (105, 4, DATE '2026-01-09', 2);

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY receipt_id ASC;

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
WHERE receipt_id = 102;

UPDATE public.stock_receipts
SET quantity = 5
WHERE receipt_id = 102;

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
WHERE receipt_id = 102;

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
WHERE receipt_id = 105;

DELETE FROM public.stock_receipts
WHERE receipt_id = 105;

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY receipt_id ASC;

SELECT receipt_id, product_id, received_on, quantity
FROM public.stock_receipts
ORDER BY received_on DESC, receipt_id DESC
LIMIT 2;


SELECT
    r.receipt_id,
    r.received_on,
    p.product_name,
    r.quantity,
    c.category_description
FROM public.stock_receipts AS r
INNER JOIN public.dml_products AS p
    ON r.product_id = p.product_id
INNER JOIN public.product_categories AS c
    ON p.category_id = c.category_id
ORDER BY r.receipt_id ASC;

SELECT
    p.product_id,
    p.product_name,
    r.receipt_id,
    r.received_on
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
ORDER BY p.product_id ASC, r.receipt_id ASC;

SELECT
    p.product_id,
    p.product_name
FROM public.dml_products AS p
LEFT JOIN public.stock_receipts AS r
    ON p.product_id = r.product_id
WHERE r.receipt_id IS NULL
ORDER BY p.product_id ASC;

SELECT
    p.product_id,
    p.product_name,
    r.receipt_id,
    r.received_on
FROM public.stock_receipts AS r
RIGHT JOIN public.dml_products AS p
    ON r.product_id = p.product_id
ORDER BY p.product_id ASC, r.receipt_id ASC;
