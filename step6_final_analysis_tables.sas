/* Step 6: Final Analysis Tables */

libname final "/home/u64502235/FinalProject";


/* Table 1: Demographics summary */
proc freq data=final.adsl;
    tables TRTGRP*SEX TRTGRP*AGEGRP COUNTRY*TRTGRP / norow nocol nopercent;
    title "Table 1: Demographics Summary by Treatment Group";
run;

proc means data=final.adsl mean std min max;
    class TRTGRP;
    var AGE;
    title "Table 1: Age Summary by Treatment Group";
run;


/* Table 2: BMI category by treatment group */
proc freq data=final.adsl;
    tables TRTGRP*BMICAT / norow nocol nopercent;
    title "Table 2: BMI Category by Treatment Group";
run;

proc means data=final.adsl mean std min max;
    class TRTGRP;
    var BMI HEIGHT WEIGHT;
    title "Table 2: Baseline Vital Signs Summary by Treatment Group";
run;


/* Table 3: Adverse events by treatment group */
proc freq data=final.adsl;
    tables TRTGRP*AEFL / norow nocol nopercent;
    title "Table 3: Subjects with Adverse Events by Treatment Group";
run;

proc means data=final.adsl mean std min max;
    class TRTGRP;
    var AE_COUNT;
    title "Table 3: Number of Adverse Events by Treatment Group";
run;


/* Table 4: Merge LB with DM to get treatment group for lab analysis */
proc sort data=final.lb out=lb_sorted;
    by USUBJID;
run;

proc sort data=final.dm out=dm_keep;
    by USUBJID;
run;

data lb_analysis;
    merge lb_sorted(in=a)
          dm_keep(keep=USUBJID TRTGRP);
    by USUBJID;
    if a;
run;


/* Lab result categories by treatment group and test */
proc freq data=lb_analysis;
    tables TRTGRP*LBTEST*LBSTRESC / norow nocol nopercent;
    title "Table 4: Laboratory Result Categories by Treatment Group";
run;


/* Lab numeric summary */
proc means data=lb_analysis mean std min max;
    class TRTGRP LBTEST;
    var LBORRES;
    title "Table 4: Laboratory Numeric Results Summary";
run;


/* Table 5: Vital signs by visit and treatment group */
proc sort data=final.vs out=vs_sorted;
    by USUBJID;
run;

data vs_analysis;
    merge vs_sorted(in=a)
          dm_keep(keep=USUBJID TRTGRP);
    by USUBJID;
    if a;
run;

proc means data=vs_analysis mean std min max;
    class TRTGRP VISIT;
    var HEIGHT WEIGHT TEMP BMI;
    title "Table 5: Vital Signs Summary by Treatment Group and Visit";
run;


/* Optional: Save analysis datasets */
data final.lb_analysis;
    set lb_analysis;
run;

data final.vs_analysis;
    set vs_analysis;
run;