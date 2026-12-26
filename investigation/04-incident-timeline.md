# Four-day incident timeline

The following is a concise, date-level reconstruction of the supplied training case. It draws on the team's report and selected tool screenshots. Artifact timestamp types and display time zones differ, so date ranges are used where the report does not establish a single normalized time.

| Date / period (2015) | Reconstructed activity | Supporting artifact |
| --- | --- | --- |
| 22 March | Workstation setup and application installation | SOFTWARE hive; installed-program metadata |
| 23 March | Relevant browser and Windows Explorer searches | Web history, web searches and WordWheelQuery |
| 23–24 March | Communication and cloud-related file activity | Outlook OST, search index and sync artifacts |
| 23–24 March | References to accessed network-share files and removable-media activity | Recent documents, shortcuts, USB-device artifacts and USB file listings |
| 25 March | Optical-media activity and historical file-state preservation | CD-related artifacts and Volume Shadow Copy metadata |
| 25 March | Cleanup-tool traces and deletion-related activity | File-system records, application artifacts and deleted installer entries |
| 25 March | Last recorded workstation shutdown | SYSTEM hive ShutdownTime value |

## Selected timestamp anchors

| Artifact | Timestamp as documented / displayed | Interpretation |
| --- | --- | --- |
| Windows installation (Unix/POSIX) | 2015-03-22 14:34:26 | Registry data interpreter |
| WordWheelQuery key last write | 2015-03-23 18:40:17 | User-search artifact timestamp |
| Shadow copy | 2015-03-25 | System Volume Information artifact date |
| ShutdownTime (Windows FILETIME) | 2015-03-25 15:31:05 | Decoded registry value |

The exact time zone is not shown on the two Registry Explorer data-interpreter screenshots or on the WordWheelQuery record. Their values are preserved as displayed rather than converted or assigned a guessed zone. The SYSTEM time-zone evidence and Autopsy's Asia/Dubai display settings are documented in the endpoint analysis.

## Investigation conclusion

The multi-source investigation supported a simulated insider data leakage scenario involving email, cloud storage and removable media, with additional artifacts consistent with attempts to conceal activity. Evidence verification, endpoint analysis and recovery findings were documented in the original team report.

[CSV timeline](../data/incident_timeline.csv) · [Windows artifact analysis](02-windows-artifacts.md) · [Recovery findings](03-data-leakage-and-recovery.md) · [Project overview](../README.md)
