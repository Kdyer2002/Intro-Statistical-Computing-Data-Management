*----------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                                  *
* PROGRAM:       KaylaHomework8.sas                                          *
* DATE:          12/03/2025                                                  *
* PURPOSE:       Understanding proc report. Create custom reports and        *
                 calculate columns. Understanding the Output Delivery System *                                                                      
* DATA:          faculty.sas7bdat                                            *                                
*---------------------------------------------------------------------------*;
libname HW8 'O:\STAT511\Data';
data faculty;
    set HW8.faculty;
run;
proc univariate data=faculty noprint;
    var SAVG;
    output out=quartiles pctlpts=25 50 75 pctlpre=P_;
run;
data faculty;
    if _n_ = 1 then set quartiles;
    set faculty;
    length SCLASS $8;
    if SAVG = . then do; 
        SCLASS  = 'MISSING'; 
        SCLASSN = 5; 
    end;
    else if SAVG < P_25 then do; 
        SCLASS  = 'LOWEST'; 
        SCLASSN = 1; 
    end;
    else if SAVG < P_50 then do; 
        SCLASS  = 'LOW'; 
        SCLASSN = 2; 
    end;
    else if SAVG < P_75 then do; 
        SCLASS  = 'HIGH'; 
        SCLASSN = 3; 
    end;
    else do; 
        SCLASS  = 'HIGHEST'; 
        SCLASSN = 4; 
    end;

    AvgSalary = SAVG * 100;
    AvgComp   = CAVG * 100;
run;

proc sort data=faculty;
    by State descending SCLASSN NAME;
run;

ods rtf file="O:\STAT511\Data\FAC_SAL.rtf" style=journal;

proc report data=faculty nowindows headline headskip split='@' missing;
    column State SCLASS NAME AvgSalary AvgComp NPRO NAOP NAIP;

    define State     / group width=5  'State';
    define SCLASS    / group order=data width=16 "Salary@distribution@'quartile'";
    define NAME      / width=30 'School';
    define AvgSalary / width=10 'Average@salary';
    define AvgComp   / width=14 'Average@compensation';
    define NPRO      / width=12 'Number@of full@professors';
    define NAOP      / width=14 'Number@of associate@professors';
    define NAIP      / width=14 'Number@of assistant@professors';

    break after State / skip;

    title 'All salary and compensation figures';
run;

ods rtf close;



