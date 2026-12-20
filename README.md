# GIS-Based Inspection and Maintenance Planning for Roadside Drain Grates in Ankara

## Problem Definition and Project Aim

During heavy rainfall, water can accumulate on roads in Ankara and disrupt traffic. Residents' reports help identify where this happens. Road characteristics and stormwater grate inlet locations can help maintenance teams decide which sections to inspect first.

The aim of this project is to use GIS to identify road sections in Ankara where water accumulates during heavy rainfall and where stormwater grate inlets should be inspected first. Residents’ reports of water accumulation and flooding will be analysed alongside road types, road slopes and the locations of existing inlets. The results will be mapped to show where cleaning and maintenance should be prioritised and where field inspections are needed to assess whether the existing inlets are adequate. The analysis and field inspections will also help identify where new inlets may be needed and which existing inlets should be considered for removal or relocation.

## Link to the Sustainable Development Goals

The project supports **SDG 11 - Sustainable Cities and Communities**, specifically **Target 11.5**, which aims to reduce the human and economic impacts of disasters, including water-related disasters. A map of priority road sections can help maintenance teams decide where to inspect inlets before heavy rainfall. One measure of the proposed system's performance is the proportion of high-priority road sections that a team can inspect within the available time. [United Nations - Goal 11](https://sdgs.un.org/goals/goal11)

## Legal and Ethical Considerations

The project will record only the information needed for the analysis, such as the incident date, incident type and address of the affected road. The names, phone numbers and personal location data of the people who submitted reports will be excluded from the project database.

Some incidents go unreported, so the number of reports is considered alongside road type, slope and available information on stormwater inlets. A report of water accumulation is grounds for a site inspection. A blockage or inadequate inlet capacity is recorded as a finding only when supported by field evidence. The prototype uses synthetic drain grate locations and conditions, incident reports and inspection and intervention records. The mapped priorities reflect this simulated dataset.

## Data Sources

