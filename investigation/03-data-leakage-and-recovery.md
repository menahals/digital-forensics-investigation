# Data leakage, artifact recovery and anti-forensics

## Objective

Correlate evidence from the workstation, removable media and historical artifacts to assess the suspected leakage of sensitive information and identify traces of deletion or concealment.

## Evidence correlation

| Area | Artifact evidence | Team finding |
| --- | --- | --- |
| Email | Outlook OST and Windows Search index | Email records and indexed metadata supported communication associated with the simulated leakage scenario, including deleted email entries. |
| Network share | Recent documents and shortcut references | Network-share paths and document references supported access to project-related files. |
| USB media | Attached-device records, USB image file listings and orphan-file entries | Removable-media activity and an archive found in both the PC and USB evidence supported a transfer hypothesis. |
| Optical media | CD-related shortcuts and file listings in the case; carved documents in the corresponding CD-R Type 2 image | Evidence supported optical-media activity and recovery of project-related document artifacts. |
| Cloud storage | Google Drive installer, sync logs, database artifacts and Volume Shadow Copy | Identified cloud-sync and deletion-related activity, including two file names associated with deleted entries summarized in the report. |
| Cleanup artifacts | Program records, downloaded cleanup-tool installers and deletion-related file-system records | Evidence was consistent with efforts to remove or conceal activity. |

## Historical and deleted artifact analysis

### Volume Shadow Copy

The team examined System Volume Information, identified a shadow copy dated 25 March 2015, and used historical versions of cloud-related artifacts to complement the current file-system evidence.

![Volume Shadow Copy artifact](../evidence/07-volume-shadow-copy.png)

### Cloud deletion evidence

The team examined Google Drive sync artifacts, including a historical SQLite database, and used a query against the cloud_entry table to identify records flagged as removed. A sync-log screenshot from the original report shows deletion-related events for two files.

![Sync log deletion-related events](../evidence/08-cloud-deletion-log.png)

[Read-only SQL query](../queries/cloud-deletion-records.sql)

### Cleanup-tool artifacts

Downloaded installers associated with cleanup utilities and deletion-related artifacts were examined alongside the broader case timeline.

![Deleted installer entries in the workstation image](../evidence/09-cleanup-tool-artifacts.png)

### Deleted USB file analysis

Autopsy identified unallocated files in the second USB image. The team examined file names, sizes, metadata and recoverable content and documented extracted artifacts.

![Deleted entries in USB orphan-file directory](../evidence/10-usb-deleted-files.png)

### CD-R carved files

The team examined carved files from the optical-media image. File types and headers were used alongside available file-system metadata to interpret recovered items.

![Carved files in CD-R evidence](../evidence/11-cd-r-carved-files.png)

## Security application

This approach supports insider-threat investigations and DFIR casework by connecting evidence across endpoint, email, cloud and removable-storage sources. Recovered artifacts can provide important corroboration when files or logs have been deleted. Evidence of a file reference, deletion or application installation is interpreted together with other findings rather than treated as proof of an isolated action.

[Project overview](../README.md)
