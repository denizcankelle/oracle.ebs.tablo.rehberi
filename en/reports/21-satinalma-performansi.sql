-- Purchasing performance: on-time delivery and fill rate by vendor
-- Uses order lines whose due date is in the selected range. A line is on time if the full quantity arrived on or before the due date.
-- The need-by date is used when there is no promised date. Cancelled quantities are deducted. Receipts are RECEIVE transactions; returns to the vendor are not deducted.
WITH P AS (
    SELECT 204 AS ORG_ID, DATE '2026-01-01' AS PERIOD_START, TRUNC(SYSDATE) AS PERIOD_END FROM dual
), ORDER_LINE AS (
    SELECT h.vendor_id AS VENDOR, l.line_location_id AS ID, TRUNC(COALESCE(l.promised_date, l.need_by_date)) AS DUE,
           l.quantity - COALESCE(l.quantity_cancelled, 0) AS QTY
    FROM P
    JOIN po_line_locations_all l ON l.org_id = P.ORG_ID AND TRUNC(COALESCE(l.promised_date, l.need_by_date)) BETWEEN P.PERIOD_START AND P.PERIOD_END
    JOIN po_headers_all h ON h.po_header_id = l.po_header_id AND h.authorization_status = 'APPROVED'
    WHERE l.shipment_type IN ('STANDARD', 'BLANKET') AND l.quantity > COALESCE(l.quantity_cancelled, 0)
), RECEIPTS AS (
    SELECT r.po_line_location_id AS ID, TRUNC(r.transaction_date) AS DOC_DATE, r.quantity AS QTY
    FROM rcv_transactions r
    WHERE r.transaction_type = 'RECEIVE' AND r.source_document_code = 'PO'
), SUMMARY AS (
    SELECT s.VENDOR, s.ID, s.DUE, s.QTY,
           COALESCE(SUM(t.QTY), 0) AS RECEIVED_QTY,
           COALESCE(SUM(CASE WHEN t.DOC_DATE <= s.DUE THEN t.QTY END), 0) AS ON_TIME,
           MAX(t.DOC_DATE) AS LAST_RECEIPT
    FROM ORDER_LINE s
    LEFT JOIN RECEIPTS t ON t.ID = s.ID
    GROUP BY s.VENDOR, s.ID, s.DUE, s.QTY
)
SELECT c.segment1 AS VENDOR_CODE, c.vendor_name AS VENDOR_NAME,
       COUNT(*) AS ORDER_LINES,
       ROUND(100.0 * SUM(CASE WHEN o.ON_TIME >= o.QTY THEN 1 ELSE 0 END) / COUNT(*), 1) AS ON_TIME_PCT,
       SUM(CASE WHEN o.ON_TIME < o.QTY THEN 1 ELSE 0 END) AS LATE_LINES,
       ROUND(AVG(CASE WHEN o.ON_TIME < o.QTY AND o.LAST_RECEIPT > o.DUE THEN 1.0 * (o.LAST_RECEIPT - o.DUE) END), 1) AS AVG_DELAY_DAYS,
       SUM(o.QTY) AS ORDERED, SUM(o.RECEIVED_QTY) AS RECEIVED,
       ROUND(100.0 * SUM(o.RECEIVED_QTY) / NULLIF(SUM(o.QTY), 0), 1) AS FILL_RATE_PCT
FROM SUMMARY o
JOIN ap_suppliers c ON c.vendor_id = o.VENDOR
GROUP BY c.segment1, c.vendor_name
ORDER BY ON_TIME_PCT, VENDOR_CODE;