| Source | Use in the project |
| --- | --- |
| [Ankara Metropolitan Municipality - Flood Report, 3 June 2023](https://s.ankara.bel.tr/files/2023/06/04/255d767a3abbac9e9f315a4a1d24942f.pdf) | Provides local context on road flooding in Ankara. |
| [ASKİ - Stormwater Inlet and Flood Trap Maintenance](https://www.aski.gov.tr/tr/HABER/Baskent-Ankarada-Kapsaml%C4%B1-Izgara-Ve-Sel-Kapan%C4%B1-Temizligi/658) | Describes local stormwater inlet inspection and cleaning work. |
| Simulated project data | Supplies drain grate locations and conditions, incident reports and inspection and intervention records for the prototype. |
| [Copernicus DEM](https://documentation.v1.dataspace.copernicus.eu/APIs/SentinelHub/Data/DEM.html) | Provides the elevations used to estimate road segment slopes. |
| [OpenStreetMap](https://www.openstreetmap.org/copyright) | Provides road geometry and road classification for the three study areas. |

## Mini-world

![Study areas in Ankara: Eryaman, Bahçelievler and Keçiören](maps/miniworld_studyarea.webp)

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

## Requirements I - Basic Requirements

The causes of water accumulation on roads after rainfall in Ankara may vary from one area to another. In some areas, blocked drain grates prevent water from draining, while in others, the number or location of existing drain grates may be inadequate. To identify these problems, roads, drain grates and citizen reports within the study area should be examined within the same system.

The following requirements have been identified for the system.

- The location, type and slope of each road should be recorded in the system.
- Each drain grate should have a unique identification number, location and current condition.
- Water accumulation reports should be recorded with the date of the incident, incident type and related road section.
- The maintenance and repair history of each drain grate should be stored.
- Maintenance teams and their areas of responsibility should be defined.
- Municipal authorities and field teams should be able to access the relevant data through a map.
- Personal information of citizens submitting reports should not be stored in the system.

## Requirements II - Detailed Requirements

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

## Database Implementation

The prototype uses QGIS to prepare and map the data and PostgreSQL with PostGIS to store and query it. The OpenStreetMap road segments from the three study areas were combined into one layer. Slope estimates were added from the Copernicus DEM. Each drain grate and incident report was linked to a road segment through `road_segment_id`. A report also has a `grate_id` when a grate could be associated with the incident. The combined inspection and intervention table uses `report_id` to link each follow-up record to its report.

| PostGIS table | Records | GeoPackage |
| --- | ---: | --- |
| `road_segment` | 9,598 | [Road segments with slope](qgis/yollar_with_slope.gpkg) |
| `grates` | 428 | [Drain grates matched to road segments](qgis/grates_matched_roads.gpkg) |
| `reports` | 200 | [Simulated incident reports](qgis/reports.gpkg) |
| `reports_investigation` | 200 | [Combined site inspection and intervention records](qgis/reports_investigation.gpkg) |

### Drain Grate Locations

![Simulated drain grate locations in Eryaman, Bahçelievler and Keçiören](maps/grates_map.webp)

The inventory contains 189 drain grates in Eryaman, 105 in Bahçelievler and 134 in Keçiören. The points show the simulated locations used in the analysis.
I prepared the drain grate inventory manually in QGIS. Each grate was represented as a point and linked to a road segment using `road_segment_id`. The grate locations, conditions and sizes were simulated for the project.

### Incident Report Locations

![Simulated incident report locations over the road network in Eryaman, Bahçelievler and Keçiören](maps/reports_map.webp)

There are 69 simulated reports in Eryaman, 67 in Bahçelievler and 64 in Keçiören. Several reports can refer to the same road segment. I prepared a dataset of 200 simulated incident reports for the three study areas. Each report was represented as a point in QGIS and linked to the affected road segment using road_segment_id.

## SQL Queries and Results

| Query | Result | Files |
| --- | --- | --- |
| Drain grate inventory by area | 428 drain grates across three study areas, including 48 classified as blocked. | [SQL](sql/grate_inventory.sql) · [CSV](sql/grate_inventory.csv) |
| Repeat reports | 23 road segments had reports on at least two different dates. | [SQL](sql/repeat_reprts.sql) · [CSV](sql/repeat_reprts.csv) |
| Repeat reports and blocked grates | 13 of those road segments had at least one grate classified as blocked. | [SQL](sql/repeat_reports_blockage.sql) · [CSV](sql/repeat_reports_blockage.csv) |
| Maintenance priority | 156 road segments with at least one report were scored and grouped into three priority classes. | [SQL](sql/maintenance_priority.sql) · [CSV](sql/maintenance_priority.csv) |
| Pending interventions | Five reports had the follow-up status `Pending Intervention`. | [SQL](sql/pending_intervention.sql) · [CSV](sql/pending_intervention.csv) |

## Maintenance Priority Map

![Road maintenance priority map of Ankara showing high priority in red, medium priority in green and low priority in blue](maps/maintenance_priority_map.webp)

The priority score combines the number of reports, the number of blocked drain grates, the estimated slope and the road type. Each report adds 3 points up to a cap of five reports. Each blocked grate adds 2 points up to a cap of three grates. The slope rule adds up to 2 points, with higher scores for flatter sections. Segments shorter than 30 m or with a missing slope receive no slope points. Road type adds up to 2 points.

| Priority | Score | Road segments | Map colour |
| --- | ---: | ---: | --- |
| High | 12 or higher | 16 | Red |
| Medium | 7 to 11 | 29 | Green |
| Low | Below 7 | 111 | Blue |
| **Total** | | **156** | |

The SQL results were joined to the road geometry in QGIS using `road_segment_id`. The map shows the 156 scored road segments in colour and the wider road network in black.

## Project Files

- [QGIS project](yollar.qgz) contains the project layers and map layout. The GeoPackages linked above can also be opened directly in QGIS. If the project prompts for missing layers, point QGIS to the corresponding GeoPackages.
- [Maintenance priority layer](maintenance__priority.gpkg) contains the scored road geometries and their priority classes.
- [PostgreSQL backup](sql/ankara_drain_grates.backup) can be restored through pgAdmin before running the SQL queries. The queries use the `ankara_drain_grates` schema.

## References

| Article | Authors | Summary |
| --- | --- | --- |
| [Spotting strategic storm drain inlets in flat urban catchments](https://www.sciencedirect.com/science/article/pii/S0022169421005515) | Wang et al. (2021) | The study proposes a method for identifying which storm drain inlets should be prioritised for maintenance in flat urban catchments. The method models how rainwater flows across streets and enters the underground drainage network. |
