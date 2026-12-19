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

## Mini-world

![Study areas in Ankara: Eryaman, Bahçelievler and Keçiören](miniworld_studyarea.png)

## Actors

| Actor | Role |
| --- | --- |
| Report Screening Staff | Check whether the information in a Citizen Report is valid. |
| Municipal Reviewer | Reviews the Citizen Report and forwards it to the relevant Responsible Unit or agency. Checks repeat reports from the same area to determine maintenance priorities or decide whether road modifications are needed. |
| Maintenance Planner | Prioritizes Road Segments for maintenance and sets the work schedule using weather information. |
| Drain Maintenance Team | Maintains and cleans Storm Drain Grates and records the Intervention outcome. |
| Infrastructure Officer | Handles infrastructure problems related to Storm Drain Grates. |
| Roadwork Teams | Carry out any necessary road and pavement modifications. |
| Grate Installation Teams | Install new Storm Drain Grates where needed. |
| Emergency Response Services | Police, Ambulance Service and Fire and Rescue Service receive reports according to the Incident Type and respond as needed. |

## Stakeholders

| Stakeholder | Role |
| --- | --- |
| Citizens | Submits a Citizen Report when a Storm Drain Grate overflows or becomes dirty, when runoff bypasses the grate or when the grate causes an accident. The report includes the Incident Type, Incident Date & Time and the address of the affected Road Segment. |
| Municipality | Takes part in reviewing reports, carrying out roadworks and installing new Storm Drain Grates. |
| Highways Authority | Takes part when road or pavement modifications are needed. |
| Meteorological Service | Provides the weather information used by the Maintenance Planner to set the work schedule. |
| Grate Manufacturer | Takes part in specifying the required dimensions when a new Storm Drain Grate is needed. |

## Requirements I – Basic Requirements

The causes of water accumulation on roads after rainfall in Ankara may vary from one area to another. In some areas, blocked drain grates prevent water from draining, while in others, the number or location of existing drain grates may be inadequate. To identify these problems, roads, drain grates and citizen reports within the study area should be examined within the same system.

The following requirements have been identified for the system.

- The location, type and slope of each road should be recorded in the system.
- Each drain grate should have a unique identification number, location and current condition.
- Water accumulation reports should be recorded with the date of the incident, incident type and related road section.
- The maintenance and repair history of each drain grate should be stored.
- Maintenance teams and their areas of responsibility should be defined.
- Municipal authorities and field teams should be able to access the relevant data through a map.
- Personal information of citizens submitting reports should not be stored in the system.

## Requirements II – Detailed Requirements

When water accumulation is reported on a road section, the condition and most recent maintenance dates of the nearby drain grates should be available for inspection. Previous reports from the same area should be reviewed to determine which locations require priority attention from field teams.

The following relationships and operational rules have been defined for the system.

- A road section may contain multiple drain grates. Each drain grate should be associated with one road section.
- Multiple reports may be submitted for the same road section on different dates.
- A drain grate may have multiple maintenance and repair records.
- Each maintenance record should include the responsible team, the date of the operation and the type of work performed.
- A maintenance team may carry out multiple maintenance operations on different road sections.
- Maintenance priorities should be determined according to the frequency of reports, road type, road slope and current condition of the drain grates.
- Following a field inspection, the condition of the drain grate should be updated and the required action should be recorded.

After maintenance is completed, new reports from the same road section should be compared with previous records. If water accumulation continues despite cleaning, field teams should examine the location and capacity of the existing drain grates. Based on the inspection results, the installation of additional drain grates or the relocation of existing ones should be considered.

## Diagrams

### ER Diagram

![ER Diagram](diagrams/er-diagram.png)

### Use Case Diagram

![Use Case Diagram](diagrams/use-case-diagram.png)

### State Machine Diagram

![State Machine Diagram](diagrams/state-machine-diagram.png)

### Sequence Diagram

![Sequence Diagram](diagrams/sequence-diagram.png)

## References

| Article | Authors | Summary |
| --- | --- | --- |
| [Spotting strategic storm drain inlets in flat urban catchments](https://www.sciencedirect.com/science/article/pii/S0022169421005515) | Wang et al. (2021) | The study proposes a method for identifying which storm drain inlets should be prioritised for maintenance in flat urban catchments. The method models how rainwater flows across streets and enters the underground drainage network. |
