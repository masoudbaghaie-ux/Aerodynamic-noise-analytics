# Aerodynamic-noise-analytics
Data analytics project using PostgreSQL and Power BI to analyze NASA airfoil experimental data and isolate peak noise conditions.
# Aerodynamic Noise Analysis Dashboard

## Project Overview
This project focuses on analyzing experimental data from NASA airfoil self-noise tests to understand the aerodynamic parameters that influence acoustic noise levels. Using an end-to-end data analytics workflow, I processed raw experimental data using PostgreSQL and built an interactive Power BI dashboard to isolate critical operating conditions that drive peak noise levels.

## Tech Stack
* **Database Management / ETL:** PostgreSQL, DBeaver
* **Data Visualization & BI:** Power BI
* **Dataset:** UCI Airfoil Self-Noise Dataset

## Dashboard Preview
Here is a look at the developed dashboard:

![Aerodynamic Noise Analysis Dashboard](Screenshot%20Airfoil.png)

## Key Insights & Analytics Takeaways
Based on the final dashboard analysis (as seen in `Screenshot Airfoil.png`):
1. **Critical Overlap:** Peak noise conditions (140.99 dB) are highly concentrated at high velocities (71.30 m/s) paired with low-to-mid frequency ranges (250 Hz - 1250 Hz).
2. **Diminishing Velocity Impact:** Velocity shows limited standalone variation compared to other aerodynamic parameters, indicating a weaker direct linear correlation.
3. **Aerodynamic Sensitivity:** The Angle of Attack exhibits a non-linear relationship with sound pressure levels, showing clear spikes that indicate strong aerodynamic sensitivity at specific angles.
