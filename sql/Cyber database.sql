-- ============================================
-- INDIA CYBER FRAUD PROJECT
-- Database Setup
-- ============================================

CREATE DATABASE india_cyber_fraud_db;

USE india_cyber_fraud_db;

-- ============================================
-- TABLE 1: FINANCIAL FRAUD 2023
-- ============================================

CREATE TABLE financial_fraud_2023 (
    State VARCHAR(100),
    Reported_Cases INT,
    Reported_Amount_Lakh DECIMAL(15,2),
    Complaints_Put_On_Hold INT,
    Lien_Amount_Lakh DECIMAL(15,2),
    Year INT
);
-- ============================================
-- TABLE STRUCTURE CHECK
-- ============================================
DESCRIBE financial_fraud_2023;


-- =====================================================
-- Insert Data
-- =====================================================

INSERT INTO financial_fraud_2023
(state_ut, reported_cases, reported_amount_lakh, complaints_put_on_hold, lien_amount_lakh, year)
VALUES
('Andaman & Nicobar', 526, 311.97, 161, 26.46, 2023),
('Andhra Pradesh', 33507, 37419.77, 9580, 4664.14, 2023),
('Arunachal Pradesh', 470, 765.79, 127, 34.39, 2023),
('Assam', 7621, 3441.80, 2163, 451.61, 2023),
('Bihar', 42029, 24327.79, 11533, 2779.41, 2023),
('Chandigarh', 3601, 2258.61, 1058, 296.67, 2023),
('Chhattisgarh', 18147, 8777.15, 5056, 898.41, 2023),
('Dadra & Nagar Haveli and Daman & Diu', 412, 326.21, 105, 40.88, 2023),
('Delhi', 58748, 39157.86, 13674, 3425.03, 2023),
('Goa', 1788, 2318.25, 450, 153.22, 2023),
('Gujarat', 121701, 65053.35, 49220, 15690.90, 2023),
('Haryana', 76736, 41924.75, 21178, 4653.40, 2023),
('Himachal Pradesh', 5268, 4115.25, 1502, 370.78, 2023),
('Jammu & Kashmir', 1046, 786.56, 253, 62.55, 2023),
('Jharkhand', 10040, 6788.98, 2822, 556.38, 2023),
('Karnataka', 64301, 66210.02, 18989, 7315.52, 2023),
('Kerala', 23757, 20179.86, 8559, 3647.83, 2023),
('Ladakh', 162, 190.29, 41, 10.03, 2023),
('Lakshadweep', 29, 19.58, 6, 0.51, 2023),
('Madhya Pradesh', 37435, 19625.03, 9336, 1462.33, 2023),
('Maharashtra', 125153, 99069.22, 32050, 10308.47, 2023),
('Manipur', 339, 333.03, 108, 66.94, 2023),
('Meghalaya', 654, 424.20, 252, 46.71, 2023),
('Mizoram', 239, 484.12, 75, 35.44, 2023),
('Nagaland', 224, 148.94, 73, 18.09, 2023),
('Odisha', 16869, 7967.11, 5187, 1049.34, 2023),
('Puducherry', 1953, 2020.34, 568, 143.38, 2023),
('Punjab', 19252, 12178.42, 4923, 1332.66, 2023),
('Rajasthan', 77769, 35392.09, 20899, 3934.82, 2023),
('Sikkim', 292, 197.92, 65, 18.01, 2023),
('Tamil Nadu', 59549, 66123.21, 17941, 6980.72, 2023),
('Telangana', 71426, 75905.62, 26148, 13137.94, 2023),
('Tripura', 1913, 900.35, 488, 84.82, 2023),
('Uttar Pradesh', 197547, 72107.46, 44089, 5906.86, 2023),
('Uttarakhand', 17958, 6879.67, 4813, 708.94, 2023),
('West Bengal', 29804, 24733.33, 6307, 1845.97, 2023);


SELECT COUNT(*) AS total_rows
FROM financial_fraud_2023;

SELECT *
FROM financial_fraud_2023;

-- ============================================
-- DUPLICATE CHECK
-- ============================================

SELECT state_ut, COUNT(*) AS count_rows
FROM financial_fraud_2023
GROUP BY state_ut
HAVING COUNT(*) > 1;

-- =====================================================
-- OVERALL 2023 SUMMARY
-- =====================================================

