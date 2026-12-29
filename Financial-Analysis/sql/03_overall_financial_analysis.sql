
USE gdb041;

SELECT
    ROUND(SUM(gross_sales), 2) AS gross_sales,
    ROUND(SUM(pre_invoice_discount), 2)
        AS pre_invoice_discount,
    ROUND(SUM(post_invoice_discount), 2)
        AS post_invoice_discount,
    ROUND(SUM(post_invoice_other_deductions), 2)
        AS other_deductions,
    ROUND(SUM(net_sales), 2) AS net_sales,
    ROUND(SUM(manufacturing_cost_total), 2)
        AS manufacturing_cost,
    ROUND(SUM(freight_cost_total), 2)
        AS freight_cost,
    ROUND(SUM(other_cost_total), 2)
        AS other_cost,
    ROUND(SUM(estimated_net_profit), 2)
        AS estimated_profit
FROM vw_financial_analysis;
