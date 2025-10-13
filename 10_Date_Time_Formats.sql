/* ============================================================================== 
   SQL Date & Time Functions - MySQL Version
-------------------------------------------------------------------------------
   This script shows all possible date parts, number formats, and 
   culture-specific styles available in MySQL.
   
   Table of Contents:
     1. Number Format Specifiers
     2. Date Format Specifiers
     3. All Date Parts
     4. Culture / Locale Formats
=============================================================================== 
*/

/* ============================================================================== 
   NUMERIC FORMAT SPECIFIERS
=============================================================================== */

SELECT 'N' AS FormatType, FORMAT(1234.56, 2) AS FormattedValue
UNION ALL
SELECT 'P', CONCAT(FORMAT(1234.56 * 100, 2), '%')
UNION ALL
SELECT 'C', CONCAT('$', FORMAT(1234.56, 2))
UNION ALL
SELECT 'E', FORMAT(1234.56, 6) -- MySQL has no direct scientific format
UNION ALL
SELECT 'F', FORMAT(1234.56, 2)
UNION ALL
SELECT 'N0', FORMAT(1234.56, 0)
UNION ALL
SELECT 'N1', FORMAT(1234.56, 1)
UNION ALL
SELECT 'N2', FORMAT(1234.56, 2)
UNION ALL
SELECT 'N_de-DE', FORMAT(1234.56, 2, 'de_DE')
UNION ALL
SELECT 'N_en-US', FORMAT(1234.56, 2, 'en_US');

/* ============================================================================== 
   DATE FORMAT SPECIFIERS
=============================================================================== */

SELECT 
    'D' AS FormatType, 
    DATE_FORMAT(NOW(), '%W, %M %d, %Y') AS FormattedValue,
    'Full date pattern' AS Description
UNION ALL
SELECT 
    'd', 
    DATE_FORMAT(NOW(), '%d/%m/%Y'), 
    'Short date pattern'
UNION ALL
SELECT 
    'dd', 
    DATE_FORMAT(NOW(), '%d'), 
    'Day of month with leading zero'
UNION ALL
SELECT 
    'ddd', 
    DATE_FORMAT(NOW(), '%a'), 
    'Abbreviated name of day'
UNION ALL
SELECT 
    'dddd', 
    DATE_FORMAT(NOW(), '%W'), 
    'Full name of day'
UNION ALL
SELECT 
    'M', 
    DATE_FORMAT(NOW(), '%c'), 
    'Month without leading zero'
UNION ALL
SELECT 
    'MM', 
    DATE_FORMAT(NOW(), '%m'), 
    'Month with leading zero'
UNION ALL
SELECT 
    'MMM', 
    DATE_FORMAT(NOW(), '%b'), 
    'Abbreviated name of month'
UNION ALL
SELECT 
    'MMMM', 
    DATE_FORMAT(NOW(), '%M'), 
    'Full name of month'
UNION ALL
SELECT 
    'yy', 
    DATE_FORMAT(NOW(), '%y'), 
    'Two-digit year'
UNION ALL
SELECT 
    'yyyy', 
    DATE_FORMAT(NOW(), '%Y'), 
    'Four-digit year'
UNION ALL
SELECT 
    'hh', 
    DATE_FORMAT(NOW(), '%h'), 
    'Hour in 12-hour clock without leading zero'
UNION ALL
SELECT 
    'HH', 
    DATE_FORMAT(NOW(), '%H'), 
    'Hour in 24-hour clock with leading zero'
UNION ALL
SELECT 
    'm', 
    DATE_FORMAT(NOW(), '%i'), 
    'Minutes with leading zero'
UNION ALL
SELECT 
    'mm', 
    DATE_FORMAT(NOW(), '%i'), 
    'Minutes with leading zero'
UNION ALL
SELECT 
    's', 
    DATE_FORMAT(NOW(), '%s'), 
    'Seconds without leading zero'
UNION ALL
SELECT 
    'ss', 
    DATE_FORMAT(NOW(), '%s'), 
    'Seconds with leading zero'
UNION ALL
SELECT 
    'f', 
    DATE_FORMAT(NOW(3), '%f'), 
    'Microseconds (first 3 digits ≈ milliseconds)'
UNION ALL
SELECT 
    'ff', 
    DATE_FORMAT(NOW(3), '%f'), 
    'Microseconds (first 3 digits ≈ milliseconds)'
UNION ALL
SELECT 
    'fff', 
    DATE_FORMAT(NOW(3), '%f'), 
    'Milliseconds'
UNION ALL
SELECT 
    'tt', 
    DATE_FORMAT(NOW(), '%p'), 
    'AM/PM designator';

/* ============================================================================== 
   DATEPART / DATENAME / DATETRUNC COMPARISONS
=============================================================================== */

SELECT 
    'Year' AS DatePart, 
    YEAR(NOW()) AS DatePart_Output,
    YEAR(NOW()) AS DateName_Output,
    DATE_FORMAT(NOW(), '%Y-01-01') AS DateTrunc_Output