SELECT
    SUM(reported_cases) AS total_reported_cases,
    SUM(reported_amount_lakh) AS total_reported_amount_lakh,
    SUM(complaints_put_on_hold) AS total_complaints_put_on_hold,
    SUM(lien_amount_lakh) AS total_lien_amount_lakh
FROM financial_fraud_2023;

-- =====================================================
-- STATE-WISE FRAUD ANALYSIS
-- =====================================================

SELECT
    state_ut,
    reported_cases,
    reported_amount_lakh,
    complaints_put_on_hold,
    lien_amount_lakh
FROM financial_fraud_2023
ORDER BY reported_cases DESC;

-- =====================================================
-- ANNUAL CYBER CRIME DATA TABLE
-- =====================================================

CREATE TABLE annual_cyber_crime (
    category VARCHAR(150),
    sub_category VARCHAR(150),
    year_2021 INT,
    year_2022 INT,
    year_2023 INT,
    year_2024 INT,
    year_2025 INT
);

-- =====================================================
-- ANNUAL CYBER CRIME DATA
-- =====================================================

-- Clear any incomplete/previous annual data
TRUNCATE TABLE annual_cyber_crime;


-- Insert complete annual data: 2021-2025
INSERT INTO annual_cyber_crime
(category, sub_category, year_2021, year_2022, year_2023, year_2024, year_2025)
VALUES

('CSAM/CSEM/RGR (Anonymous + Report & Track)',
 'Child Pornography (CP)-Child Sexual Abuse Material (CSAM)',
 2109, 3062, 2957, 6060, 10431),

('CSAM/CSEM/RGR (Anonymous + Report & Track)',
 'Rape/Gang Rape (RGR)-Sexually Abusive Content',
 27945, 30574, 12129, 4261, 8780),

('CSAM/CSEM/RGR (Anonymous + Report & Track)',
 'Sexually Obscene material',
 12251, 16341, 14322, 21919, 37743),

('CSAM/CSEM/RGR (Anonymous + Report & Track)',
 'Sexually Explicit Act',
 9743, 12247, 10658, 16095, 19703),

('Online and Social Media Related Crime',
 'E-Mail Phishing',
 798, 1364, 1272, 2008, 2240),

('Online and Social Media Related Crime',
 'Cheating by Impersonation',
 12617, 20041, 18135, 19991, 23252),

('Online and Social Media Related Crime',
 'Fake/Impersonating Profile',
 15843, 23626, 30234, 39884, 46784),

('Online and Social Media Related Crime',
 'Profile Hacking/Identity Theft',
 10650, 26288, 33724, 38297, 34533),

('Online and Social Media Related Crime',
 'Provocative Speech for unlawful acts',
 2320, 4092, 3597, 5250, 7595),

('Online and Social Media Related Crime',
 'Impersonating Email',
 208, 285, 304, 586, 754),

('Online and Social Media Related Crime',
 'Intimidating Email',
 149, 227, 228, 571, 522),

('Online and Social Media Related Crime',
 'Online Job Fraud',
 7504, 10292, 13764, 10457, 11126),

('Online and Social Media Related Crime',
 'Online Matrimonial Fraud',
 623, 1149, 926, 854, 1128),

('Online and Social Media Related Crime',
 'Cyber Bullying / Stalking / Sexting',
 21589, 44270, 39080, 39156, 45832);


-- =====================================================
-- VERIFY ANNUAL DATA
-- =====================================================

SELECT COUNT(*) AS total_annual_records
FROM annual_cyber_crime;


-- =====================================================
-- VIEW COMPLETE ANNUAL DATA
-- =====================================================

SELECT *
FROM annual_cyber_crime;

-- =====================================================
-- 2026 YTD CYBER FRAUD DATA
-- =====================================================

CREATE TABLE IF NOT EXISTS cyber_fraud_2026_ytd (
    year INT,
    period VARCHAR(30),
    complaints_reported VARCHAR(30),
    amount_saved_crore VARCHAR(30)
);


-- Insert exact Excel data
INSERT INTO cyber_fraud_2026_ytd
(year, period, complaints_reported, amount_saved_crore)
VALUES
(2026, 'Jan–Jun', '32.80 lakh+', '11158+');


-- =====================================================
-- PREVENTION TIPS
-- =====================================================

CREATE TABLE IF NOT EXISTS prevention_tips (
    prevention_tip VARCHAR(255),
    action TEXT,
    source VARCHAR(100)
);

