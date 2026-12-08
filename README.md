# GIS-Based Inspection and Maintenance Planning for Roadside Drain Grates in Ankara

## Problem Definition and Project Aim

During heavy rainfall, water can accumulate on roads in Ankara and disrupt traffic. Residents' reports help identify where this happens. Road characteristics and stormwater grate inlet locations can help maintenance teams decide which sections to inspect first.

The aim of this project is to use GIS to identify road sections in Ankara where water accumulates during heavy rainfall and where stormwater grate inlets should be inspected first. Reports of water accumulation and flooding submitted by residents will be analysed alongside road types, road slopes and the locations of existing stormwater grate inlets. The results will be mapped to show which road sections should be prioritised for inlet cleaning and maintenance and where field inspections are needed to assess whether the existing inlets are adequate.

## Link to the Sustainable Development Goals

The project supports **SDG 11 - Sustainable Cities and Communities**, specifically **Target 11.5**, which aims to reduce the human and economic impacts of disasters, including water-related disasters. A map of priority road sections can help maintenance teams decide where to inspect inlets before heavy rainfall. One measure of the proposed system's performance is the proportion of high-priority road sections that a team can inspect within the available time. [United Nations - Goal 11](https://sdgs.un.org/goals/goal11)

## Legal and Ethical Considerations

The project will record only the information needed for the analysis, such as the date, type of incident and affected road section. Names, phone numbers and exact residential addresses will be excluded from the project database. The terms for using and sharing municipal reports, road data and any available inlet inventory will be checked before publishing data in this repository.

Some incidents may go unreported, so report frequency will be considered alongside road type, slope and available inlet information. A report of water accumulation can justify a site inspection. Any finding of a blockage or inadequate inlets will be based on field evidence. Simulated inlet locations and maintenance records used to test the system will be clearly labelled.

## Data Sources

| Source | Planned use |
| --- | --- |
| [Ankara Metropolitan Municipality - Flood Report, 3 June 2023](https://s.ankara.bel.tr/files/2023/06/04/255d767a3abbac9e9f315a4a1d24942f.pdf) | Identify historical reports of water accumulation and flooding and link them to road sections where the location can be determined. |
| [ASKİ - Stormwater Inlet and Flood Trap Maintenance](https://www.aski.gov.tr/tr/HABER/Baskent-Ankarada-Kapsaml%C4%B1-Izgara-Ve-Sel-Kapan%C4%B1-Temizligi/658) | Provide local context on inspection and cleaning work in Ankara. |
| Stormwater grate inlet inventory and field observations | Verify inlet locations and conditions where records or observations are available. Label any simulated locations or maintenance records used for testing. |
| [Copernicus DEM](https://documentation.v1.dataspace.copernicus.eu/APIs/SentinelHub/Data/DEM.html) | Estimate general slopes along road sections. |
| [OpenStreetMap](https://www.openstreetmap.org/copyright) | Obtain road geometry and road classification for the pilot area. |

## References

| [Spotting strategic storm drain inlets in flat urban catchments]([https://documentation.v1.dataspace.copernicus.eu/APIs/SentinelHub/Data/DEM.html](https://www.sciencedirect.com/science/article/pii/S0022169421005515)) | Wang et al. (2021) propose a method for identifying which storm drain inlets should be prioritised for maintenance in flat urban catchments. The method models how rainwater flows across streets and enters the underground drainage network. |