UNION ALL
SELECT 
    'Quarter', 
    QUARTER(NOW()),
    QUARTER(NOW()),
    DATE_FORMAT(NOW(), '%Y-%m-01')
UNION ALL
SELECT 
    'Month', 
    MONTH(NOW()),
    MONTH(NOW()),
    DATE_FORMAT(NOW(), '%Y-%m-01')
UNION ALL
SELECT 
    'DayOfYear', 
    DAYOFYEAR(NOW()),
    DAYOFYEAR(NOW()),
    DATE_FORMAT(NOW(), '%Y-01-01')
UNION ALL
SELECT 
    'Week', 
    WEEK(NOW()),
    WEEK(NOW()),
    DATE_FORMAT(NOW(), '%Y-%m-%d') -- approximate start of week
UNION ALL
SELECT 
    'Weekday', 
    DAYOFWEEK(NOW()),
    DAYOFWEEK(NOW()),
    NULL
UNION ALL
SELECT 
    'Hour', 
    HOUR(NOW()),
    HOUR(NOW()),
    DATE_FORMAT(NOW(), '%Y-%m-%d %H:00:00')
UNION ALL
SELECT 
    'Minute', 
    MINUTE(NOW()),
    MINUTE(NOW()),
    DATE_FORMAT(NOW(), '%Y-%m-%d %H:%i:00')
UNION ALL
SELECT 
    'Second', 
    SECOND(NOW()),
    SECOND(NOW()),
    DATE_FORMAT(NOW(), '%Y-%m-%d %H:%i:%s')
UNION ALL
SELECT 
    'Millisecond', 
    MICROSECOND(NOW(3)) DIV 1000,
    MICROSECOND(NOW(3)) DIV 1000,
    DATE_FORMAT(NOW(3), '%Y-%m-%d %H:%i:%s.%f');

/* ============================================================================== 
   CULTURE / LOCALE FORMATTING USING FORMAT()
=============================================================================== */

SELECT 
    'en-US' AS CultureCode,
    FORMAT(1234567.89, 2, 'en_US') AS FormattedNumber,
    DATE_FORMAT(NOW(), '%M %d, %Y') AS FormattedDate
UNION ALL
SELECT 
    'en-GB',
    FORMAT(1234567.89, 2, 'en_GB'),
    DATE_FORMAT(NOW(), '%d %M %Y')
UNION ALL
SELECT 
    'fr-FR',
    FORMAT(1234567.89, 2, 'fr_FR'),
    DATE_FORMAT(NOW(), '%d %M %Y')
UNION ALL
SELECT 
    'de-DE',
    FORMAT(1234567.89, 2, 'de_DE'),
    DATE_FORMAT(NOW(), '%d.%m.%Y')
UNION ALL
SELECT 
    'es-ES',
    FORMAT(1234567.89, 2, 'es_ES'),
    DATE_FORMAT(NOW(), '%d/%m/%Y')
UNION ALL
SELECT 
    'zh-CN',
    FORMAT(1234567.89, 2, 'zh_CN'),
    DATE_FORMAT(NOW(), '%Y-%m-%d')
UNION ALL
SELECT 
    'ja-JP',
    FORMAT(1234567.89, 2, 'ja_JP'),
    DATE_FORMAT(NOW(), '%Y/%m/%d')
UNION ALL
SELECT 
    'ko-KR',
    FORMAT(1234567.89, 2, 'ko_KR'),
    DATE_FORMAT(NOW(), '%Y-%m-%d')
UNION ALL
SELECT 
    'pt-BR',
    FORMAT(1234567.89, 2, 'pt_BR'),
    DATE_FORMAT(NOW(), '%d/%m/%Y')
UNION ALL
SELECT 
    'it-IT',
    FORMAT(1234567.89, 2, 'it_IT'),
    DATE_FORMAT(NOW(), '%d/%m/%Y')
UNION ALL
SELECT 
    'nl-NL',
    FORMAT(1234567.89, 2, 'nl_NL'),
    DATE_FORMAT(NOW(), '%d-%m-%Y')
UNION ALL
SELECT 
    'ru-RU',
    FORMAT(1234567.89, 2, 'ru_RU'),
    DATE_FORMAT(NOW(), '%d.%m.%Y')
UNION ALL
SELECT 
    'ar-SA',
    FORMAT(1234567.89, 2, 'ar_SA'),
    DATE_FORMAT(NOW(), '%d/%m/%Y')
UNION ALL
SELECT 
    'el-GR',
    FORMAT(1234567.89, 2, 'el_GR'),
    DATE_FORMAT(NOW(), '%d/%m/%Y')
UNION ALL
SELECT 
    'tr-TR',
    FORMAT(1234567.89, 2, 'tr_TR'),
    DATE_FORMAT(NOW(), '%d.%m.%Y')
UNION ALL
SELECT 
    'he-IL',
    FORMAT(1234567.89, 2, 'he_IL'),
    DATE_FORMAT(NOW(), '%d/%m/%Y')
UNION ALL
SELECT 
    'hi-IN',
    FORMAT(1234567.89, 2, 'hi_IN'),
    DATE_FORMAT(NOW(), '%d-%m-%Y');
