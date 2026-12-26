# Digital Forensics Investigation

An evidence-led investigation of a simulated insider data leakage incident using the NIST CFReDS 2015 Data Leakage Case. The project reconstructs user activity across a Windows workstation, two USB drives and a CD-R, correlating forensic artifacts to identify suspected data exfiltration and evidence concealment.

**Tools:** Autopsy · FTK Imager · Registry Explorer · DB Browser for SQLite · WinSearchDBAnalyzer

## Investigation objectives

- Establish evidence integrity through forensic image hash verification and chain-of-custody documentation.
- Reconstruct user and system activity using Windows Registry, browser, email and file-system artifacts.
- Identify evidence of data transfer through removable media, email and cloud storage.
- Recover deleted or hidden artifacts by examining unallocated space, carved files and Volume Shadow Copies.

## Key findings

| Finding | Evidence and outcome |
| --- | --- |
| Evidence integrity | All four forensic images passed MD5 and SHA-1 acquisition/verification hash comparisons in FTK Imager. |
| Windows artifact analysis | Identified the operating system, account activity, system time-zone configuration, shutdown time, application execution and user searches. |
| Data leakage | Correlated email records, cloud-sync artifacts, recent documents, network-share references and removable-media evidence. |
| Evidence recovery | Located deleted USB files, carved CD-R document artifacts and historical cloud-related records. |
| Anti-forensics | Identified cleanup-tool artifacts and deletion evidence consistent with attempts to conceal activity. |

## Reconstructed incident timeline

| Date (2015) | Activity |
| --- | --- |
| 22 March | Operating system setup, application installation and account activity |
| 23 March | Browser and Windows Explorer searches; email communication and cloud-related activity |
| 23–24 March | File access and removable-media artifacts documented during the suspected transfer period |
| 25 March | Optical-media activity, historical shadow-copy artifacts, cleanup-tool traces and final recorded shutdown |

[Detailed timeline and supporting artifacts](investigation/04-incident-timeline.md) · [Timeline CSV](data/incident_timeline.csv)

## Investigation walkthrough

| Section | Documentation |
| --- | --- |
| Evidence integrity and handling | [Verification workflow](investigation/01-evidence-integrity.md) · [Hash inventory CSV](data/evidence_hashes.csv) |
| Windows forensic analysis | [Registry and endpoint artifacts](investigation/02-windows-artifacts.md) |
| Data leakage and recovery | [Cross-source findings and recovery](investigation/03-data-leakage-and-recovery.md) · [SQL query](queries/cloud-deletion-records.sql) |
| Incident reconstruction | [Timeline](investigation/04-incident-timeline.md) |
| Original lab evidence | [Screenshot index](evidence/README.md) |

## Selected evidence

**Registry artifact analysis:** Registry Explorer's data interpreter decodes the binary Windows shutdown timestamp.

![Registry shutdown timestamp](evidence/05-registry-shutdown-time.png)

**Deleted file analysis:** Autopsy identifies unallocated files under the second USB image's orphan-files directory.

![USB deleted file evidence](evidence/10-usb-deleted-files.png)

## Skills demonstrated

Digital forensics · Evidence integrity · Chain of custody · Windows Registry analysis · File-system analysis · Timeline reconstruction · Artifact correlation · Deleted-file recovery · Incident reporting

## Project context and contribution

Completed as a collaborative Introduction to Digital Forensics course project at Abu Dhabi University in June 2025. My responsibilities included evidence identification and integrity verification, Windows system and user-artifact analysis, the executive summary, forensic study documentation and chain-of-custody documentation. The repository also summarizes the team's removable-media, email, cloud and recovery findings.

The investigation used provided simulated forensic images, not a live incident. Only selected screenshots and summarized findings are published here; raw disk images, extracted documents, private correspondence and the original coursework report are excluded.
