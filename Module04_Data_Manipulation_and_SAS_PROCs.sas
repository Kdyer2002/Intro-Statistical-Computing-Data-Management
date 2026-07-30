*------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                              *
* PROGRAM:       KaylaHomework4.sas                                      *
* DATE:          10/08/2025                                              *
* PURPOSE:       Understand character variables and missing values in    *
				 SAS.                                                    *                                                      
* DATA:          hw_q1 , hw_q2 , auction.sas7bdat , pufferfish.sas7bdat  *
*                                                                        *                                                   
*------------------------------------------------------------------------*;
/* 1.) Create Create a temporary SAS dataset consisting of the following, entered EXACTLY as shown 
below.  The dataset should contain 6 observations and 4 variables.  Run a PROC PRINT to make sure 
that no letters have been truncated.*/;
DATA hw4_q1;
LENGTH NAME $20 BIRTHPLACE $30 RES_CITY $20 RES_STATE $20;
INFILE DATALINES DSD TRUNCOVER;
    INPUT NAME :$20. BIRTHPLACE :$30. RES_CITY :$20. RES_STATE :$20.;
DATALINES;
Randall Rieger,  "Willimantic, Connecticut",   West Chester,   Pennsylvania
Rocky Balboa,    "Philadelphia, Pennsylvania", Hollywood,	   California
Joe Biden,       "Scranton, Pennsylvania",	   Wilmington,     Delaware
Donald Trump,    "New York, New York",	       Palm Beach,	   Florida
Homer Simpson,   "Springfield, Unknown",	   Springfield,	   ?????
Kayla Dyer,      "Colorodo Springs, Colorodo", Pottstown,      Pennsylvania
;
RUN;
PROC PRINT DATA=hw4_q1 NOOBS;
RUN;
/* 2.) USING ONLY SAS FUNCTIONS on your original dataset, create a new dataset that looks like the following, 
now consisting of 5 variables.  The following is PROC PRINT output: Your information should be the 6th 
observation.  Note that Name_len is the length of the variable NAME2.  NAME1ST3 are the first three letters
of each person's last name (now capitalized). Also, note that the two words in RESINFO must be separated by
a comma and a space.*/;
DATA hw4_q2;
    LENGTH Name2 $25 Name1st3 $3 Birthstate $20 Resinfo $50;
    SET hw4_q1;
   
    Name2      = SCAN(NAME, -1, ' ');
    Name_len   = LENGTHN(TRIM(LEFT(Name2)));
    Name1st3   = UPCASE(SUBSTR(Name2, 1, 3));
    Birthstate = TRIM(LEFT(SCAN(BIRTHPLACE, 2, ',')));
    Resinfo    = TRIM(LEFT(RES_CITY)) || ', ' || TRIM(LEFT(RES_STATE));

    KEEP Name2 Name_len Name1st3 Birthstate Resinfo;
RUN;
PROC PRINT DATA=hw4_q2;
    VAR Name2 Name_len Name1st3 Birthstate Resinfo;
RUN;
/*Instructions: Questions 3-14
The rest of this homework provides some exposure to using the SAS assignment statements to create variables 
and using SAS functions.  The next questions will use the data set : auction.sas7bdat.  AUCTION.SAS7BDAT 
contains data from 19 different livestock markets where auctions are held. There are four variables, 
representing 4 types of livestock.  Each number represents the thousands of that particular livestock that 
are available at the market. Other variables listed in the data set are the COST of maintaining each market 
and the TYPE of market.  You will probably want to run a PROC PRINT and PROC CONTENTS to familiarize yourself 
with the data.*/
/* 3.) Read in the dataset mentioned above and save it as a temporary dataset called TEMP.*/;
LIBNAME hwdata "O:\STAT511\Data";
DATA TEMP;
    SET hwdata.auction;
RUN;
PROC CONTENTS DATA=TEMP; 
RUN;
PROC PRINT DATA=TEMP; 
RUN;
/* 4.) Use an assignment statement to create a new variable, called ADD_LIVE, which represents the total 
number of livestock at each market. Use mathematical operators, NOT a SAS function to do this.*/;
DATA TEMP;
    SET TEMP;
    ADD_LIVE = CATTLE + HOGS + SHEEP + CALVES;
RUN;
PROC PRINT DATA=TEMP; 
RUN;
/* 5.) Create a variable called SUM_LIVE, which also equals the total number of livestock at each market.
However, create this variable using the SUM function.*/;
DATA TEMP;
    SET TEMP;
    SUM_LIVE = SUM(CATTLE, HOGS, SHEEP, CALVES);
RUN;
PROC PRINT DATA=TEMP; 
RUN;
/* 6.) Create a variable called ROUNDALL, which equals the total number of livestock at each market, 
rounded to the nearest whole number.*/;
DATA TEMP;
    SET TEMP;
    ROUNDALL = ROUND(SUM_LIVE, 1);
RUN;
PROC PRINT DATA=TEMP;
RUN;
/* 7.) Create a variable call DIFF_ALL which equals ADD_LIVE - ROUNDALL.*/;
DATA TEMP;
    SET TEMP;
    DIFF_ALL = ADD_LIVE - ROUNDALL;
RUN;
PROC PRINT DATA=TEMP;
RUN;
/* 8.) Do a PROC PRINT on the first 5 observations, including only the variables MARKET ADD_LIVE SUM_LIVE 
ROUNDALL and DIFF_ALL. Explain the relationship between each of the 4 newly created variables above.*/;
PROC PRINT DATA=TEMP (OBS=5);
    VAR MKT ADD_LIVE SUM_LIVE ROUNDALL DIFF_ALL;
