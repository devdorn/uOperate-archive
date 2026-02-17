# Research: TSM OT (uOperate)

## Project Overview
**Project Name:** TSM OT (TSM Operational Tool) / uOperate
**Description:** A comprehensive mobile solution for managing IBM Tivoli Storage Manager (TSM) environments. The project consists of an iOS mobile application and a supporting .NET backend service.
**Development Period:** Circa 2012-2015.
**Status:** Complete project, legacy codebase.

## Dedication
> **In Memory of Herbert (d. 2020)**
> This project is dedicated to my friend Herbert, who believed in this vision, sponsored its development, and intended to bring it to the world. It stands as a testament to our collaboration and friendship.

## Architecture
The project is a multi-tier application:
1.  **Mobile Client (iOS):** `src/uOperate/uOperate4TSM` (Objective-C).
2.  **Backend Services (.NET):** `src/uOperate/Server` (ASP.NET/C#).
3.  **Documentation & Specs:** Extensive design documents and specifications in `docs/`.

## Directory Structure Analysis & Cleanup
During the archival process, an analysis was performed to identify the most recent version of the codebase.
-   **Findings:** The repository contained multiple snapshots (`Current`, `uOperate`, etc.). Detailed timestamp analysis revealed that the folder `src/Current/uOperate` contained the definitive, latest version (Dec 2015), which was significantly newer than other folders (2012).
-   **Action:** The codebase has been consolidated:
    -   **`src/uOperate/`**: The main project root (Dec 2015 version). Contains both the iOS app (`uOperate4TSM`) and the backend (`Server`) along with the original `.git` history.
    -   **Legacy Folders:** Older snapshots (e.g., May 2012 versions) were removed to avoid confusion.

## Completed Restructuring (Dorn-Archiv-Standard)
1.  **Source Code:** Consolidated into `src/uOperate`.
2.  **Documentation:** Consolidated `documentation`, `specs`, `design`, `presentations` into `docs/`.
3.  **Tools:** Moved `Tools` to `tools/`.
4.  **Root:** Standardized `README.md` with dedication.

## References
-   `docs/specs/TSM Operational Tool - Anforderungen.pdf`
-   `src/uOperate/uOperate4TSM/`
