
DROP DATABASE IF EXISTS crm_analytics;
CREATE DATABASE crm_analytics;
USE crm_analytics;
SET GLOBAL local_infile = 1;



CREATE TABLE account (
    account_id              VARCHAR(50)   PRIMARY KEY,
    account_name            VARCHAR(255),
    account_number          VARCHAR(100),
    account_rating          VARCHAR(100),
    account_type            VARCHAR(100),
    billing_city            VARCHAR(100),
    billing_country         VARCHAR(150),
    billing_state_province  VARCHAR(100),
    created_date            VARCHAR(50),
    industry                VARCHAR(100),
    owner_id                VARCHAR(50),
    annual_revenue          VARCHAR(50),
    employees               VARCHAR(50),
    ownership               VARCHAR(100),
    region                  VARCHAR(100),
    record_type_id          VARCHAR(50)
);

CREATE TABLE lead_table (
    lead_id                     VARCHAR(50)   PRIMARY KEY,
    city                        VARCHAR(255),
    converted                   VARCHAR(10),
    converted_account_id        VARCHAR(100),
    converted_opportunity_id    VARCHAR(100),
    country                     VARCHAR(100),
    created_date                VARCHAR(50),
    industry                    VARCHAR(255),
    lead_source                 VARCHAR(255),
    lead_record_type            VARCHAR(255),
    state_province              VARCHAR(255),
    status                      VARCHAR(255),
    status_simplified           VARCHAR(255),
    converted_accounts          INT,
    converted_opportunities     INT,
    campaign_membership_count   DECIMAL(10,2),
    conversion_rate             VARCHAR(20),
    total_leads                 INT
);

CREATE TABLE opportunity (
    opportunity_id              VARCHAR(50)   PRIMARY KEY,
    account_id                  VARCHAR(50),
    close_date                  VARCHAR(50),
    closed                      VARCHAR(10),
    closed_lost_reason          VARCHAR(255),
    created_by_id               VARCHAR(50),
    created_by_lead_conversion  VARCHAR(10),
    created_date                VARCHAR(50),
    industry                    VARCHAR(100),
    lead_source                 VARCHAR(100),
    owner_id                    VARCHAR(50),
    record_type_id              VARCHAR(50),
    stage                       VARCHAR(150),
    won                         VARCHAR(10),
    amount                      VARCHAR(50),
    expected_amount             VARCHAR(50),
    probability_percent         DECIMAL(10,2),
    opportunity_type            VARCHAR(100),
    fiscal_year                 VARCHAR(20),
    fiscal_quarter              VARCHAR(20)
);


-- ============================================================
--  STEP 3: LOAD DATA
-- ============================================================

-- ACCOUNT (59 columns)
LOAD DATA LOCAL INFILE 'D:/EXCELR Data Analyst/Proejct 2- CRM analytics/CRM Project/CRM Project/CRM Project/SQL NEW/Accont1_clean.csv'
INTO TABLE account
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    @c01, account_id,    account_name,  @c04,          account_rating,
    @c06, account_type,  @c08,          billing_city,  billing_country,
    @c11, billing_state_province, @c13, @c14,          created_date,
    @c16, @c17,          @c18,          industry,      @c20,
    @c21, @c22,          @c23,          @c24,          @c25,
    @c26, @c27,          @c28,          @c29,          @c30,
    @c31, @c32,          @c33,          @c34,          @c35,
    owner_id,            ownership,     @c38,          record_type_id, @c40,
    region,              @c42,          @c43,          @c44,          @c45,
    @c46, @c47,          @c48,          @c49,          @c50,
    @c51, @c52,          @c53,          annual_revenue, @c55,
    @c56, employees,     @c58,          @c59
);
SELECT COUNT(*) AS accounts_loaded FROM account;

