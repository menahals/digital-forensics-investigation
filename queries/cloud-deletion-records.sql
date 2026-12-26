-- Identify deleted Google Drive file records and their timestamps.

SELECT filename, created, modified
FROM cloud_entry
WHERE removed = 1;
