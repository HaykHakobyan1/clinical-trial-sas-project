/* Step 8: Laboratory Shift Table */
/* Compare Baseline result category with Week 8 result category */

libname final "/home/u64502235/FinalProject";


/* 1. Keep only Baseline lab results */
data lb_base;
    set final.lb;
    where VISIT = "Baseline";

    BASECAT = LBSTRESC;

    keep USUBJID LBTEST BASECAT;
run;


/* 2. Keep only Week 8 lab results */
data lb_week8;
    set final.lb;
    where VISIT = "Week 8";

    WEEK8CAT = LBSTRESC;

    keep USUBJID LBTEST WEEK8CAT;
run;


/* 3. Sort before merging */
proc sort data=lb_base;
    by USUBJID LBTEST;
run;

proc sort data=lb_week8;
    by USUBJID LBTEST;
run;


/* 4. Merge Baseline and Week 8 categories */
data final.lb_shift;
    merge lb_base(in=a)
          lb_week8(in=b);
    by USUBJID LBTEST;

    if a and b;

    length SHIFT $30;

 	SHIFT = catx(" to ", BASECAT, WEEK8CAT);

    label
        BASECAT  = "Baseline Result Category"
        WEEK8CAT = "Week 8 Result Category"
        SHIFT    = "Laboratory Shift";
run;


/* 5. Print first 30 records */
proc print data=final.lb_shift(obs=30) label;
    title "Laboratory Shift Dataset - Baseline to Week 8";
run;


/* 6. Check number of records */
proc sql;
    select count(*) as Number_of_Shift_Records
    from final.lb_shift;
quit;


/* 7. Shift table by laboratory test */
proc freq data=final.lb_shift;
    tables LBTEST*BASECAT*WEEK8CAT / norow nocol nopercent;
    title "Laboratory Shift Table: Baseline to Week 8";
run;


/* 8. Simple shift frequency */
proc freq data=final.lb_shift;
    tables LBTEST*SHIFT / norow nocol nopercent;
    title "Laboratory Shift Frequency by Test";
run;