-- LEAD (93 columns)
LOAD DATA LOCAL INFILE 'D:/EXCELR Data Analyst/Proejct 2- CRM analytics/CRM Project/CRM Project/CRM Project/SQL NEW/Lead1_clean.csv'
INTO TABLE lead_table
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    @c01, @c02, @c03, @c04, @c05,
    city, @c07, converted, converted_account_id, converted_opportunity_id,
    country, @c12, @c13, created_date, @c15,
    @c16, @c17, @c18, @c19, @c20,
    @c21, @c22, industry, @c24, @c25,
    @c26, @c27, @c28, @c29, lead_id,
    lead_source, @c32, @c33, @c34, @c35,
    lead_record_type, @c37, @c38, @c39, @c40,
    @c41, @c42, @c43, @c44, @c45,
    @c46, @c47, @c48, @c49, @c50,
    @c51, @c52, @c53, @c54, @c55,
    @c56, @c57, @c58, @c59, @c60,
    @c61, @c62, @c63, @c64, @c65,
    @c66, @c67, @c68, @c69, @c70,
    @c71, @c72, state_province, status, status_simplified,
    @c76, @c77, @c78, @c79, @c80,
    @c81, converted_accounts, converted_opportunities, campaign_membership_count,
    conversion_rate, @c86, @c87, @c88, @c89,
    @c90, @c91, @c92, total_leads
);
SELECT COUNT(*) AS leads_loaded FROM lead_table;

-- OPPORTUNITY (88 columns)
LOAD DATA LOCAL INFILE 'D:/EXCELR Data Analyst/Proejct 2- CRM analytics/CRM Project/CRM Project/CRM Project/SQL NEW/OppTable1_clean.csv'
INTO TABLE opportunity
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    account_id,  @c02, @c03, @c04, @c05,
    @c06, @c07,  close_date, closed, closed_lost_reason,
    @c11, @c12,  @c13, @c14, created_by_id,
    created_by_lead_conversion, created_date, @c18, @c19, @c20,
    @c21, @c22,  @c23, fiscal_quarter, fiscal_year,
    @c26, @c27,  @c28, @c29, @c30,
    @c31, @c32,  @c33, industry, @c35,
    @c36, @c37,  @c38, @c39, @c40,
    @c41, @c42,  @c43, @c44, @c45,
    @c46, @c47,  lead_source, @c49, @c50,
    @c51, @c52,  @c53, opportunity_id, opportunity_type,
    @c56, @c57,  @c58, @c59, owner_id,
    @c61, @c62,  @c63, @c64, @c65,
    @c66, @c67,  @c68, record_type_id, @c70,
    @c71, @c72,  @c73, @c74, stage,
    @c76, @c77,  @c78, @c79, @c80,
    won,  @c82,  @c83, amount, @c85,
    expected_amount, probability_percent, @c88
);
SELECT COUNT(*) AS opps_loaded FROM opportunity;


-- ============================================================
--  STEP 4: VERIFY — should be 3052 / 10000 / 4646
-- ============================================================
SELECT 'account'     AS tbl, COUNT(*) AS `rows` FROM account
UNION ALL
SELECT 'lead_table'  AS tbl, COUNT(*) AS `rows` FROM lead_table
UNION ALL
SELECT 'opportunity' AS tbl, COUNT(*) AS `rows` FROM opportunity;


-- ============================================================
--  LEAD DASHBOARD KPIs
-- ============================================================

-- KPI 1: Total Leads
SELECT COUNT(lead_id) AS total_leads FROM lead_table;

-- KPI 2: Expected Amount from Converted Leads
SELECT
    COUNT(o.opportunity_id) AS matched_opportunities,
    ROUND(SUM(CAST(REPLACE(REPLACE(o.amount,'$',''),',','') AS DECIMAL(15,2))),2)
        AS expected_amount_from_converted_leads
FROM lead_table l
JOIN opportunity o ON l.converted_opportunity_id = o.opportunity_id
WHERE l.converted = 'True'
  AND o.amount IS NOT NULL AND TRIM(o.amount) != '';

-- KPI 3: Conversion Rate
SELECT
    COUNT(lead_id)                                                  AS total_leads,
    SUM(CASE WHEN converted='True' THEN 1 ELSE 0 END)              AS converted_leads,
    ROUND(SUM(CASE WHEN converted='True' THEN 1 ELSE 0 END)*100.0
          / COUNT(lead_id), 2)                                      AS conversion_rate_pct
FROM lead_table;

-- KPI 4: Converted Accounts
SELECT COUNT(DISTINCT converted_account_id) AS converted_accounts
FROM lead_table
WHERE converted='True' AND converted_account_id IS NOT NULL AND TRIM(converted_account_id)!='';

-- KPI 5: Converted Opportunities
SELECT COUNT(DISTINCT converted_opportunity_id) AS converted_opportunities
FROM lead_table
WHERE converted='True' AND converted_opportunity_id IS NOT NULL AND TRIM(converted_opportunity_id)!='';

