*---------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                                 *
* PROGRAM:       KaylaHomework6.sas                                         *
* DATE:          11/4/2025                                                  *
* PURPOSE:       Learning about SAS Macro language                          *                                                          
* DATA:          clout.sas7bdat, auction.sas7bdat, cereal.sas7bdat          *                                
*---------------------------------------------------------------------------*;
libname HW6'O:\STAT511\Data';
*/ We will use 3 SAS datasets: "clot.sas7bdat", "auction.sas7bdat" (Homework 4), 
and "cereal.sas7bdat" (LAB 3 and Homework 3).  

On this homework, you will be asked to create a macro, named FOURPROCS that gives 
users the choice of using either PRINT, FREQ, UNIVARIATE, or PLOT.  Each procedure 
will utilize 2 variables. Your macro variables will be:

Action= the name of the SAS procedure that you wish to use. 
libname= the name of the SAS library where your dataset is stored.
DSN= the name of your SAS dataset.
Var1= the name of your 1st variable 
Var2= the name of your 2nd variable

You will also be required to use SAS automatic macro variables to put in the time and date in a title for each output.

You will want to set up your macro to do the following:
In PROC FREQ, do a simple contingency table.
In PROC PLOT, do a plot of Y*X
In PROC UNIVARIATE, look at statistics for 2 continuous variables.
In PROC PRINT, print out the first 10 observations in the dataset for the two specified variables.

IMPORTANT: MAKE SURE THAT YOUR ENTRY FOR ACTION IN YOUR MACRO MATCHES IN CASE (ALL CAPS) TO THE MACRO ITSELF.*/;

%macro FOURPROCS(action=, libname=, dsn=, var1=, var2=);
    title "&action on &libname..&dsn  (&sysdate9 &systime)";

    %if &action = PRINT %then %do;
        proc print data=&libname..&dsn (obs=10);
            var &var1 &var2;
        run;
    %end;
    %else %if &action = FREQ %then %do;
        proc freq data=&libname..&dsn;
            tables &var1 * &var2;
        run;
    %end;
    %else %if &action = UNIVARIATE %then %do;
        proc univariate data=&libname..&dsn;
            var &var1 &var2;
        run;
    %end;
    %else %if &action = PLOT %then %do;
        proc plot data=&libname..&dsn;
            plot &var1 * &var2;
        run;
    %end;
    %else %do;
        %put ERROR: ACTION must be PRINT, FREQ, UNIVARIATE, or PLOT.;
    %end;
	title;
%mend FOURPROCS;
/* 1. Use PROC PLOT to plot CATTLE by HOGS in the AUCTION dataset.*/;
%FOURPROCS(action=PLOT,       libname=HW6, dsn=AUCTION, var1=CATTLE,   var2=HOGS);
/* 2. Use PROC UNIVARIATE to find the mean, median, mode, variance, and range 
for the variables CARBO and SUGARS in the CEREAL dataset.*/;
%FOURPROCS(action=UNIVARIATE, libname=HW6, dsn=CEREAL,  var1=CARBO,    var2=SUGARS);
/* 3. Use PROC FREQ to produce a contingency table crossing the variable PUMP 
by APROTININ in the CLOT dataset.*/;
%FOURPROCS(action=FREQ,       libname=HW6, dsn=CLOT,    var1=PUMP,     var2=APROTININ);
/* 4. Use PROC PRINT to produce output with CALORIES and TYPE in the 
CEREAL dataset.*/;
%FOURPROCS(action=PRINT,      libname=HW6, dsn=CEREAL,  var1=CALORIES, var2=TYPE);
/* 5. Use PROC UNIVARIATE to look at descriptive statistics for HOGS 
and SHEEP in the AUCTION dataset.*/;
%FOURPROCS(action=UNIVARIATE, libname=HW6, dsn=AUCTION, var1=HOGS,     var2=SHEEP);
