
SELECT *
FROM public.hw13_products
ORDER BY product_id ASC;

SELECT
    product_id,
    product_name,
    unit_price,
    stock_quantity
FROM public.hw13_products
WHERE unit_price >= 80000
  AND stock_quantity > 0
ORDER BY product_id ASC;

SELECT
    product_id,
    product_name,
    unit_price
FROM public.hw13_products
WHERE unit_price BETWEEN 10000 AND 100000
ORDER BY unit_price DESC, product_id ASC
LIMIT 3;

SELECT
    product_id,
    product_name,
    note
FROM public.hw13_products
WHERE note IS NULL
ORDER BY product_id ASC;

SELECT
    product_id,
    product_name,
    unit_price,
    stock_quantity,
    unit_price * stock_quantity AS inventory_value
FROM public.hw13_products
ORDER BY product_id ASC;

SELECT
    product_id,
    product_name,
    category,
    stock_quantity
FROM public.hw13_products
WHERE (category = 'Văn phòng phẩm' OR category = 'Gia dụng')
  AND stock_quantity > 0
ORDER BY product_id ASC;


SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE product_id = 1;

UPDATE public.hw13_products
SET unit_price = 120000,
    stock_quantity = 7
WHERE product_id = 1;

SELECT product_id, product_name, unit_price, stock_quantity
FROM public.hw13_products
WHERE product_id = 1;

SELECT product_id, product_name, stock_quantity, is_active
FROM public.hw13_products
WHERE product_id = 2;

UPDATE public.hw13_products
SET is_active = FALSE
WHERE product_id = 2;

SELECT product_id, product_name, stock_quantity, is_active
FROM public.hw13_products
WHERE product_id = 2;

SELECT product_id, product_name, stock_quantity
FROM public.hw13_products
WHERE product_id = 8
  AND stock_quantity = 0;

DELETE FROM public.hw13_products
WHERE product_id = 8
  AND stock_quantity = 0;

SELECT product_id, product_name, stock_quantity
FROM public.hw13_products
WHERE product_id = 8;


ALTER TABLE public.hw13_products
ADD COLUMN description VARCHAR(200);

SELECT product_id, description
FROM public.hw13_products
ORDER BY product_id ASC;

ALTER TABLE public.hw13_products
RENAME COLUMN description TO internal_note;

SELECT product_id, internal_note
FROM public.hw13_products
ORDER BY product_id ASC;

ALTER TABLE public.hw13_products
DROP COLUMN internal_note;

SELECT *
FROM public.hw13_products
ORDER BY product_id ASC;


SELECT product_id, product_code, product_name, unit_price
FROM public.hw13_products
WHERE product_code IN ('P001', 'P004', 'P007')
ORDER BY product_id ASC;

SELECT DISTINCT category
FROM public.hw13_products
ORDER BY category ASC;

SELECT
    category,
    COUNT(*) AS active_product_count,
    SUM(stock_quantity) AS total_stock
FROM public.hw13_products
WHERE is_active = TRUE
GROUP BY category
ORDER BY category ASC;
