# 📊 E-Commerce SQL Project (Olist Dataset)

## 📌 Visão geral
Projeto simples de análise de dados usando SQL com o dataset Olist (e-commerce brasileiro).

O objetivo é praticar:
- Modelagem simples de banco de dados
- Importação de dados CSV
- JOINs em SQL
- KPIs básicos de negócio

---

## 🧱 Estrutura do banco

Tabelas utilizadas:
- customers
- orders
- products
- order_items

---

## 🔗 Relacionamentos

- customers.customer_id → orders.customer_id  
- orders.order_id → order_items.order_id  
- products.product_id → order_items.product_id  

---

## 📊 Análises (SQL)

### Receita total
SELECT SUM(price) FROM order_items;

---

### Top clientes
SELECT 
    c.customer_id,
    SUM(oi.price) AS total_gasto
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY total_gasto DESC
LIMIT 10;

---

### Produtos mais vendidos
SELECT 
    product_id,
    SUM(price) AS receita
FROM order_items
GROUP BY product_id
ORDER BY receita DESC
LIMIT 10;

---

### Vendas por mês
SELECT 
    substr(o.order_purchase_timestamp, 1, 7) AS mes,
    SUM(oi.price) AS receita
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY mes
ORDER BY mes;

---

## 📌 Insights
- Maior parte da receita vem de poucos clientes
- Alguns produtos concentram faturamento
- Clientes geralmente compram poucas vezes

---

## 👨‍💻 Autor
Projeto de estudo em SQL e análise de dados
