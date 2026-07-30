*---------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                                 *
* PROGRAM:       KaylaHomework7.sas                                         *
* DATE:          11/19/2025                                                 *
* PURPOSE:       Creating summary tables with proc tabulate.                *                                                          
* DATA:          clot.sas7bdat                                              *                                
*---------------------------------------------------------------------------*;
libname HW7 'O:\STAT511\Data';
*/1. Use PROC FORMAT (see lab#10) to change pump from a numeric 0/1 variable to a character OFF/ON 
variable.*/;
proc format;
    value pumpfmt
        0 = "OFF"
        1 = "ON";
run;
/*2. For the rest of this assignment, we are going to use PROC TABULATE to create several Tables.
Each table will include either of the CLASS variables of interest (PUMP and APROTONIN) and one of
continuous/analysis variables of interest (CHEM1 and CHEM2). To do this, you will write a macro
called I_LOVE_TABULATING containing the following macro variables:

libname= the name of the SAS library where your dataset is stored.
DSN= the name of your SAS dataset.
classvar= the name of your class variable
contvar= the name of your continuous/analysis variable
tablenum= the number of your table to be used in the title of the table

You will also need to use SAS automatic macro
variables to put in the time and date in your table title.The macro will allow a user to plug
in the 2 variables of interest for any two-level dataset name. Note that your title to appear
on the table should incorporate this information as well. If you entered PUMP as your class 
variable and CHEM1 as your analysis variable, your table should look like the following.
Every other table should look the same in structure, just with different macro variables.*/
%macro I_LOVE_TABULATING(libname=, DSN=, classvar=, contvar=, tablenum=);

    proc tabulate data=&libname..&dsn. format=6.2 noseps;
        class &classvar. / missing;
        var &contvar.;
        title "TABLE&tablenum.. TABLE of &classvar. by &contvar. Produced on &sysdate9 at &systime";
        table &classvar.,
              &contvar.*(N Mean);
        format pump pumpfmt.;
    run;

    title;
%mend I_LOVE_TABULATING;
*/3.Run the macro for all other class variable/analysis variable combinations.*/;
%I_LOVE_TABULATING(libname=HW7, DSN=clot, classvar=pump, contvar=chem1, tablenum=1);

%I_LOVE_TABULATING(libname=HW7, DSN=clot, classvar=pump, contvar=chem2, tablenum=2);

%I_LOVE_TABULATING(libname=HW7, DSN=clot, classvar=Aprotinin, contvar=chem1, tablenum=3);

%I_LOVE_TABULATING(libname=HW7, DSN=clot, classvar=Aprotinin, contvar=chem2, tablenum=4);




