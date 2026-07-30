*--------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                          *
* PROGRAM:       KaylaHomework1.sas                                  *
* DATE:          09/10/2025                                          *
* PURPOSE:       Creating and storing datasets                       *
* DATA:          Raw data including 10 observations and 7 variables  *
*--------------------------------------------------------------------*;

options nodate pageno=1;
/* Question 1: Create a permanent SAS dataset useing guidelines*/
LIBNAME hw1'O:\STAT511\Week2hw';
DATA hw1.AGE_people;
	INPUT FNAME $ GENDER $ OCCUPATION $ AGE FAVORITECOLOR $ MARITALSTATUS $;
	AGE_EST = AGE + 0.5;/* Question 2: Create new variable AGE_EST that adds (0.5) to each person's age*/

DATALINES;
Debra         Female   Administration   45   Red       Married
Kayla         Female   Student          26   Purple    Single
Isabella      Female   Student          20   Blue      Single
Ariana        Female   Singer           32   Pink      Divorced
Yesenia       Female   Student          24   Pink      Single
Jerome        Male     Cybersecurity    48   Grey      Married
Ryan          Male     Student          18   Blue      Single
Adam          Male     Student          22   Yellow    Single
Dylan         Male     Anaylst          23   Orange    Single
Aidan         Male     Maintenance      19   Green     Single
;
RUN;
/*Question 3: Print the dataset to the output window*/
PROC PRINT DATA=hw1.AGE_people;
RUN;
/*Question 4: Use procedure to see a list of variables, their lengths, and types(character or numeric)*/
PROC CONTENTS DATA=hw1.AGE_people;
RUN;
/*Question 5: The mean age of people in my dataset was 27.7000000.*/
PROC MEANS DATA=hw1.AGE_people;
VAR AGE;
RUN;
/*Question 6: The mean age of males is 26.0000000 and the mean age of females is 29.4000000 in my dataset.*/
PROC MEANS DATA=hw1.AGE_people;
BY GENDER;
VAR AGE;
RUN;
/*Question 8:
	A) Yes
	B) QUIZ
	C) There are 4 variables in the dataset. QUESTION ANSWER DIFFICULTY SCALE
	D) The code creates a temporary dataset. The dataset name written with no LIBNAME 
		statement so by defalut SAS stores it in the WORK library.
	E) The names from 1,2,5 and 6 are valid names for the first variable.
		1)Valid
		2)Valid
		3)Not valid, cannot start with a number.
		4)Not Valid, cannot include special characters,*,other than underscores.
		5)Valid
		6)Valid
	F) The $ symbol in an INPUT statement is used to define character variables. This code 
		only includes numeric variables, therefore the $ symbol is not neccessary.*/

/*Question 9:Create 2 librefs. One referencing a folder in my OneDrive, and the other referencing 
a folder on my Apporto desktop. Name the librefs onedrive and local.*/

LIBNAME onedrive'O:\STAT511\Week2 HW1';

LIBNAME local'\\apporto.com\dfs\WCUPA\Users\3022325_wcupa\Desktop\Week2HW1';


DATA QUESTION2;
	INPUT QUESTION ANSWERR $ AMOUNTCORRECT CALCULATOR_ALLOWED $;
	DATALINES;
1 A 22 YES
2 B 19 YES
3 C 20 YES
4 D 12 NO
5 E 09 NO
6 F 11 NO
;
RUN;
PROC PRINT DATA=QUESTION2;
RUN;
/*Question 10:
	A) Yes, there aree errors in the data step given.
	B) No, because the longest character lengths are in the variable CALCULATOR_ALLOWED do not 
	exceed a length of 3.With a character length of 3 for value YES and only character length of 2 for 
	value NO.
	C) QUESTION is a variable.
	D) Observation 2, the second roww in the dataset 2 B 19 YES.
	E) A data value is 19, the AMOUNTCORRECT value in the second row.
	F) A temporary dataset, due to no LIBNAME statement.
	G) The dataset is stored in the WORK SAS data library.
	H) The dataset would be gone after SAS closes and running PROC PRINT will error.8/

/*Question 11: Assume that 25 students answer each question. Using this information, create a new 
variable called Percent_Correct that gives the percentage of the class that got the question right*/

DATA QUESTION2;
	INPUT QUESTION ANSWERR $ AMOUNTCORRECT CALCULATOR_ALLOWED $;
	Percent_Correct = (AMOUNTCORRECT / 25) * 100;
	DATALINES;
1 A 22 YES
2 B 19 YES
3 C 20 YES
4 D 12 NO
5 E 09 NO
6 F 11 NO
;
RUN;
PROC PRINT DATA=QUESTION2;
RUN;
