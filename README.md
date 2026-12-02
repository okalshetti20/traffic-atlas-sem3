# Traffic Atlas
## The hidden patterns of urban traffic

[Live website](https://okalshetti20.github.io/traffic-atlas-sem3/) · [Dataset](https://doi.org/10.24432/C5X60B)

Rehan Nadaf (team leader), Omkar Kalshetti, Shashwat Bhadre and Rehan Shaikh. B.Tech CSE, Semester 3, batch B1, MIT Vishwaprayag University.

Open index.html after extracting the entire archive. All charts, search, day filters and query outputs work offline. The static website presents verified database results. Use MySQL separately for live queries.

### MySQL
In a MySQL 8.0.16+ client launched from the project root, create a fresh database and run the files in order:

```sql
CREATE DATABASE traffic_atlas;
USE traffic_atlas;
SOURCE db/schema.sql
SOURCE db/data.sql
SOURCE db/queries.sql
```

Expect 48,204 reconstructed rows, 40,575 traffic hours and 38 weather labels. The complete source view preserves duplicate reports. The Database page contains the ER diagram, keys and normalisation reasoning.

### Python
From the extracted project root:

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r eda/requirements.txt
jupyter lab eda/traffic.ipynb
```

Run all cells in order. The notebook reads the bundled compressed CSV. The weekday peak is 16:00; the weekend peak is 13:00.

### Screenshots
[Overview](submission/index.png) · [Database](submission/database.png) · [Analysis](submission/analysis.png)

![Website overview](submission/index.png)

### Data attribution
John Hogue (2019), Metro Interstate Traffic Volume, UCI Machine Learning Repository. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The source CSV is redistributed unchanged under a shorter filename. SQL tables, summaries and visualisations are derived from it.


### Frontend layout
The three HTML pages are in the repository root. Shared styles are in css/style.css. JavaScript interactions and data are in js/app.js and js/data.js. Chart images are in assets/charts and the ER diagram is in assets/relationships.svg. On Analysis, move the hour slider to compare weekday and weekend demand at the same time.
