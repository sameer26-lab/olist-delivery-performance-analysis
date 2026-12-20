USE [Olist_Ecommerce_Analysis];
GO

CREATE OR ALTER VIEW [staging].[reviews] AS
SELECT
    [review_id],
    [order_id],
    TRY_CONVERT(int, NULLIF(LTRIM(RTRIM([review_score])), N'')) AS [review_score],
    [review_comment_title],
    [review_comment_message],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([review_creation_date])), N''), 120) AS [review_creation_date],
    TRY_CONVERT(datetime2(0), NULLIF(LTRIM(RTRIM([review_answer_timestamp])), N''), 120) AS [review_answer_timestamp]
FROM [raw].[reviews_raw];
GO

SELECT
    COUNT(*) AS staging_review_rows,
    SUM(CASE WHEN [review_score] IS NULL THEN 1 ELSE 0 END) AS missing_review_score,
    SUM(CASE WHEN [review_creation_date] IS NULL THEN 1 ELSE 0 END) AS missing_review_creation_date,
    SUM(CASE WHEN [review_answer_timestamp] IS NULL THEN 1 ELSE 0 END) AS missing_review_answer_timestamp
FROM [staging].[reviews];