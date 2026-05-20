/* Step 9: Transpose Laboratory Data */
/* Convert lab results from long format to wide format */

libname final "/home/u64502235/FinalProject";


/* 1. Sort laboratory data before transposition */
proc sort data=final.lb out=lb_for_transpose;
    by USUBJID VISITNUM VISIT LBDTC;
run;


/* 2. Transpose numeric lab results */
/* _NAME_ and _LABEL_ are removed to keep the output clean */
proc transpose data=lb_for_transpose
    out=final.lb_wide(drop=_NAME_ _LABEL_)
    prefix=LAB_;
    by USUBJID VISITNUM VISIT LBDTC;
    id LBTEST;
    var LBORRES;
run;


/* 3. Rename variables for cleaner names */
data final.lb_wide;
    set final.lb_wide;

    rename
        LAB_Hemoglobin = Hemoglobin
        LAB_WBC        = WBC
        LAB_Platelets  = Platelets;

    label
        LAB_Hemoglobin = "Hemoglobin Result"
        LAB_WBC        = "WBC Result"
        LAB_Platelets  = "Platelets Result";
run;


/* 4. Print first 30 records */
proc print data=final.lb_wide(obs=30) label;
    title "Transposed Laboratory Dataset - Wide Format";
run;


/* 5. Check number of records */
proc sql;
    select count(*) as Number_of_Wide_Lab_Records
    from final.lb_wide;
quit;


/* 6. Summary of transposed laboratory variables */
proc means data=final.lb_wide mean min max std;
    var Hemoglobin WBC Platelets;
    title "Summary of Transposed Laboratory Results";
run;