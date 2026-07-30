*----------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                                  *
* PROGRAM:       Final.sas                                                   *
* DATE:          12/06/2025                                                  *
* PURPOSE:       Demonstrate understanding of course topics.                 *                                                                      
* DATA:          demog.sas7bdat, measures.sas7bdat, demog_sorted.sas7bdat    *
                 measures_sorted.sas7bdat ...                                *                                
*----------------------------------------------------------------------------*;
libname final 'O:\STAT511\Data';
*/1A) Are there any individuals in the dataset DEMOG that are not in the dataset MEASURES? Are there any individuals in the dataset MEASURES 
that are not in the dataset DEMOG? If so, list all of the ID numbers for any missing experiments.*/;
/*Answer:   Yes, the IDs 498 and 539 appear in DEMOG but not in MEASURES, and IDs 343 and 621 appear in MEASURES but not in DEMOG.*/;
ods listing;
ods graphics on;
proc sort data=final.demog out=demog_sorted;
    by id;
run;
proc sort data=final.measures out=measures_sorted;
    by id;
run;
data check_ids;
	length flag $20;
    merge demog_sorted(in=inD)
          measures_sorted(in=inM);
    by id;
    if inD and not inM then flag = "DEMOG only";
    else if inM and not inD then flag = "MEASURES only";
run;
proc print data=check_ids;
    where flag ne "";
    var id flag;
    title "IDs Missing from One Dataset";
run;
*/1B) Combine the two datasets above into a single temporary SAS dataset called HEART. Each observation in the combined data should contain
all of the variables mentioned above in the dataset description.*/;
title;
data heart;
    merge demog_sorted
          measures_sorted;
    by id;
run;
proc contents data=heart;
run;
*/2A) Create a new variable called CHOLRISK which categorizes the serum cholesterol variable into 5 categories of cholesterol risk as follows.
Dangerous if serum cholesterol is greater than or equal to 315.
Very High if the serum cholesterol is greater than or equal to 250 but less than 315.
High if the serum cholesterol is greater than or equal to 200 and less than 250. 
Borderline if the serum cholesterol is between 190 and 200 but does not include either 190 or 200.
Normal if the serum cholesterol is less than or equal to 190.*/;
data final.heart2;
    length CHOLRISK $12;
    set heart;

    if chol = . then CHOLRISK = "Missing";
    else if chol >= 315 then CHOLRISK = "Dangerous";
    else if chol >= 250 and chol < 315 then CHOLRISK = "Very High";
    else if chol >= 200 and chol < 250 then CHOLRISK = "High";
    else if chol > 190 and chol < 200 then CHOLRISK = "Borderline";
    else if chol <= 190 then CHOLRISK = "Normal";
run;
proc print data=final.heart2;
run;
*/3A) How many people are in the Very High cholesterol risk group and have a fixed thalassemia defect?*/;
*/Answer: There are 10 people in the Very High cholesterol risk group and have a fixed thalassemia defect.*/;
data final.q3a;
    set final.heart2;
    if cholrisk = "Very High" and thal = "fixed defect";
run;
proc freq data=final.q3a;
    tables thal;
run;
*/3B) Of those who have stage 2 heart disease, what percentage of them had Very High or Dangerous cholesterol risk?*/;
*/Answer: Among individuals with Stage 2 heart disease, 30.77% had Dangerous cholesterol risk and 69.23% had Very High cholesterol risk.*/;
data final.q3b;
    set final.heart2;
    if num = 2 and (cholrisk = "Very High" or cholrisk = "Dangerous");
run;
proc freq data=final.q3b;
    tables cholrisk;
run;
*/3C) What percentage of those who had Normal cholesterol risk were from Switzerland?*/;
*/Answer: Among individuals who had Normal cholesterol risk, 6.76% were from Switzerland.*/;
data final.q3c;
    set final.heart2;
    if cholrisk = "Normal";
run;
proc freq data=final.q3c;
    tables origin;
run;
*/4A) Which chest pain type had the highest median blood pressure?  Report the value.*/;
*/Answer: Typical angina had the highest median blood pressure, with a median value of 140mm Hg.*/;
proc means data=final.heart2 median;
    class cp;
    var trestbps;
run;
*/4B) Which ‘Chest Pain Type’ by ‘Resting Electrocardiograph’ combination had the 3rd highest variability 
in serum cholesterol? Report the combination and value.*/;
*/Answer: The combination with the third highest variability is asymptomatic with a normal resting electrocardiograph, 
with a standard deviation of 68.146.*/;
proc means data=final.heart2 std;
    class cp restecg;
    var chol;
    output out=chol_var(keep=cp restecg StdChol) std=StdChol;
run;
proc sort data=chol_var;
    by descending StdChol;
run;
proc print data=chol_var(obs=3);
run;
*/4C) What percentage of typical angina patients were female and had 0 major vessels colored by fluoroscopy?*/;
*/Answer: Among patients with typical angina, 12.5% were female and had zero major vessels colored by fluoroscopy*/;
data final.q4c;
    set final.heart2;
    if cp = "typical angina" and sex = "Female" and ca = 0;
