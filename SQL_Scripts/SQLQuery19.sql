USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[payments] AS
SELECT
    [order_id],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([payment_sequential])), N'')) AS [payment_sequential],
    [payment_type],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([payment_installments])), N'')) AS [payment_installments],
    TRY_CONVERT(decimal(18,2), NULLIF(LTRIM(RTRIM([payment_value])), N'')) AS [payment_value]
FROM [raw].[payments_raw];
GO

SELECT
    COUNT(*) AS staging_payment_rows,
    SUM(CASE WHEN [payment_sequential] IS NULL THEN 1 ELSE 0 END) AS missing_payment_sequential,
    SUM(CASE WHEN [payment_installments] IS NULL THEN 1 ELSE 0 END) AS missing_payment_installments,
    SUM(CASE WHEN [payment_value] IS NULL THEN 1 ELSE 0 END) AS missing_payment_value
FROM [staging].[payments];