-- Insert exact Excel data
INSERT INTO prevention_tips
(prevention_tip, action, source)
VALUES
('Report financial cyber fraud immediately',
 'Call 1930 and report the fraud on the National Cyber Crime Reporting Portal',
 'I4C / NCRP'),

('Never share OTP, PIN or password',
 'Do not share OTP, UPI PIN, ATM PIN, CVV or banking password with anyone',
 'I4C Cyber Security Awareness Booklet'),

('Keep devices and software updated',
 'Install the latest security updates and patches',
 'NCRP Cyber Safety Tips'),

('Use security software',
 'Protect devices with updated antivirus/security software',
 'I4C Cyber Security Awareness Booklet'),

('Download apps only from trusted source',
 'Use official or trusted app stores and websites; avoid pirated software',
 'NCRP Cyber Safety Tips'),

('Use strong passwords/passcodes',
 'Protect devices and accounts with strong passwords, PINs or passcodes',
 'NCRP Cyber Safety Tips'),

('Be careful on public Wi-Fi',
 'Avoid sensitive browsing or financial transactions on public or free Wi-Fi',
 'NCRP Cyber Safety Tips'),

('Verify payment details before UPI payment',
 'Check the payee name and QR code before making a payment',
 'I4C Citizen Manual'),

('Do not share UPI PIN to receive money',
 'UPI PIN is used for making payments, not for receiving money',
 'I4C Citizen Manual'),

('Use privacy settings on social media',
 'Limit personal information, photos and videos to trusted people',
 'NCRP Cyber Safety Tips'),

('Be careful with unknown friend requests',
 'Avoid accepting requests from strangers without verification',
 'NCRP Cyber Safety Tips'),

('Do not click suspicious links or attachments',
 'Avoid links or files received from unknown people through email, SMS or social media',
 'NCRP Cyber Safety Tips'),

('Keep operating system and software updated',
 'Install the latest security patches and updates',
 'NCRP Cyber Safety Tips'),

('Use secure browser settings',
 'Use an updated browser and safe browsing tools',
 'NCRP Cyber Safety Tips'),

('Install applications only from trusted sources',
 'Use Play Store, App Store or official company websites',
 'NCRP Cyber Safety Tips'),

('Protect your devices',
 'Use a password, PIN, pattern or biometric protection',
 'NCRP Cyber Safety Tips'),

('Use strong social media privacy settings',
 'Share personal information, photos and videos only with trusted people',
 'NCRP Cyber Safety Tips'),

('Be selective with friend requests',
 'Avoid accepting friend requests from strangers',
 'NCRP Cyber Safety Tips'),

('Be careful with chat requests',
 'Avoid accepting chat requests from unknown people',
 'NCRP Cyber Safety Tips'),

('Logout from social media after use',
 'Log out of social media accounts after completing your session',
 'NCRP Cyber Safety Tips'),

('Disable unnecessary location services',
 'Disable location services for social media sites and mobile devices when not needed',
 'NCRP Cyber Safety Tips'),

('Do not share personal information with strangers',
 'Avoid sharing phone numbers, email addresses and photographs with unknown people',
 'NCRP Cyber Safety Tips'),

('Be cautious of fake social media accounts',
 'Do not assume every online account or profile is genuine',
 'NCRP Cyber Safety Tips'),

('Avoid sensitive browsing on public networks',
 'Use banking or shopping websites only on your own device or a trusted network',
 'NCRP Cyber Safety Tips'),

('Do not use public computers for sensitive transactions',
 'Avoid banking or sensitive activities on public computers, cyber cafes or free Wi-Fi',
 'NCRP Cyber Safety Tips'),

('Protect data before repairing or selling devices',
 'Erase private information before giving devices for repair, servicing or sale',
 'NCRP Cyber Safety Tips'),

('Cover webcam when not in use',
 'Cover the webcam when it is not required to reduce privacy risks',
 'NCRP Cyber Safety Tips'),

('Be careful during video calls',
 'Remember that video calls may be recorded or shared by the other person',
 'NCRP Cyber Safety Tips'),

('Do not use smartphones for taking sensitive personal photographs and videos',
 'Be careful with sensitive photographs and videos because they may sync to cloud storage',
 'NCRP Cyber Safety Tips'),

