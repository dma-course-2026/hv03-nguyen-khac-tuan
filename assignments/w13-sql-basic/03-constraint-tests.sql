INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (1, 'P099', 'Áo khoác', 'Thời trang', 200000);

INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (99, 'P001', 'Áo khoác', 'Thời trang', 200000);

INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (99, 'P099', NULL, 'Thời trang', 200000);

INSERT INTO public.hw13_products (product_id, product_code, product_name, category, unit_price)
VALUES (99, 'P099', 'Áo khoác', 'Thời trang', -5000);

SELECT COUNT(*) AS total_rows
FROM public.hw13_products;
