# Evidence identification and integrity verification

## Objective

Verify the integrity of the supplied forensic images before drawing conclusions from their artifacts and document the relationship between the evidence sources.

## Evidence inventory

| ID | Provided forensic image | Examination focus |
| --- | --- | --- |
| E01 | Windows workstation (PC) | Operating system, registry, web history, email, application and file-system activity |
| E02 | Removable media 1 (USB) | Removable storage and file-system artifacts |
| E03 | Removable media 2 (USB) | Transfer-related files, deleted files and unallocated space |
| E04 | Removable media 3 (CD-R, Type 3 E01) | Optical-media verification and hidden/deleted document artifacts; the associated Type 2 image was used for carved-file examination |

Evidence IDs in this repository are simplified labels; the original lab image filenames and values are recorded in the [hash inventory](../data/evidence_hashes.csv).

## Verification process

1. Identify the supplied EnCase images and record their evidence description, format and available acquisition metadata.
2. Load each image into FTK Imager and run the drive/image verification function.
3. Compare the computed MD5 and SHA-1 values with the stored verification and report hashes.
4. Confirm the reported match result for each image; record both hash values in the evidence inventory.
5. Examine the provided images using Autopsy and cross-check the image metadata with FTK where shown.
6. Record evidence identifiers, handling details and examination results in the coursework's chain-of-custody and forensic report documentation.

## Result

| Image | MD5 verification | SHA-1 verification |
| --- | --- | --- |
| PC | Match | Match |
| USB 1 | Match | Match |
| USB 2 | Match | Match |
| CD-R Type 3 | Match | Match |

The original FTK Imager verification dialogs and report document the matches. The following selected screenshots show the recorded image metadata in Autopsy; they are not additional independent verification runs.

### PC image metadata

![PC image and hashes](../evidence/01-pc-image-metadata.png)

### USB image metadata

![USB 2 image and hashes](../evidence/02-usb-image-metadata.png)

The PC evidence image had a logical size of 21,474,836,480 bytes (20 GiB). The USB image metadata shows 4,004,511,744 bytes for each USB.

## Forensic practice

Hash comparison supports detection of changes to evidence. MD5 and SHA-1 were the algorithms stored with this historical training dataset; for new forensic acquisitions, SHA-256 is preferable as a modern integrity hash. Retained evidence identifiers, acquisition metadata, recorded handling and repeatable examination steps support auditability.

The supplied images were examined in the coursework; this is not a claim that we physically seized the original devices. No original custody forms or signatures are published.

[Hash values CSV](../data/evidence_hashes.csv) · [Project overview](../README.md)
