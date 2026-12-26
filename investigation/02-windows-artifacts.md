# Windows endpoint forensic analysis

## Objective

Reconstruct system configuration, user activity and relevant timestamps from the supplied Windows forensic image using complementary artifact sources.

## Analysis workflow

| Artifact source | Method | Finding / relevance |
| --- | --- | --- |
| Disk partition layout | Inspect the image structure in FTK Imager and Autopsy | Identified the 100 MB and approximately 20,378 MB partitions plus unpartitioned space. |
| SOFTWARE registry hive | Review Windows NT CurrentVersion | Identified Windows 7 Ultimate and decoded the operating-system installation timestamp. |
| SYSTEM registry hive | Review TimeZoneInformation, network-interface settings and shutdown data | Recorded the system time-zone configuration, DHCP network information and final recorded shutdown. |
| SAM and Autopsy account artifacts | Review non-system user accounts and recorded login details | Identified local accounts and the last recorded user account to log on. |
| Installed and Run Programs | Review application metadata in Autopsy | Identified installed applications and execution-related traces. |
| Browser history and search records | Examine web-history and web-search artifacts in Autopsy | Identified browser usage and searches relevant to suspected data leakage. |
| NTUSER.DAT WordWheelQuery | Examine the Explorer search artifact in Registry Explorer | Identified a relevant user search with a recorded key last-write timestamp. |
| Mail configuration and Outlook OST metadata | Inspect registry mail-client configuration and Autopsy email artifacts | Identified Microsoft Outlook and its local email data store. |

## Selected evidence

### Disk structure

![PC partition details](../evidence/03-pc-partition-layout.png)

### System time zone

![Registry time zone information](../evidence/04-registry-time-zone.png)

The registry shows an Eastern time-zone configuration with an active bias of 240 minutes. The Autopsy evidence sources were displayed in Asia/Dubai; time-zone settings and artifact formats must be reviewed before combining timestamps.

### Shutdown timestamp

![Registry binary shutdown value decoded as Windows FILETIME](../evidence/05-registry-shutdown-time.png)

The Registry Explorer data interpreter decoded the ShutdownTime value as **2015-03-25 15:31:05** in its displayed Windows FILETIME interpretation.

### Windows Explorer search artifact

![WordWheelQuery search artifact](../evidence/06-registry-user-search.png)

A relevant search term was present in WordWheelQuery, whose key last-write time was displayed as **2015-03-23 18:40:17**. This was correlated with browser search evidence; the key's last-write time is not treated as a definitive per-entry creation timestamp.

## Security application

Registry, browser, application and file-system artifacts provide complementary evidence for endpoint triage, understanding user activity, reconstructing an incident and developing a defensible chronology. The evidence is especially useful when an investigation must correlate data from multiple sources rather than rely on a single log.

[Project overview](../README.md)
