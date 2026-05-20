/* Step 10: Add Concomitant Medication Count to ADSL */

libname final "/home/u64502235/FinalProject";


/* 1. Count number of medications per subject */
proc sql;
    create table cm_count as
    select 
        USUBJID,
        count(*) as CM_COUNT
    from final.cm
    group by USUBJID;
quit;


/* 2. Sort datasets before merging */
proc sort data=final.adsl out=adsl_sorted;
    by USUBJID;
run;

proc sort data=cm_count;
    by USUBJID;
run;


/* 3. Merge CM count into ADSL */
data final.adsl;
    merge adsl_sorted(in=a)
          cm_count;
    by USUBJID;

    if a;

    if CM_COUNT = . then CM_COUNT = 0;

    length CMFL $1;

    if CM_COUNT > 0 then CMFL = "Y";
    else CMFL = "N";

    label
        CM_COUNT = "Number of Concomitant Medications"
        CMFL     = "Concomitant Medication Flag";
run;


/* 4. Print updated ADSL */
proc print data=final.adsl(obs=30) label;
    title "Updated ADSL Dataset with Medication Count";
run;


/* 5. Check medication flag by treatment group */
proc freq data=final.adsl;
    tables TRTGRP*CMFL / norow nocol nopercent;
    title "Concomitant Medication Use by Treatment Group";
run;


/* 6. Summary of AE and CM counts by treatment group */
proc means data=final.adsl mean min max std;
    class TRTGRP;
    var AE_COUNT CM_COUNT;
    title "AE and CM Count Summary by Treatment Group";
run;