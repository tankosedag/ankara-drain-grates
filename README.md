# GIS-Based Inspection and Maintenance Planning for Roadside Drain Grates in Ankara

## Problem Definition and Project Aim

During heavy rainfall, water can accumulate on roads in Ankara and disrupt traffic. Residents' reports help identify where this happens. Road characteristics and stormwater grate inlet locations can help maintenance teams decide which sections to inspect first.

The aim of this project is to use GIS to identify road sections in Ankara where water accumulates during heavy rainfall and where stormwater grate inlets should be inspected first. Residents’ reports of water accumulation and flooding will be analysed alongside road types, road slopes and the locations of existing inlets. The results will be mapped to show where cleaning and maintenance should be prioritised and where field inspections are needed to assess whether the existing inlets are adequate. The analysis and field inspections will also help identify where new inlets may be needed and which existing inlets should be considered for removal or relocation.

## Link to the Sustainable Development Goals

The project supports **SDG 11 - Sustainable Cities and Communities**, specifically **Target 11.5**, which aims to reduce the human and economic impacts of disasters, including water-related disasters. A map of priority road sections can help maintenance teams decide where to inspect inlets before heavy rainfall. One measure of the proposed system's performance is the proportion of high-priority road sections that a team can inspect within the available time. [United Nations - Goal 11](https://sdgs.un.org/goals/goal11)

## Legal and Ethical Considerations

The project will record only the information needed for the analysis, such as the incident date, incident type and address of the affected road. The names, phone numbers and personal location data of the people who submitted reports will be excluded from the project database.

Some incidents go unreported, so the number of reports is considered alongside road type, slope and available information on stormwater inlets. A report of water accumulation is grounds for a site inspection. A blockage or inadequate inlet capacity is recorded as a finding only when supported by field evidence. Simulated inlet locations and maintenance records are labelled as synthetic in the database and in any maps that display them.

## Data Sources

| Source | Planned use |
| --- | --- |
| [Ankara Metropolitan Municipality - Flood Report, 3 June 2023](https://s.ankara.bel.tr/files/2023/06/04/255d767a3abbac9e9f315a4a1d24942f.pdf) | Identify historical reports of water accumulation and flooding and link them to road sections where the location can be determined. |
| [ASKİ - Stormwater Inlet and Flood Trap Maintenance](https://www.aski.gov.tr/tr/HABER/Baskent-Ankarada-Kapsaml%C4%B1-Izgara-Ve-Sel-Kapan%C4%B1-Temizligi/658) | Provide local context on inspection and cleaning work in Ankara. |
| Stormwater grate inlet inventory and field observations | Verify inlet locations and conditions where records or observations are available. Label any simulated locations or maintenance records used for testing. |
| [Copernicus DEM](https://documentation.v1.dataspace.copernicus.eu/APIs/SentinelHub/Data/DEM.html) | Estimate general slopes along road sections. |
| [OpenStreetMap](https://www.openstreetmap.org/copyright) | Obtain road geometry and road classification for the pilot area. |

## References

| Article | Authors | Summary |
| --- | --- | --- |
| [Spotting strategic storm drain inlets in flat urban catchments](https://www.sciencedirect.com/science/article/pii/S0022169421005515) | Wang et al. (2021) | The study proposes a method for identifying which storm drain inlets should be prioritised for maintenance in flat urban catchments. The method models how rainwater flows across streets and enters the underground drainage network. |
