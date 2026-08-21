/* Adapted from "PAQ SAS Reproducible Code.sas" (Pollution-Air-Quality),
   the "Identify and Eliminate Collinearity" / "Verify Result of Removing
   Variables" steps -- the two PROC REG calls the group used to find and
   then drop collinear predictors from their AQI model, with VIF and
   RSQUARE selection output exactly as in the source. Date_Local dropped
   from the MODEL statement (the source's own subsequent "Verify Result"
   step already drops it too -- it is a date string, not a real regressor,
   and the original script never converts it). The source's PROC IMPORT
   is replaced with inline DATALINES (40 rows -- widened from the
   dataset's usual 20-row sample to avoid a rank-deficient design matrix
   against ~11-18 predictors) since the shipped runner sends only SAS
   source text, no data files; MODEL statements/options unchanged. */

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
36 61 83 NewYork NewYork 01JAN2000 15.0138 24.4 15 23 0.028 0.042 15 9 6.5 9.8 18 10 0.602 1.3 19 18
48 201 416 Texas Houston 01JAN2000 11.5709 26.1 17 25 0.02 0.033 11 8 3.2 11.3 16 12 0.67 1.5 17 17
53 33 80 Washington Seattle 01JAN2000 11.4561 30.2 19 29 0.024 0.038 15 4 2.9 6.9 20 10 0.418 1.1 18 14
25 25 42 Massachusetts Boston 01JAN2000 17.9639 37.9 16 33 0.021 0.039 9 4 5.2 13.5 19 17 0.329 0.9 17 13
12 86 29 Florida Miami 01JAN2000 15.5311 28.8 14 23 0.025 0.042 12 9 3.3 7.6 17 10 0.301 1.0 19 12
4 13 3002 Arizona Phoenix 02JAN2000 31.3815 47.8 15 42 0.017 0.033 11 4 3.6 6.9 22 10 0.713 1.4 17 14
6 37 1103 California LosAngeles 02JAN2000 12.4611 22.9 18 21 0.013 0.032 9 3 5.8 14.3 22 18 0.645 1.0 17 14
17 31 1601 Illinois Chicago 02JAN2000 13.6328 26.5 20 25 0.029 0.047 11 9 3.2 13.2 21 15 0.497 1.1 14 12
36 61 83 NewYork NewYork 02JAN2000 14.9433 25.0 17 21 0.016 0.027 8 3 1.6 3.9 18 3 0.531 1.0 17 11
48 201 416 Texas Houston 02JAN2000 21.8631 37.7 21 36 0.026 0.044 11 4 1.8 7.2 19 10 0.51 1.2 19 17
53 33 80 Washington Seattle 02JAN2000 31.6516 38.1 20 33 0.018 0.037 11 4 2.4 8.0 19 9 0.425 0.9 14 12
25 25 42 Massachusetts Boston 02JAN2000 27.7765 45.6 15 45 0.024 0.039 8 3 7.0 15.8 17 18 0.519 0.9 17 9
12 86 29 Florida Miami 02JAN2000 13.622 18.7 20 16 0.029 0.047 12 7 5.6 13.4 22 17 0.598 1.2 15 14
4 13 3002 Arizona Phoenix 03JAN2000 14.7894 20.7 14 15 0.018 0.029 15 6 7.0 13.2 16 17 0.336 0.7 18 7
6 37 1103 California LosAngeles 03JAN2000 24.8547 33.4 15 29 0.016 0.032 9 6 5.3 11.8 18 13 0.392 1.1 15 13
17 31 1601 Illinois Chicago 03JAN2000 18.7073 33.8 18 30 0.018 0.036 9 3 4.1 14.1 16 14 0.542 1.1 15 13
36 61 83 NewYork NewYork 03JAN2000 29.379 47.6 19 45 0.015 0.033 12 7 7.4 15.9 20 15 0.601 1.2 19 12
48 201 416 Texas Houston 03JAN2000 30.6565 37.7 15 37 0.025 0.037 12 7 2.5 7.2 21 12 0.684 1.3 16 13
53 33 80 Washington Seattle 03JAN2000 12.0306 23.4 18 23 0.012 0.03 12 4 5.9 12.3 19 16 0.304 0.6 19 7
25 25 42 Massachusetts Boston 03JAN2000 22.003 39.5 16 36 0.014 0.027 8 4 2.5 6.5 16 8 0.651 1.5 17 19
12 86 29 Florida Miami 03JAN2000 26.4885 45.4 17 44 0.03 0.048 14 4 2.3 11.7 22 14 0.661 1.5 15 17
4 13 3002 Arizona Phoenix 04JAN2000 13.5024 29.0 20 29 0.027 0.039 15 5 3.1 11.5 17 12 0.311 0.7 16 9
6 37 1103 California LosAngeles 04JAN2000 29.0158 48.5 18 46 0.024 0.038 13 3 1.9 11.7 17 15 0.733 1.2 14 16
17 31 1601 Illinois Chicago 04JAN2000 19.5604 35.5 19 32 0.023 0.038 14 7 2.4 4.8 19 4 0.534 1.3 19 18
36 61 83 NewYork NewYork 04JAN2000 30.6858 46.7 17 44 0.02 0.039 13 7 3.2 12.0 21 14 0.528 1.2 16 15
48 201 416 Texas Houston 04JAN2000 25.3386 38.7 17 35 0.024 0.038 10 7 4.8 10.0 22 10 0.437 0.9 18 13
53 33 80 Washington Seattle 04JAN2000 24.4035 36.4 21 31 0.016 0.031 10 8 1.7 7.8 21 11 0.451 1.2 15 17
25 25 42 Massachusetts Boston 04JAN2000 16.8292 33.9 16 33 0.013 0.033 9 6 3.8 10.8 17 15 0.613 1.2 15 13
12 86 29 Florida Miami 04JAN2000 24.4333 29.5 15 26 0.016 0.034 15 3 4.7 14.0 16 17 0.36 0.9 18 13
4 13 3002 Arizona Phoenix 05JAN2000 23.1 42.4 21 38 0.027 0.046 14 8 4.0 7.3 22 10 0.503 1.3 19 15
6 37 1103 California LosAngeles 05JAN2000 26.8479 39.7 17 37 0.02 0.037 11 5 3.3 12.4 16 13 0.368 0.9 15 14
17 31 1601 Illinois Chicago 05JAN2000 14.707 25.9 19 21 0.02 0.031 14 6 6.9 13.6 21 13 0.686 1.4 17 17
36 61 83 NewYork NewYork 05JAN2000 10.1297 20.4 20 17 0.022 0.039 11 6 2.6 8.1 16 11 0.451 1.2 17 17
48 201 416 Texas Houston 05JAN2000 13.631 25.6 16 21 0.022 0.041 8 4 5.2 8.3 19 9 0.323 0.9 15 12
53 33 80 Washington Seattle 05JAN2000 17.1906 33.6 20 31 0.026 0.044 12 4 4.2 12.2 16 14 0.401 0.7 19 7
25 25 42 Massachusetts Boston 05JAN2000 26.5931 45.8 17 45 0.023 0.035 15 8 1.9 11.5 19 16 0.415 0.9 18 13
12 86 29 Florida Miami 05JAN2000 31.2022 47.0 16 45 0.014 0.024 12 6 5.5 15.2 19 20 0.389 1.0 19 11
;
RUN;

TITLE 'New variable = Overall AQI';
DATA air_quality;
SET air_quality;
overall_AQI = mean(CO_AQI, NO2_AQI, SO2_AQI);
log_AQI = log(overall_AQI);
RUN;

*Identify and Eliminate Collinearity;
*Result: All AQI and 1st_Max_Value Variables Removed;
PROC REG DATA = air_quality;
TITLE "FULL MODEL";
MODEL log_AQI = State_Code County_Code Site_Num NO2_1st_Max_Value NO2_Mean
NO2_1st_Max_Hour NO2_AQI O3_Mean O3_1st_Max_Value O3_1st_Max_Hour O3_AQI SO2_Mean
SO2_1st_Max_Value SO2_1st_Max_Hour SO2_AQI CO_Mean CO_1st_Max_Value CO_1st_Max_Hour CO_AQI /VIF RSQUARE;
RUN;


*Verify Result of Removing Variables;
PROC REG DATA = air_quality;
TITLE "Updated Full Model";
MODEL log_AQI = State_Code County_Code Site_Num NO2_Mean
O3_Mean O3_1st_Max_Hour SO2_Mean
SO2_1st_Max_Hour CO_Mean CO_1st_Max_Hour /VIF RSQUARE;
RUN;
