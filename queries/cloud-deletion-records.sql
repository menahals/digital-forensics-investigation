-- Query documented in the team's original report (Q49).
-- Run only on an authorized extracted working copy of the historical
-- Google Drive snapshot.db database, preferably opened read-only.
-- The database and extracted personal data are not distributed here.
-- The removed flag identifies records marked as removed, not necessarily
-- the precise moment of removal. created and modified are file metadata.

SELECT filename, created, modified
FROM cloud_entry
WHERE removed = 1;