('Block people who make you uncomfortable',
 'Learn how to block unwanted contacts on social media',
 'NCRP Cyber Safety Tips'),

('Remove unwanted people from friend lists',
 'Remove people from your social media friend list when necessary',
 'NCRP Cyber Safety Tips'),

('Report suspicious cybercrime',
 'Report cybercrime through the National Cyber Crime Reporting Portal',
 'NCRP / I4C'),

('Report suspicious identifiers',
 'Report suspicious website URLs, phone numbers, email IDs, SMS numbers or social media URLs through the suspect reporting facility',
 'I4C / NCRP'),

('Keep evidence when reporting a cybercrime',
 'Keep bank statements, transaction receipts, emails, URLs, chats, screenshots and other relevant evidence',
 'NCRP / I4C'),

('Keep financial fraud details ready',
 'Keep bank or wallet name, transaction ID or UTR, transaction date and fraud amount ready when reporting financial fraud',
 'NCRP / I4C');


-- =====================================================
-- VERIFY ALL REMAINING DATA
-- =====================================================

SELECT
    (SELECT COUNT(*) FROM cyber_fraud_2026_ytd) AS ytd_records,
    (SELECT COUNT(*) FROM prevention_tips) AS prevention_records;
    
-- =====================================================
-- SQL ANALYSIS
-- =====================================================


-- =====================================================
-- STATE-WISE 2023 FRAUD DATA
-- =====================================================

SELECT
    state_ut,
    reported_cases,
    reported_amount_lakh,
    complaints_put_on_hold,
    lien_amount_lakh
FROM financial_fraud_2023
ORDER BY reported_cases DESC;


-- =====================================================
-- TOP 10 STATES/UTs BY REPORTED CASES
-- =====================================================

SELECT
    state_ut,
    reported_cases
FROM financial_fraud_2023
ORDER BY reported_cases DESC
LIMIT 10;


-- =====================================================
-- TOP 10 STATES/UTs BY REPORTED FRAUD AMOUNT
-- =====================================================

SELECT
    state_ut,
    reported_amount_lakh
FROM financial_fraud_2023
ORDER BY reported_amount_lakh DESC
LIMIT 10;


-- =====================================================
-- TOP 10 STATES/UTs BY COMPLAINTS PUT ON HOLD
-- =====================================================

SELECT
    state_ut,
    complaints_put_on_hold
FROM financial_fraud_2023
ORDER BY complaints_put_on_hold DESC
LIMIT 10;


-- =====================================================
-- TOP 10 STATES/UTs BY LIEN AMOUNT
-- =====================================================

SELECT
    state_ut,
    lien_amount_lakh
FROM financial_fraud_2023
ORDER BY lien_amount_lakh DESC
LIMIT 10;

-- =====================================================
-- HIGHEST REPORTED FRAUD AMOUNT
-- =====================================================

SELECT
    state_ut,
    reported_amount_lakh
FROM financial_fraud_2023
ORDER BY reported_amount_lakh DESC
LIMIT 1;
-- =====================================================
-- HIGHEST 2025 CYBERCRIME CATEGORY
-- =====================================================

SELECT
    category,
    sub_category,
    year_2025
FROM annual_cyber_crime
ORDER BY year_2025 DESC
LIMIT 1;

-- =====================================================
-- ANNUAL CYBERCRIME TREND: 2021-2025
-- =====================================================

SELECT
    2021 AS year,
    SUM(year_2021) AS total_cases
FROM annual_cyber_crime

UNION ALL

SELECT
    2022 AS year,
    SUM(year_2022) AS total_cases
FROM annual_cyber_crime

UNION ALL

SELECT
    2023 AS year,
    SUM(year_2023) AS total_cases
FROM annual_cyber_crime

UNION ALL

SELECT
    2024 AS year,
    SUM(year_2024) AS total_cases
FROM annual_cyber_crime

UNION ALL

SELECT
    2025 AS year,
    SUM(year_2025) AS total_cases
FROM annual_cyber_crime

ORDER BY year;

-- =====================================================
-- 2021 vs 2025 CYBERCRIME COMPARISON
-- =====================================================

SELECT
    category,
    sub_category,
    year_2021,
    year_2025,
    (year_2025 - year_2021) AS increase_in_cases
FROM annual_cyber_crime
ORDER BY increase_in_cases DESC;

-- =====================================================
-- CYBERCRIME GROWTH PERCENTAGE
-- =====================================================