-- KPI 6: Leads by Source
SELECT
    CASE WHEN TRIM(lead_source)='' OR lead_source IS NULL THEN 'Unknown' ELSE lead_source END AS lead_source,
    COUNT(lead_id) AS total_leads,
    SUM(CASE WHEN converted='True' THEN 1 ELSE 0 END) AS converted_leads,
    ROUND(SUM(CASE WHEN converted='True' THEN 1 ELSE 0 END)*100.0/COUNT(lead_id),2) AS conversion_rate_pct
FROM lead_table
GROUP BY lead_source ORDER BY total_leads DESC;

-- KPI 7: Leads by Industry
SELECT
    CASE WHEN TRIM(industry)='' OR industry IS NULL THEN 'Unknown' ELSE industry END AS industry,
    COUNT(lead_id) AS total_leads,
    SUM(CASE WHEN converted='True' THEN 1 ELSE 0 END) AS converted_leads,
    ROUND(SUM(CASE WHEN converted='True' THEN 1 ELSE 0 END)*100.0/COUNT(lead_id),2) AS conversion_rate_pct
FROM lead_table
GROUP BY industry ORDER BY total_leads DESC;

-- KPI 8: Leads by Status
SELECT
    CASE WHEN TRIM(status)='' OR status IS NULL THEN 'Unknown' ELSE status END AS lead_status,
    COUNT(lead_id) AS total_leads,
    ROUND(COUNT(lead_id)*100.0/SUM(COUNT(lead_id)) OVER (),2) AS pct_of_total
FROM lead_table
GROUP BY status ORDER BY total_leads DESC;


-- ============================================================
--  OPPORTUNITY DASHBOARD KPIs
-- ============================================================

-- KPI 1a: Total Pipeline
SELECT ROUND(SUM(CAST(REPLACE(REPLACE(amount,'$',''),',','') AS DECIMAL(15,2))),2) AS total_pipeline_amount
FROM opportunity WHERE amount IS NOT NULL AND TRIM(amount)!='';

-- KPI 1b: Open Pipeline
SELECT ROUND(SUM(CAST(REPLACE(REPLACE(amount,'$',''),',','') AS DECIMAL(15,2))),2) AS open_pipeline_amount
FROM opportunity WHERE closed='False' AND amount IS NOT NULL AND TRIM(amount)!='';

-- KPI 2: Active Opportunities
SELECT COUNT(opportunity_id) AS active_opportunities FROM opportunity WHERE closed='False';

-- KPI 3: Conversion Rate
SELECT
    COUNT(opportunity_id) AS total_opportunities,
    SUM(CASE WHEN won='True' THEN 1 ELSE 0 END) AS won_opportunities,
    ROUND(SUM(CASE WHEN won='True' THEN 1 ELSE 0 END)*100.0/COUNT(opportunity_id),2) AS conversion_rate_pct
FROM opportunity;

-- KPI 4: Win Rate
SELECT
    SUM(CASE WHEN won='True'                     THEN 1 ELSE 0 END) AS won_opportunities,
    SUM(CASE WHEN closed='True' AND won='False'  THEN 1 ELSE 0 END) AS lost_opportunities,
    COUNT(CASE WHEN closed='True' THEN 1 END)                       AS total_closed,
    ROUND(SUM(CASE WHEN won='True' THEN 1 ELSE 0 END)*100.0
          / NULLIF(COUNT(CASE WHEN closed='True' THEN 1 END),0),2)  AS win_rate_pct
FROM opportunity;

-- KPI 5: Loss Rate
SELECT
    COUNT(opportunity_id) AS total_opportunities,
    SUM(CASE WHEN closed='True' AND won='False' THEN 1 ELSE 0 END) AS closed_lost,
    ROUND(SUM(CASE WHEN closed='True' AND won='False' THEN 1 ELSE 0 END)*100.0
          / COUNT(opportunity_id),2) AS loss_rate_pct
FROM opportunity;

-- KPI 6: Trend — Expected vs Forecast by Month
SELECT
    DATE_FORMAT(STR_TO_DATE(created_date,'%m/%d/%Y %H:%i'),'%Y-%m') AS month_year,
    ROUND(SUM(CAST(REPLACE(REPLACE(amount,'$',''),',','') AS DECIMAL(15,2))),2) AS expected_amount,
    ROUND(SUM(CAST(REPLACE(REPLACE(amount,'$',''),',','') AS DECIMAL(15,2))*probability_percent/100),2) AS forecasted_amount
