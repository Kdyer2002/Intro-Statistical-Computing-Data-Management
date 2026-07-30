*---------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                                 *
* PROGRAM:       KaylaHomework5.sas                                         *
* DATE:          10/29/2025                                                 *
* PURPOSE:       Creating running totals, iterative loops, arrays           *                                                      
* DATA:          hw5.scores, scores_sorted, hw5.mean_by_student, scores_st  *
                 scores2, mean_by_student_q4, Q4, Q4_AGE, Q4_DAY            *                                    
*---------------------------------------------------------------------------*;
/* 1.) Read the following data into SAS in the format shown below.*/;
libname hw5'O:\STAT511\Data';
data hw5.scores;
	input Student $ Test Score;
	datalines;
Jane 1 70
Jane 2 75
Jane 3 73
Sally 1 86
Sally 2 98
Sally 3 74
Jim 1 88
Jim 2 93
Jim 3 95
Oscar 1 37
Oscar 2 65
Oscar 3 64
;
run;
proc print data=hw5.scores noobs;
run;
/* 2.) Use SAS to calculate the mean score for each student.*/;
proc sort data=hw5.scores out=scores_sorted;
	by Student;
run;
proc print data=scores_sorted noobs;
run;
data hw5.mean_by_student (keep=Student MeanScore);
	set scores_sorted;
	by Student;
	if first.Student then TotalScore=0;
	TotalScore + Score;
	if last.Student then do;
		MeanScore=TotalScore/3;
		output;
	end;
run;
proc print data=hw5.mean_by_student noobs;
run;
/* 3.) Using the appropriate statement incorporating an array, convert 
the scores so that they look like the following and save in a temporary SAS dataset
called 'scores2', which only includes the variables STUDENT, TEST1, TEST2, and TEST3:*/;
proc sort data=hw5.scores out=scores_st;
	by Student Test;
run;
data scores2 (keep=Student Test1 Test2 Test3);
	set scores_st;
	by student;
	retain test1-test2;
	array tests{3} test1-test3;
	if first.student then call missing (of test1-test3);
	tests{test}=score;
	if last.student then output;
run;
proc print data=scores2 noobs;
run;
/* 4.) Using this dataset, once again calculate the mean score for each student.*/;
data mean_by_student_q4 (keep=student MeanScore);
	set scores2;
	array Tests{3} Test1-Test3;
	TotalScore=0;
	Count=0;
	do i=1 to 3;
		TotalScore + Tests{i};
		if not missing(Tests{i}) then count +1;
	end;
	MeanScore=TotalScore/Count;
run;
proc print data=mean_by_student_q4 noobs;
run;
/* 5.) Read these data into a temporary SAS data set, called Q4.  Only BDATE 
should be stored as a numeric variable and should be given an appropriate date format.*/; 
data Q4;
	length ID $3 GENDER $1;
	input ID $ GENDER $ BDATE:date9.;
	format BDATE date9.;
datalines;
101 M 12jan1971
102 F 07aug1977
103 M 31oct1949
104 M 02feb1988
105 F 08mar1982
106 F 12jan2002
;
run;
proc print data=Q4 noobs;
run;
/* 6.) Create a new variable, called AGE, which represents each person's 
age (in days) as of  the due date of this homework.*/;
data Q4_AGE;
	set Q4;
	DUE= '29oct2025'd;
	AGE= DUE-BDATE;
	format BDATE DUE date9.;
run;
proc print data=Q4_AGE noobs;
	var ID GENDER BDATE AGE;
run;
/* 7.) Create a variable called BDAY_DAY that tells you the day of 
the week that each of the six people were born on.*/;
data Q4_DAY;
	set Q4_AGE;
	WEEKDAY_NUM= WEEKDAY(BDATE);
	length BDAY_DAY $9;
	select (weekday_num);
		when (1) BDAY_DAY= 'Sunday';
		when (2) BDAY_DAY= 'Monday';
		when (3) BDAY_DAY= 'Tuesday';
		when (4) BDAY_DAY= 'Wednesday';
		when (5) BDAY_DAY= 'Thursday';
		when (6) BDAY_DAY= 'Friday';
		when (7) BDAY_DAY= 'Saturday';
		otherwise BDAY_DAY= 'Unknown';
	end;
	format BDATE date9.;
run;
proc print data=Q4_DAY noobs;
	var ID GENDER BDATE BDAY_DAY;
run;
/* 8.) After you have completed Tasks 5-7, run PROC CONTENTS 
and PROC PRINT to make sure that everything worked as planned.*/;
proc contents data=Q4_DAY;
run;
proc print data=Q4_DAY noobs;
run;




*----------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                                  *
* PROGRAM:       KaylaHomework5A.sas                                         *
* DATE:          10/29/2025                                                  *
* PURPOSE:       Combining SAS datasets using Concatenating, Interleaving,   * 
                 Merging, Updating                                           *                                                      
* DATA:          hw5a.SBPFU, hw5a.DBPFU, hw5a.VISIT1, SBPFU_sorted,          *
                 DBPFU_sorted, VISIT1_sorted, bp_all, final_2a, final_sorted *                      *                                    
*---------------------------------------------------------------------------*;
libname hw5a'O:\STAT511\Data';
/* 1A) I cannot enter the table in the program , however I constructed a table
with 12 rows plus an extra row for the variable names and 6 columns. The table
I constructed does represent the findings in 2A. This is after creating the code
and returning to table to analyze.*/;
data hw5a.SBPFU;
	input ID TIME SBP;
	datalines;
1 4 132
1 5 130
1 6 130
2 4 110
2 5 112
3 5 110
4 4 120
4 5 110
4 6 120
;
run;
proc print data=hw5a.SBPFU;
run;
data hw5a.DBPFU;
    input ID TIME DBP;
    datalines;
1 4 83
1 6 80
2 4 68
2 6 60
3 4 82
3 5 80
3 6 80
4 5 90
4 6 86
;
run;
proc print data=hw5a.DBPFU;
run;
data hw5a.VISIT1;
    input ID SEX $ WT;
    datalines;
1 M 180
2 F 110
3 M 186
4 F 144
5 F 151
;
run;
proc print data=hw5a.VISIT1;
run;
/* 2A.) I sorted each dataset, merged the bloodpressure datasets and computed another 
merge step to include the demographics in the table.*/;
/* Sort each dataset.*/;
proc sort data=hw5a.SBPFU out=SBPFU_sorted;
	by ID TIME;
run;
proc sort data=hw5a.DBPFU out=DBPFU_sorted;
	by ID TIME;
run;
proc sort data=hw5a.VISIT1 out=VISIT1_sorted;
	by ID;
run;
/* Merge SBPFU and DBPFU by ID and TIME */;
data bp_all;
	merge SBPFU_sorted(in=a)DBPFU_sorted(in=b);
	by ID TIME;
	if a or b;
run;
/* Include the demographics dataset.*/;
data final_2a;
	merge bp_all(in=x) VISIT1_sorted(in=y);
	by ID;
	if x;
run;
proc sort data=final_2a out=final_sorted;
	by ID TIME;
run;
proc print data=final_sorted noobs;
run;