RUN;
/* ADD_LIVE and SUM_LIVE both represent the total number of livestock at each market, but SUM_LIVE uses 
the SAS 'SUM' function, which automatically ignores missing values. ROUNDALL is the total number of 
livestock at each market rounded to the nearest whole number, and DIFF_ALL shows the small difference 
between the exact total and the rounded value.*/
/* 9.)Create a new variable called MEAN_ALL that, for each markets looks at the mean number of livestock
(averages the four types). In other words, each market will have a unique MEAN_ALL value that averages 
the four types of livestock at that market.*/;
DATA TEMP;
    SET TEMP;
    MEAN_ALL = MEAN(CATTLE, HOGS, SHEEP, CALVES);
RUN;
PROC PRINT DATA=TEMP;
    VAR MKT MEAN_ALL;
RUN;
/* 10.) Find the mean number of hogs across all 19 markets. Explain in 1-2 sentences the difference 
between how SAS processes #9 versus #10 ?*/;
PROC MEANS DATA=TEMP N MEAN;
    VAR HOGS;
RUN;
/* The mean number of hogs across all 19 markets is 2.8454211 hogs. In Question 9, we used the MEAN 
function to find the average number of livestock for each market, giving every market its own mean 
value. In Question 10, SAS found one overall average number of hogs across all 19 markets, instead 
of calculating a separate mean for each market.*/
/* 11.) Create a variable called NEWCOST which adjusts for inflation, by increasing the COST 
by 15%.*/;
DATA TEMP;
    SET TEMP;
    NEWCOST = COST * 1.15;
RUN;
PROC PRINT DATA=TEMP;
RUN;
/* 12.) Create a new variable called COST_CAT: If NEWCOST < 50 then set COST_CAT to LOW
If NEWCOST >=50 then set COST_CAT to HIGH.*/;
DATA TEMP;
	LENGTH COST_CAT $4;
    SET TEMP;
    IF NEWCOST < 50 THEN COST_CAT = 'LOW';
    ELSE IF NEWCOST >= 50 THEN COST_CAT = 'HIGH';
RUN;
PROC PRINT DATA=TEMP;
RUN;
/* 13.)Run an appropriate procedure to look at the number of markets in each cost category.*/;
PROC FREQ DATA=TEMP;
    TABLES COST_CAT;
RUN;
/* 14.) Create a new temporary data set called ONLYHIGH that includes only those markets in 
the HIGH cost category.*/;
DATA ONLYHIGH;
    SET TEMP;
    IF COST_CAT = 'HIGH';
RUN;
PROC PRINT DATA=ONLYHIGH;
RUN;

DATA pufferfish;
    SET hwdata.pufferfish;
RUN;
PROC CONTENTS DATA=pufferfish; 
RUN;
PROC PRINT DATA=pufferfish; 
RUN;
/* 15.) Use appropriate PROCS to check all of the variables for missing values. Hint: Some
Procs are more appropriate for different types of variables.*/;
PROC MEANS DATA=pufferfish N NMISS;
RUN;
PROC FREQ DATA=pufferfish;
    TABLES Sex / MISSING;
RUN;
PROC FREQ DATA=pufferfish;
    TABLES Location / MISSING;
RUN;
PROC FREQ DATA=pufferfish;
    TABLES Island / MISSING;
RUN;
/* There is 1 missing numeric variable in the variable named ForkLength_cm. There is 17 
missing character variables in the variable named Sex.*/
/* 16.) Create 2 new variables in the dataset: 
1.	FORK_INCH which will be the fork length in inches. The original value for Fork length is 
	in centimeters. HINT: There are 2.54 cm in one inch. 
2.	WEIGHT_KG which converts the original units of Weight (WEIGHT_G) from grams to kilograms. */;
DATA pufferfish;
    SET pufferfish;
    FORK_INCH = FORKLENGTH_CM/ 2.54;
    WEIGHT_KG = WEIGHT_G / 1000;
RUN;
PROC PRINT DATA=pufferfish;
RUN;
/* 17.) What percentage of observations in the entire dataset are female pufferfish? What percentage 
of pufferfish in the general population do you estimate to be female? Explain the difference in these
two proportions. */;
PROC FREQ DATA=pufferfish;
    TABLE Sex / MISSING;
RUN;
PROC FREQ DATA=pufferfish;
    TABLE Sex;
RUN;
/* The percentage of observations in the entire dataset are female pufferfish is 60%. The 
percentage of observations in the general population estimated to be female pufferfish is 
about 69.90%. The first proportion includes missing values in the total count, while the 
second excludes them, giving a higher and more accurate percentage of female pufferfish in the known population.*/;

/* 18.) Create a new variable called WT_CLASS as follows: If WEIGHT_G is less than 556 then 
WT_CLASS is “Underweight” Otherwise WT_CLASS is set to “Overweight”.*/;
DATA pufferfish;
    SET pufferfish;
    LENGTH WT_CLASS $11;
    IF WEIGHT_G < 556 THEN WT_CLASS = 'Underweight';
    ELSE WT_CLASS = 'Overweight';
RUN;
PROC PRINT DATA=pufferfish;
RUN;
/* 19.)What percentage of female fish are from Coconut Island?*/;
PROC FREQ DATA=pufferfish;
    WHERE Sex = 'Female';
    TABLE Location;
RUN;
/* The percentage of female fish from Coconut Island is %43.06.*/
























 



