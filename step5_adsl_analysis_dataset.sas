/* Step 5: Create ADSL Analysis Dataset */

libname final "/home/u64502235/FinalProject";


/* 1. Get Baseline Vital Signs only */
data baseline_vs;
    set final.vs;
    where VISIT = "Baseline";

    keep USUBJID HEIGHT WEIGHT BMI TEMP;
run;


/* 2. Count number of adverse events per patient */
proc sql;
    create table ae_count as
    select 
        USUBJID,
        count(*) as AE_COUNT
    from final.ae
    group by USUBJID;
quit;


/* 3. Sort datasets before merging */
proc sort data=final.dm out=dm_sorted;
    by USUBJID;
run;

proc sort data=baseline_vs;
    by USUBJID;
run;

proc sort data=ae_count;
    by USUBJID;
run;


/* 4. Merge demographics, baseline vital signs, and AE count */
data final.adsl;
    merge dm_sorted(in=a)
          baseline_vs
          ae_count;
    by USUBJID;

    if a;

    if AE_COUNT = . then AE_COUNT = 0;

    /* Age group */
    length AGEGRP $15 BMICAT $20 AEFL $1;

    if AGE < 40 then AGEGRP = "<40";
    else if AGE < 60 then AGEGRP = "40-59";
    else AGEGRP = ">=60";

    /* BMI category */
    if BMI < 18.5 then BMICAT = "Underweight";
    else if BMI < 25 then BMICAT = "Normal";
    else if BMI < 30 then BMICAT = "Overweight";
    else BMICAT = "Obese";

    /* AE flag */
    if AE_COUNT > 0 then AEFL = "Y";
    else AEFL = "N";

    label
        AGEGRP   = "Age Group"
        BMICAT   = "BMI Category"
        AE_COUNT = "Number of Adverse Events"
        AEFL     = "Adverse Event Flag";

run;


/* 5. Print ADSL dataset */
proc print data=final.adsl label;
    title "ADSL Analysis Dataset";
run;


/* 6. Check number of records */
proc sql;
    select count(*) as Number_of_ADSL_Records
    from final.adsl;
quit;


/* 7. Frequency tables */
proc freq data=final.adsl;
    tables TRTGRP*SEX TRTGRP*AGEGRP TRTGRP*BMICAT TRTGRP*AEFL / norow nocol nopercent;
    title "ADSL Frequency Tables by Treatment Group";
run;


/* 8. Summary statistics by treatment group */
proc means data=final.adsl mean min max std;
    class TRTGRP;
    var AGE HEIGHT WEIGHT BMI AE_COUNT;
    title "ADSL Summary Statistics by Treatment Group";
run;