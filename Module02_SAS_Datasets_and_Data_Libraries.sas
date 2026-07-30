*------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                              *
* PROGRAM:       KaylaHomework2.sas                                      *
* DATE:          09/16/2025                                              *
* PURPOSE:       Reading data into SAS. Understand list, column,         *
*			     formated and mixed inputs.                              *
* DATA:          basketball.text, basketball_perm.sas, MYDATA.sas,       *
			     baseballbattingstat.xlsx and AppliedStat2022and2023.txt *
*------------------------------------------------------------------------*;
/*Question #1. Input the raw data file, BASKETBALL.TXT, by calling it into SAS Editor. Used column input for all five variables. Preserved 
the integrity of the raw data. The INFILE statement was used when reading in raw data.*/
LIBNAME hw2'O:\STAT511\Data';
DATA hw2.basketball_perm;
	INFILE 'O:\STAT511\Data\basketball.txt';
INPUT YEAR 1-4 Winning_School $ 6-24 Winning_Scoren 25-27 LOSING_SCHOOL $29-47 LOSING_SCORE 48-50;
RUN;
PROC PRINT DATA=hw2.basketball_perm;
RUN;
/*Question #2. Collect data from 5 people and enter it into a permanent SAS dataset named MYDATA. Used column input for all four 
variables. Run a PROC PRINT and PROC CONTENTS. Verified no information lost.*/
DATA hw2.MYDATA;
	INPUT NAME $ 1-15 COLOR_SHIRT $ 17-22 MONEY_POCKETS DOLLAR5. DATE_OF_QUESETION DATE8.;
DATALINES;
Adam Saqr       yellow $270 16SEP25
Sally Elmoghazy red    $100 16SEP25
Debra Dyer      red    $50 16SEP25
Haidi Aly       blue   $10 16SEP25
Mohamed Samir   white  $200 16SEP25
;
RUN;
PROC PRINT DATA=hw2.MYDATA;
RUN;
PROC CONTENTS DATA=hw2.MYDATA;
RUN;
/*Question #3. Using the SAS Import Wizard, import the Excel file 'baseballbattingstat.xlsx' as a permanent dataset named baseball. 
Working with big datasets easier to test input PROC CONTENTS rather than PROC PRINT.*/
PROC CONTENTS DATA=hw2.baseball;
RUN;
/*Question #3A Which team has has the most average (mean) home runs. Find and report this number for him.*/
PROC SORT DATA=hw2.baseball
OUT=hw2.baseball_sorted;
BY TM;
RUN;
PROC MEANS DATA=hw2.baseball_sorted;
	BY TM;
	VAR HR;
OUTPUT OUT=hw2.TEAM_AVG_HR MEAN=AVG_HR;
RUN;
PROC SORT DATA=hw2.TEAM_AVG_HR
	OUT=hw2.TEAM_MAX_HR;
	BY descending AVG_HR;
RUN;
PROC PRINT DATA=hw2.TEAM_MAX_HR;
	VAR TM AVG_HR;
	TITLE "Team with the Most Average Home Runs";
RUN;
TITLE;
/*Answer #3A The New York Yankees has had the most average home runs of 211.95652174 (~211.9565).*/
/*Question #4 Input the appliedstat2022 text file into SAS, using column input. Then use PROC PRINT
to make sure everything was input correctly. Use the variable names CourseNum, Semester, Professor, and Course.*/
DATA hw2.appliedstat_22_23;
	INFILE 'O:\STAT511\Data\AppliedStat2022and2023.txt';
INPUT COURSE_NUM $ 1-7 SEMESTER $ 9-19 PROFESSOR $ 21-30 COURSE $ 32-78;
RUN;
PROC PRINT DATA=hw2.appliedstat_22_23;
RUN;
/*Question #4A The Applied Statistics department wants to know how many graduate courses each professor taught. Help through PROC.*/
PROC FREQ DATA=hw2.appliedstat_22_23;
    TABLES PROFESSOR;
    TITLE "Number of Graduate Courses Taught per Professor";
RUN;
/*Question #4B The Applied Statistics department has decided they wanted this dataset to be sorted by course number instead of by semester.
Help through PROC.*/
TITLE;
PROC SORT DATA=hw2.appliedstat_22_23
	OUT=hw2.appliedstat_sorted;
	BY COURSE_NUM;
RUN;
PROC PRINT DATA=hw2.appliedstat_sorted;
RUN;
	




