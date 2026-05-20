/* Step 11: Create Final Subject Profile Dataset */

libname final "/home/u64502235/FinalProject";


/* 1. Get Baseline lab results from wide lab dataset */
data baseline_lab;
    set final.lb_wide;
    where VISIT = "Baseline";

    keep USUBJID Hemoglobin WBC Platelets;

    rename
        Hemoglobin = BASE_Hemoglobin
        WBC        = BASE_WBC
        Platelets  = BASE_Platelets;
run;


/* 2. Get Week 8 lab results from wide lab dataset */
data week8_lab;
    set final.lb_wide;
    where VISIT = "Week 8";

    keep USUBJID Hemoglobin WBC Platelets;

    rename
        Hemoglobin = WK8_Hemoglobin
        WBC        = WK8_WBC
        Platelets  = WK8_Platelets;
run;


/* 3. Prepare Hemoglobin shift only for subject profile */
data hgb_shift;
    set final.lb_shift;
    where LBTEST = "Hemoglobin";

    keep USUBJID SHIFT;

    rename SHIFT = HGB_SHIFT;
run;


/* 4. Sort datasets before merging */
proc sort data=final.adsl out=adsl_sorted;
    by USUBJID;
run;

proc sort data=baseline_lab;
    by USUBJID;
run;

proc sort data=week8_lab;
    by USUBJID;
run;

proc sort data=hgb_shift;
    by USUBJID;
run;


/* 5. Create Subject Profile dataset */
data final.subject_profile;
    merge adsl_sorted(in=a)
          baseline_lab
          week8_lab
          hgb_shift;
    by USUBJID;

    if a;

    label
        BASE_Hemoglobin = "Baseline Hemoglobin"
        BASE_WBC        = "Baseline WBC"
        BASE_Platelets  = "Baseline Platelets"
        WK8_Hemoglobin  = "Week 8 Hemoglobin"
        WK8_WBC         = "Week 8 WBC"
        WK8_Platelets   = "Week 8 Platelets"
        HGB_SHIFT       = "Hemoglobin Shift from Baseline to Week 8";
run;


/* 6. Print first 30 records */
proc print data=final.subject_profile(obs=30) label;
    title "Final Subject Profile Dataset - First 30 Records";
run;


/* 7. Check number of records */
proc sql;
    select count(*) as Number_of_Subject_Profile_Records
    from final.subject_profile;
quit;


/* 8. Summary of subject profile */
proc freq data=final.subject_profile;
    tables TRTGRP*AEFL TRTGRP*CMFL TRTGRP*HGB_SHIFT / norow nocol nopercent;
    title "Subject Profile Frequency Summary";
run;


/* 9. Numeric summary */
proc means data=final.subject_profile mean min max std;
    class TRTGRP;
    var AGE BMI AE_COUNT CM_COUNT BASE_Hemoglobin WK8_Hemoglobin;
    title "Subject Profile Numeric Summary by Treatment Group";
run;