run;
proc freq data=final.heart2;
    where cp = "typical angina";
    tables sex*ca;
run;
*/4D) Out of only male patients from Cleveland, create a dataset that consists of patients who had typical angina or had 
serum cholesterol greater than 230. How many observations are in your new dataset?*/;
*/Answer: *There were 125 observations in the new dataset of male Cleveland patients who either had typical angina or 
a serum cholesterol level greater than 230.*/;
data final.q4d;
    set final.heart2;
    if sex = "Male" and origin = "Cleveland" and 
       (cp = "typical angina" or chol > 230);
run;
proc contents data=final.q4d;
run;
*/5) You have been asked to create a new dataset that will be used for more in depth analysis of selected patients. Create a dataset called Q5 that
consists of a random sample of approximately 10% of all patients from Cleveland, approximately 15% of all Patients from Switzerland, and 
approximately 20% of all patients from Hungary.  This new dataset should contain the following variables only: ID, ORIGIN, and CP. Report 
how many patients from each place of origin were selected and comment on if this was surprising to you or not. 
NOTE: The random selection does not need to produce exactly 10%, 15%, 20% (depending on how you do your random selection). It can be approximately
those percentages.
NOTE2: You should answer this question using only language and functions that you have seen in this class. You will not receive credit 
if you use material from outside this class to answer this question.*/;
/*Answer: Cleveland had 30 patients, Hungary had 59, and Switzerland had 17. This wasn’t too surprising because the dataset is sorted 
by origin, so the way we picked every few observations ended up choosing more from the groups that appear earlier in the file and 
fewer from the ones that appear later.*/;
data Q5;
    set final.heart2;

    if origin = "Cleveland"   and mod(_N_,10) = 0 then output;
    else if origin = "Switzerland" and mod(_N_,7) = 0 then output;
    else if origin = "Hungary"     and mod(_N_,5) = 0 then output;

    keep id origin cp;
run;
proc freq data=Q5;
    tables origin;
run;
*/6) Your grade on this question will be based in part of the clarity of the presentation of the table, using proper formatting, titles, etc. 
and creating the table in the way that makes the most logical sense. 
Use PROC TABULATE. Create one table for part A and a separate table for PART B.  PLEASE SUBMIT THESE TABLES WITH THE EXAM. Use Proc 
Tabulate to create the following tables:
a.	What is the mean resting blood pressure and mean age for each origin by sex by (fasting blood sugar > 120) group?*/;
proc tabulate data=final.heart2;
    title "Mean Resting Blood Pressure and Mean Age by Origin, Sex, and FBS Group";
    class origin sex fbs;
    var trestbps age;

    table origin,
          sex*fbs*(trestbps age)*mean;
run;
*/b.	How many patients were there in each origin by exercise-induced angina by resting electrocardiogram combination?*/;
proc tabulate data=final.heart2;
    title "Number of Patients by Origin, Exercise-Induced Angina, and Resting ECG";
    class origin exang restecg;
    table origin,
          exang*restecg*n;
run;
*/7) Create a new temporary dataset called Q7 that consists of only female patients who have age, resting blood pressure, and
serum cholesterol all less than the respective 25th percentiles of those variables.  How many people are included in this dataset?*/;
*/Answer: There were no female patients whose age, resting blood pressure, and cholesterol were all below their 25th 
percentiles, so the Q7 dataset contained 0 people.*/;
title;
proc means data=final.heart2 noprint;
    var age trestbps chol;
    output out=quartiles p25=age25 bp25 chol25;
run;
data Q7;
    if _n_ = 1 then set quartiles;
    set final.heart2;

    if sex = "female" and
       age      < age25 and
       trestbps < bp25  and
       chol     < chol25;
run;
proc contents data=Q7;
run;
*/8A) Create a new dataset that contains both the highest resting blood pressure and lowest resting blood pressure for each origin.*/;
proc means data=final.heart2 noprint;
    class origin;
    var trestbps;
    output out=final.q8a
        min = LowBP
        max = HighBP;
run;
proc print data=final.q8a;
    title "Highest and Lowest Resting Blood Pressure for Each Origin";
run;
*/8B) Create a new dataset that contains both the oldest and youngest person for each sex by chest pain type combination.*/;
title;
proc sort data=final.heart2 out=heart_sort8b;
    by sex cp age;
run;
data final.q8b;
    set heart_sort8b;
    by sex cp;
    if first.cp or last.cp;
run;
proc print data=final.q8b;
    title "Oldest and Youngest Person for Each Sex by Chest Pain Type";
run;
*/8C) Combine these two datasets into one dataset called Q8 which only contains the variables mentioned above, as well as ID.
Upload this dataset or include it in your program. NOTE: You should answer this question without needing to look at the
values of any variables in the dataset.*/;
title;
proc sort data=final.q8a out=q8a_sorted;
    by origin;
