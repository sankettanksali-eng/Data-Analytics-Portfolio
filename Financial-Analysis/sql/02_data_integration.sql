
USE gdb041;

CREATE OR REPLACE VIEW vw_financial_analysis AS

SELECT
    f.*,

    f.net_sales * f.freight_pct
        AS freight_cost_total,

    f.net_sales * f.other_cost_pct
        AS other_cost_total,

    f.sold_quantity * f.manufacturing_cost
        AS manufacturing_cost_total,

    (
        f.net_sales * f.freight_pct
        + f.net_sales * f.other_cost_pct
        + f.sold_quantity * f.manufacturing_cost
    ) AS total_cost,

    (
        f.net_sales
        - f.net_sales * f.freight_pct
        - f.net_sales * f.other_cost_pct
        - f.sold_quantity * f.manufacturing_cost
    ) AS estimated_net_profit

FROM
(
    SELECT
        p.*,

        p.net_invoice_sales
            * COALESCE(p.discounts_pct, 0)
            AS post_invoice_discount,

        p.net_invoice_sales
            * COALESCE(p.other_deductions_pct, 0)
            AS post_invoice_other_deductions,

        p.net_invoice_sales
            * (
                1
                - COALESCE(p.discounts_pct, 0)
                - COALESCE(p.other_deductions_pct, 0)
              )
            AS net_sales

    FROM
    (
        SELECT
            b.*,

            b.gross_sales
                * COALESCE(b.pre_invoice_discount_pct, 0)
                AS pre_invoice_discount,

            b.gross_sales
                * (1 - COALESCE(b.pre_invoice_discount_pct, 0))
                AS net_invoice_sales

        FROM
        (
            SELECT
                s.date,
                s.product_code,
                s.product,
                s.customer_code,
                s.customer_name,
                s.market,
                s.platform,
                s.channel,
                s.sold_quantity,

                YEAR(s.date)
                  + CASE
                      WHEN MONTH(s.date) >= 9 THEN 1
                      ELSE 0
                    END AS fiscal_year,

                gp.gross_price,
                mc.manufacturing_cost,
                fc.freight_pct,
                fc.other_cost_pct,
                pre.pre_invoice_discount_pct,
                post.discounts_pct,
                post.other_deductions_pct,

                s.sold_quantity * gp.gross_price
                    AS gross_sales

            FROM gdb041.fact_sales_monthly s

            LEFT JOIN gdb056.gross_price gp
                ON gp.product_code = s.product_code
                AND CAST(gp.fiscal_year AS UNSIGNED) =
                    YEAR(s.date) +
                    CASE WHEN MONTH(s.date) >= 9
                         THEN 1 ELSE 0 END

            LEFT JOIN gdb056.manufacturing_cost mc
                ON mc.product_code = s.product_code
                AND CAST(mc.cost_year AS UNSIGNED) =
                    YEAR(s.date) +
                    CASE WHEN MONTH(s.date) >= 9
                         THEN 1 ELSE 0 END

            LEFT JOIN gdb056.freight_cost fc
                ON fc.market = s.market
                AND CAST(fc.fiscal_year AS UNSIGNED) =
                    YEAR(s.date) +
                    CASE WHEN MONTH(s.date) >= 9
                         THEN 1 ELSE 0 END

            LEFT JOIN gdb056.pre_invoice_deductions pre
                ON pre.customer_code = s.customer_code
                AND CAST(pre.fiscal_year AS UNSIGNED) =
                    YEAR(s.date) +
                    CASE WHEN MONTH(s.date) >= 9
                         THEN 1 ELSE 0 END

            LEFT JOIN gdb056.post_invoice_deductions post
                ON post.customer_code = s.customer_code
                AND post.product_code = s.product_code
                AND post.date = DATE(s.date)

        ) b
    ) p
) f;
