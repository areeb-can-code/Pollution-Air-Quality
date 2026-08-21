/* Adapted from "PAQ SAS Reproducible Code.sas" (Pollution-Air-Quality),
   the "Analyze New Variable Distribution Values" + "Visualize Distributions"
   steps. The original PROC FREQ referenced a dataset named `pollut` that,
   in the "~FINAL SAS CODE~" flow, is never created before this point (it's
   only built later, in the file's separate scratch section) -- the derived
   variables live on `air_quality`, built by the DATA step immediately
   above this block in the source file, so this bundle points PROC FREQ /
   PROC UNIVARIATE at `air_quality` to match what the surrounding code
   actually produces. The source's PROC IMPORT is replaced with inline
   DATALINES (the shipped runner sends only SAS source text, no data
   files); variable names, statements, and options are otherwise
   unchanged. */

DATA air_quality;
INFORMAT Date_Local date9.;
FORMAT Date_Local date9.;
INPUT State_Code County_Code Site_Num State $ City $ Date_Local
      NO2_Mean NO2_1st_Max_Value NO2_1st_Max_Hour NO2_AQI
      O3_Mean O3_1st_Max_Value O3_1st_Max_Hour O3_AQI
      SO2_Mean SO2_1st_Max_Value SO2_1st_Max_Hour SO2_AQI
      CO_Mean CO_1st_Max_Value CO_1st_Max_Hour CO_AQI;
DATALINES;
4 13 3002 Arizona Phoenix 01JAN2000 24.0674 29.4 18 28 0.016 0.033 9 7 3.9 6.1 17 7 0.527 0.8 15 13
6 37 1103 California LosAngeles 01JAN2000 24.2975 37.5 17 34 0.023 0.041 8 5 5.6 10.3 17 11 0.731 1.2 14 15
17 31 1601 Illinois Chicago 01JAN2000 12.1278 29.8 18 29 0.025 0.04 14 4 4.7 13.3 20 15 0.56 1.3 14 18
36 61 83 NewYork NewYork 01JAN2000 26.8248 45.5 17 40 0.022 0.032 15 2 6.4 12.5 19 13 0.598 1.3 14 17
48 201 416 Texas Houston 01JAN2000 12.1868 30.1 19 25 0.027 0.041 15 4 2.7 8.2 22 4 0.383 0.6 16 4
53 33 80 Washington Seattle 01JAN2000 16.8195 21.9 15 12 0.02 0.033 10 4 4.6 6.9 18 9 0.469 0.9 18 8
25 25 42 Massachusetts Boston 01JAN2000 17.4589 27.8 21 26 0.021 0.03 8 2 2.9 9.2 19 3 0.446 0.6 19 5
12 86 29 Florida Miami 01JAN2000 24.9557 44.6 15 40 0.019 0.038 12 3 2.9 7.9 19 4 0.638 1.1 17 12
4 13 3002 Arizona Phoenix 02JAN2000 21.3502 29.5 15 26 0.017 0.032 11 3 2.2 10.6 21 12 0.541 1.2 17 15
6 37 1103 California LosAngeles 02JAN2000 20.0466 27.1 14 25 0.024 0.033 13 1 6 14.9 21 15 0.617 1 15 13
17 31 1601 Illinois Chicago 02JAN2000 27.0665 32.4 17 30 0.017 0.026 11 1 5.9 15.5 22 20 0.593 1.2 19 15
36 61 83 NewYork NewYork 02JAN2000 22.0402 39 19 39 0.017 0.029 9 3 6.9 8.6 21 5 0.687 1.5 17 20
48 201 416 Texas Houston 02JAN2000 25.6907 39.9 19 36 0.026 0.041 11 4 4.8 8.2 16 8 0.325 0.7 19 5
53 33 80 Washington Seattle 02JAN2000 30.3143 43.8 19 41 0.014 0.024 10 1 5.5 8.5 19 5 0.552 1.4 15 17
25 25 42 Massachusetts Boston 02JAN2000 23.0349 31.5 19 27 0.019 0.037 10 4 5.8 11.6 21 15 0.502 0.8 18 8
12 86 29 Florida Miami 02JAN2000 25.9793 44.6 19 40 0.022 0.033 15 1 2.7 10.6 19 6 0.529 1.1 15 13
4 13 3002 Arizona Phoenix 03JAN2000 16.2853 30.5 18 26 0.02 0.032 15 3 5.6 8.5 22 8 0.51 1.3 17 15
6 37 1103 California LosAngeles 03JAN2000 12.6857 24.8 21 19 0.018 0.036 13 4 6.7 9.8 18 5 0.68 1.4 17 17
17 31 1601 Illinois Chicago 03JAN2000 26.2779 43.8 17 40 0.017 0.031 12 1 2.4 11.5 22 15 0.407 1 18 8
36 61 83 NewYork NewYork 03JAN2000 25.1364 43.8 15 41 0.014 0.03 11 1 6.7 10 20 8 0.696 1.3 15 15
;
RUN;

TITLE 'New variable = Overall AQI';
DATA air_quality;
SET air_quality;
overall_AQI = mean(CO_AQI, NO2_AQI, SO2_AQI);
log_AQI = log(overall_AQI);
RUN;

*Analyze New Variable Distribution Values;
TITLE 'Check Overall AQI Distribution';
PROC FREQ DATA = air_quality;
TABLES overall_AQI log_AQI;
RUN;


*Visualize Distributions of Overall_AQI & log_AQI;
PROC UNIVARIATE DATA = air_quality NORMAL;
VAR overall_AQI log_AQI;
HISTOGRAM/NORMAL (MU=est SIGMA=est);
RUN;