run;
proc sort data=final.q8b out=q8b_sorted;
    by origin;
run;
data Q8;
    merge q8a_sorted q8b_sorted;
    by origin;
    keep id origin sex cp age LowBP HighBP;
run;
proc print data=Q8;
    title "Combined Q8 Dataset";
run;
*/9)	For this question, you are asked to create a new variable, then a new dataset.
a)  Create a new variable that will indicate the number of patients who were male with fasting blood sugar greater than 120 and who 
do NOT have exercise-induced angina. This variable should be called COUNT9.*/;
title;
data q9a;
    set final.heart2;

    if sex = "Male" and fbs = 1 and exang = 0 then COUNT9 = 1;
    else COUNT9 = 0;
run;
proc print data=q9a;
    title "Dataset Q9A with COUNT9 Variable";
run;
*/b)  Write code that will count the total number of patients who have the three attributes above for each value of chest pain type. 
Call this variable COUNT9B. The count should reset to 0 when you get to a chest pain type. Your final dataset should consist of one 
row of data for each chest pain type with the variables ID,  CP, SEX, FBS, EXANG and COUNT9 and COUNT9B. When you have completed this
task, do a PROC PRINT and submit this output in your program or upload the created dataset in D2L.*/;
title;
proc sort data=q9a(where=(cp ne "")) out=q9a_sorted;
    by cp;
run;
data q9b;
    set q9a_sorted;
    if cp = "" then delete;
    by cp;

    if first.cp then COUNT9B = 0;
    COUNT9B + COUNT9;

    if last.cp then output;
    keep id cp sex fbs exang COUNT9 COUNT9B;
run;
proc print data=q9b;
    title "Dataset Q9B";
run;
*/10) For question #10, you will be asked to produce graphs/figures. Please submit each graph/figure with your exam, and include in 
your log several sentences of interpretation of each graph/figure. Make sure to interpret each graph/figure with regards to the 
question posed. Make sure to use appropriate options and annotation to make the graph/figure as clear as possible. Your grade 
on this question will be based in large part of the clarity of the presentation of the graph, using proper formatting, titles, 
etc.  Attach this graph at the conclusion of your exam. Please make sure that the graph is in a format that can be viewed.

a)	For all four parts of this question, subset your data to only include patients from Switzerland.*/;
title;
data final.q10a;
    set final.heart2;
    if origin = "Switzerland";
run;
proc print data=final.q10a;
    title "Patients from Switzerland";
run;
*/b)	Using the dataset that you created in (A), use graphics to answer the question of whether there is a strong relationship 
between age and serum cholesterol. Is the relationship linear?*/;
*/ Answer: The scatterplot shows a weak relationship between age and serum cholesterol for patients from Switzerland. The points 
are widely scattered, and the regression line has only a slight downward slope. Overall, the relationship is not strong, and it
does not appear to be clearly linear.*/;
title;
proc sgplot data=final.q10a;
    title "Age vs. Serum Cholesterol for Patients from Switzerland";
    scatter x=age y=chol;
    reg x=age y=chol / lineattrs=(color=red);
run;
*/c)	For the dataset created in (A), show graphically the distribution of resting blood pressure.  Does it appear to be normally 
distributed?  If not, describe the shape of the distribution.*/;
*/ Answer: The distribution of resting blood pressure does not appear to be normally distributed. It is somewhat right-skewed, 
with most values falling between about 110 and 150 and a few higher values creating a longer tail. Overall, the shape is not 
symmetric and does not closely match the normal curve.*/;
title;
proc sgplot data=final.q10a;
    title "Distribution of Resting Blood Pressure for Patients from Switzerland";
    histogram trestbps;
    density trestbps / type=normal lineattrs=(color=red);
run;
*/d)	Using the dataset that you created in (A), use graphics to answer the following question: Does serum cholesterol seem to 
be similar across the five levels of predicted attribute target (measured by the variable NUM)?*/;
*/ Answer: The boxplot shows that cholesterol levels differ across the five predicted target groups. Some groups have higher 
median cholesterol and more variability, while others have lower and tighter ranges. Because the groups do not line up 
closely with one another, cholesterol does not appear to be similar across these categories.*/;
title;
proc sgplot data=final.q10a;
    title "Serum Cholesterol by Predicted Attribute Target (NUM) for Switzerland Patients";
    vbox chol / category=num;
run;
*/e)	Using the dataset that you created in (A), is the relationship between age and resting heart rate similar for the three 
types of resting electrocardiograph results?*/;
*/ Answer: The scatterplot shows that all three ECG groups follow a similar general pattern: older patients tend to 
have lower maximum heart rates. While the groups overlap quite a bit, some ECG categories show slightly more spread 
than others. Overall, the relationship between age and heart rate is mostly alike across the three groups.*/;
title;
proc sgplot data=final.q10a;
    title "Age vs. Maximum Heart Rate by Resting ECG Result (Switzerland Patients)";
    scatter x=age y=thalch / group=restecg;
run;