FROM opportunity
WHERE amount IS NOT NULL AND TRIM(amount)!='' AND created_date IS NOT NULL
GROUP BY month_year ORDER BY month_year;

-- KPI 7: Trend — Active vs Total by Month
SELECT
    DATE_FORMAT(STR_TO_DATE(created_date,'%m/%d/%Y %H:%i'),'%Y-%m') AS month_year,
    COUNT(opportunity_id) AS total_opportunities,
    SUM(CASE WHEN closed='False' THEN 1 ELSE 0 END) AS active_opportunities
FROM opportunity WHERE created_date IS NOT NULL
GROUP BY month_year ORDER BY month_year;

-- KPI 8: Trend — Closed Won vs Total by Month
SELECT
    DATE_FORMAT(STR_TO_DATE(created_date,'%m/%d/%Y %H:%i'),'%Y-%m') AS month_year,
    COUNT(opportunity_id) AS total_opportunities,
    SUM(CASE WHEN won='True' THEN 1 ELSE 0 END) AS closed_won
FROM opportunity WHERE created_date IS NOT NULL
GROUP BY month_year ORDER BY month_year;


-- KPI 9: Trend — Closed Won vs Total Closed by Month
SELECT
    DATE_FORMAT(STR_TO_DATE(created_date,'%m/%d/%Y %H:%i'),'%Y-%m') AS month_year,
    SUM(CASE WHEN closed='True' THEN 1 ELSE 0 END) AS total_closed,
    SUM(CASE WHEN won='True'    THEN 1 ELSE 0 END) AS closed_won,
    ROUND(SUM(CASE WHEN won='True' THEN 1 ELSE 0 END)*100.0
          / NULLIF(SUM(CASE WHEN closed='True' THEN 1 ELSE 0 END),0),2) AS win_rate_of_closed_pct
FROM opportunity WHERE created_date IS NOT NULL
GROUP BY month_year ORDER BY month_year;

-- KPI 10: Expected Amount by Stage
SELECT
    stage AS opportunity_stage,
    COUNT(opportunity_id) AS total_opportunities,
    ROUND(SUM(CAST(REPLACE(REPLACE(amount,'$',''),',','') AS DECIMAL(15,2))),2) AS expected_amount
FROM opportunity
WHERE amount IS NOT NULL AND TRIM(amount)!=''
GROUP BY stage ORDER BY expected_amount DESC;

-- KPI 11: Opportunities by Industry
SELECT
    CASE WHEN TRIM(industry)='' OR industry IS NULL THEN 'Unknown' ELSE industry END AS industry,
    COUNT(opportunity_id) AS total_opportunities,
    SUM(CASE WHEN won='True' THEN 1 ELSE 0 END) AS won_opportunities,
    ROUND(SUM(CASE WHEN won='True' THEN 1 ELSE 0 END)*100.0/COUNT(opportunity_id),2) AS win_rate_pct,
    ROUND(SUM(CAST(REPLACE(REPLACE(amount,'$',''),',','') AS DECIMAL(15,2))),2) AS total_amount
FROM opportunity
WHERE amount IS NOT NULL AND TRIM(amount)!=''
GROUP BY industry ORDER BY total_opportunities DESC;


-- ============================================================
--  BONUS: FULL FUNNEL SUMMARY
-- ============================================================
SELECT
    (SELECT COUNT(*) FROM lead_table)                          AS total_leads,
    (SELECT COUNT(*) FROM lead_table WHERE converted='True')   AS converted_leads,
    (SELECT COUNT(*) FROM opportunity)                         AS total_opportunities,
    (SELECT COUNT(*) FROM opportunity WHERE won='True')        AS won_opportunities,
    ROUND((SELECT COUNT(*) FROM lead_table WHERE converted='True')*100.0
          /(SELECT COUNT(*) FROM lead_table),2)                AS lead_conversion_rate_pct,
    ROUND((SELECT COUNT(*) FROM opportunity WHERE won='True')*100.0
          /(SELECT COUNT(*) FROM opportunity),2)               AS opportunity_win_rate_pct;
