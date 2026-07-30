*------------------------------------------------------------------------*
* PROGRAMMER:    Kayla Dyer                                              *
* PROGRAM:       KaylaHomework3.sas                                      *
* DATE:          09/22/2025                                              *
* PURPOSE:       Using SAS character functions, numeric functions and    *
*                creating new variables.                                 *	                                                             *
* DATA:          cereal.sas, cereal_sorted.sas, cereal_sorted2.sas       *
*                fat_carb.sas, fat_carb_sorted.sas                       *                                                   *
*------------------------------------------------------------------------*;
libname hw3'O:\STAT511\Data';
proc contents data=hw3.cereal;
run;
proc print data=hw3.cereal;
run;
/*a) The number of cereals considered low in sodium is 20.*/
proc freq data=hw3.cereal;
	tables lowsod;
run;
/*b) The proportion of cereals that are high in sodium is %74.03.*/
proc freq data=hw3.cereal;
	tables lowsod;
run;
/*c) The proportion of cereals that are low in sodium and low in fat is %20.78.*/
proc freq data=hw3.cereal;
	tables lowsod*lowfat;
run;
/*d) The number of cereals that are low in sodium and low in calories is 13.*/
proc freq data=hw3.cereal;
	tables lowsod*lowcal;
run;
/*e) There is 2g per serving of protien and 0g per serving of fiber in Lucky Charms.*/
proc print data=hw3.cereal(firstobs=69 obs=69 keep=name protein fiber);
run;
/*f) The mean amount of fiber in all of the cereals in the dataset is 2.1519481g per serving.*/
proc means data=hw3.cereal mean;
    var fiber;
run;
/*g) The mean amount of calories in all of the cereals in the dataset is 106.8831169 Calories per serving. */
proc means data=hw3.cereal mean;
    var calories;
run;
/*h) The mean amount of fiber in the low fat cereals is 2.1315789g per serving versus in the non-low fat cereals it is 2.2100000g per serving.*/
proc means data=hw3.cereal mean;
    class lowfat;
    var fiber;
run;
/*i) The 3 cereals that are highest in fiber are All-Bran with Extra Fiber , 100% Bran and All-Bran.*/
proc sort data=hw3.cereal out=hw3.cereal_sorted;
    by descending fiber;
run;
proc print data=hw3.cereal_sorted (firstobs=1 obs=3);
    var name fiber;
run;
/*j) The 3 cereals that are lowest in calories are All-Bran with Extra Fiber , Puffed Wheat and Puffed Rice.*/
proc sort data=hw3.cereal out=hw3.cereal_sorted2;
    by calories;
run;
proc print data=hw3.cereal_sorted2 (firstobs=1 obs=3);
    var name calories;
run;
/*k) The mean fiber (2.1519481) and median fiber (2.0000000), as well as the mean calories (106.8831169) and 
median calories (110.0000000), are very close. This shows there are no strong outliers, so the results don’t change when using medians instead of means.*/
proc means data=hw3.cereal mean median;
    var fiber;
run;

proc means data=hw3.cereal mean median;
    var calories;
run;
/*l) Create SAS dataset called 'FAT_CARB' that contains only the cereal name and the variables FAT and CARBO. In this 
permanent dataset, create a new variable called RATIO_FC, which is the ratio of fat to carbohydrates multiplied by 100.*/
data hw3.fat_carb;
    set hw3.cereal(keep=name fat carbo);
    ratio_fc = (fat/carbo)*100;
run;
/* Utilized proc print to verify the SAS dataset was created correctly.*/
proc print data=hw3.fat_carb;
run;
/*m) The 3 cereals that have the highest ratio of fat-to-carbohydrates (ratio_fc) are 100% Natural Bran at 62.5000%, then Cracklin' Oat Bran at 30.0000% 
and Great Grains Pecan at 23.0769%. This makes sense because these cereals contain nuts or bran which have more fat relative to 
carbohydrates. The other sugar-heavy plain cereals mostly do not contain nuts or bran, therefore most fat is removed. Since the ratio is 
fat-to-carbohydrate and the top 3 cereals contain more fats this makes sense with the results given.*/
proc sort data=hw3.fat_carb out=hw3.fat_carb_sorted;
	by descending ratio_fc;
run;
proc print data=hw3.fat_carb_sorted (firstobs=1 obs=3);
run;






