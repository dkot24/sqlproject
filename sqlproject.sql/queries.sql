select count(order_id) as total_orders 
from orders;
-- sprawdza łączną liczbę zamówień w systemie


select order_id, status 
from orders 
where status='Cancelled';
-- wyświetla wszystkie anulowane zamówienia


select name, count(order_id) 
from orders 
join customers on customers.customer_id = orders.customer_id 
group by customers.customer_id, name;
-- pokazuje, ile zamówień złożył każdy klient


select orders.order_id, products.name, ordered_items.quantity
from orders
join ordered_items on orders.order_id = ordered_items.order_id
join products on ordered_items.product_id = products.product_id;
-- wyświetla produkty i ich ilości w każdym zamówieniu


select sum(products.price * ordered_items.quantity) 
from ordered_items 
join products on ordered_items.product_id = products.product_id;
-- oblicza całkowitą wartość sprzedaży w sklepie


select products.name, ordered_items.product_id, sum(ordered_items.quantity) as total_sold 
from products 
join ordered_items on products.product_id = ordered_items.product_id 
group by ordered_items.product_id, products.name 
order by total_sold desc;
-- pokazuje, które produkty sprzedały się najlepiej


select size, sum(ordered_items.quantity) as total_sold 
from products 
join ordered_items on products.product_id = ordered_items.product_id 
group by size 
order by total_sold desc;
-- pokazuje, które rozmiary ubrań sprzedają się najlepiej


select products.category, sum(ordered_items.quantity) as sold 
from products 
join ordered_items on products.product_id = ordered_items.product_id 
group by products.category 
order by sold desc;
-- pokazuje sprzedaż według kategorii produktów


select sum(quantity * price), ordered_items.order_id 
from products 
join ordered_items on products.product_id = ordered_items.product_id 
group by ordered_items.order_id;
-- oblicza wartość każdego zamówienia


select max(quantity * price) as max_item_value, ordered_items.order_id 
from products 
join ordered_items on products.product_id = ordered_items.product_id 
group by ordered_items.order_id 
order by max_item_value desc;
-- pokazuje zamówienia z najwyższą pojedynczą wartością produktu


select orders.order_id, sum(products.price * ordered_items.quantity) as order_value
from orders
join ordered_items on orders.order_id = ordered_items.order_id
join products on ordered_items.product_id = products.product_id
group by orders.order_id
order by order_value desc
limit 1;
-- wyświetla najdroższe zamówienie w systemie


select avg(order_value) as average_order_value
from (
    select orders.order_id, sum(products.price * ordered_items.quantity) as order_value
    from orders
    join ordered_items on orders.order_id = ordered_items.order_id
    join products on ordered_items.product_id = products.product_id
    group by orders.order_id
) as order_totals;
-- oblicza średnią wartość zamówienia


select orders.customer_id, count(*) as orders_count
from orders
group by orders.customer_id
having count(*) > 1;
-- pokazuje klientów, którzy złożyli więcej niż jedno zamówienie


select customers.country, count(*) as customers_count
from customers
group by customers.country
order by customers_count desc;
-- pokazuje, z jakich krajów pochodzi najwięcej klientów


select products.*
from products
left join ordered_items on products.product_id = ordered_items.product_id
where ordered_items.product_id is null;
-- pokazuje produkty, które nigdy nie zostały sprzedane