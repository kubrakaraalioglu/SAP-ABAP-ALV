# Koçtaş Store Information Report (ABAP Project)

This repository contains the **Store Information Report** project developed during my internship at **Koçtaş Yapı Marketleri A.Ş.**  
The project was implemented in **ABAP (Advanced Business Application Programming)** and demonstrates database integration, ALV reporting, and user-friendly interface design.

---

## Project Objective
To create a custom SAP ABAP report (`Z_R_MAGAZA_RAPOR`) that enables users to view store-related data, including store codes, names, addresses, geolocation, and opening/closing dates, by consolidating information from multiple SAP tables.

---

## Methodology
- Developed in **SAP ABAP** using **ALV (ABAP List Viewer)**  
- Selection screen allows filtering by **Plant (WERKS)** and **Region (REGIO)**  
- Data retrieved from multiple tables:  
  - `T001W` → Store code, name, region, city  
  - `ADRC` → Address details (street, house number)  
  - `ZKT_AR_002` → Latitude & longitude  
  - `WRF1` → Store opening/closing dates  
  - `ZMM_T_ABW` → Geographical region definition (domain `ZMM_D_COGBG`)  
- Results displayed in ALV grid with dynamic field catalog.  

---

## Implementation
- ALV grid display with customized field catalog (store code, name, city, address, coordinates, open/close dates, region).  
- Enhanced user interface for quick data access and reporting.  
- Focus on **data consistency**, **domain usage**, and **geographical classifications**.

---

## Repository Content
- `sap-abap-alv-code.abap` → Main ABAP code (Z_R_MAGAZA_RAPOR)  
- `ALV-Presentation.pptx` → Project presentation with visuals and results  
- `README.md` → Project summary and documentation  
  

---

## Key Outcomes
- Strengthened skills in **ABAP programming**, **SQL queries**, and **SAP table structures**  
- Gained experience in **functional & technical specification writing**  
- Applied **real-world reporting needs** to a working SAP ABAP solution  