SELECT
    category,
    sub_category,
    year_2021,
    year_2025,
    (year_2025 - year_2021) AS increase_in_cases,
    ROUND(
        ((year_2025 - year_2021) / year_2021) * 100,
        2
    ) AS growth_percentage
FROM annual_cyber_crime
WHERE year_2021 > 0
ORDER BY growth_percentage DESC;

-- =====================================================
-- FINAL ADDITIONAL SQL ANALYSIS
-- =====================================================


-- =====================================================
-- STATE-WISE FRAUD + LIEN ANALYSIS
-- Shows lien amount compared with reported fraud amount
-- =====================================================

SELECT
    state_ut,
    reported_cases,
    reported_amount_lakh,
    lien_amount_lakh,
    ROUND(
        (lien_amount_lakh / NULLIF(reported_amount_lakh, 0)) * 100,
        2
    ) AS lien_to_reported_amount_pct
FROM financial_fraud_2023
ORDER BY lien_to_reported_amount_pct DESC;


-- =====================================================
-- STATE-WISE COMPLAINT HOLD RATE
-- Shows complaints put on hold compared with reported cases
-- =====================================================

SELECT
    state_ut,
    reported_cases,
    complaints_put_on_hold,
    ROUND(
        (complaints_put_on_hold / NULLIF(reported_cases, 0)) * 100,
        2
    ) AS complaints_on_hold_pct
FROM financial_fraud_2023
ORDER BY complaints_on_hold_pct DESC;


-- =====================================================
-- CATEGORY-WISE TOTAL CASES FOR EACH YEAR
-- Useful for comparing major cybercrime categories
-- =====================================================

SELECT
    category,
    SUM(year_2021) AS total_2021,
    SUM(year_2022) AS total_2022,
    SUM(year_2023) AS total_2023,
    SUM(year_2024) AS total_2024,
    SUM(year_2025) AS total_2025
FROM annual_cyber_crime
GROUP BY category
ORDER BY total_2025 DESC;


-- =====================================================
-- 2023 SUB-CATEGORY RANKING
-- Shows which sub-categories had the highest cases in 2023
-- =====================================================

SELECT
    category,
    sub_category,
    year_2023 AS cases_2023
FROM annual_cyber_crime
ORDER BY cases_2023 DESC;


-- =====================================================
-- YEAR-OVER-YEAR CHANGE: 2022 TO 2023
-- =====================================================

SELECT
    category,
    sub_category,
    year_2022,
    year_2023,
    (year_2023 - year_2022) AS change_in_cases,
    ROUND(
        ((year_2023 - year_2022) / NULLIF(year_2022, 0)) * 100,
        2
    ) AS growth_percentage
FROM annual_cyber_crime
ORDER BY growth_percentage DESC;


-- =====================================================
-- YEAR-OVER-YEAR CHANGE: 2023 TO 2024
-- =====================================================

SELECT
    category,
    sub_category,
    year_2023,
    year_2024,
    (year_2024 - year_2023) AS change_in_cases,
    ROUND(
        ((year_2024 - year_2023) / NULLIF(year_2023, 0)) * 100,
        2
    ) AS growth_percentage
FROM annual_cyber_crime
ORDER BY growth_percentage DESC;


-- =====================================================
-- YEAR-OVER-YEAR CHANGE: 2024 TO 2025
-- =====================================================

SELECT
    category,
    sub_category,
    year_2024,
    year_2025,
    (year_2025 - year_2024) AS change_in_cases,
    ROUND(
        ((year_2025 - year_2024) / NULLIF(year_2024, 0)) * 100,
        2
    ) AS growth_percentage
FROM annual_cyber_crime
ORDER BY growth_percentage DESC;


-- =====================================================
-- 2026 YTD DATA
-- Kept separate because it is Jan-Jun YTD, not full year
-- =====================================================

SELECT
    year,
    period,
    complaints_reported,
    amount_saved_crore
FROM cyber_fraud_2026_ytd;


-- =====================================================
-- PREVENTION TIPS BY SOURCE
-- Shows how many tips come from each official source
-- =====================================================

SELECT
    source,
    COUNT(*) AS total_tips
FROM prevention_tips
GROUP BY source
ORDER BY total_tips DESC;

-- =====================================================
-- FINAL DATABASE TABLE CHECK
-- =====================================================

SHOW TABLES;