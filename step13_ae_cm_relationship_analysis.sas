/* Step 13: Relationship Between Adverse Events and Concomitant Medication Use */

libname final "/home/u64502235/FinalProject";


/* 1. Overall relationship between AE flag and CM flag */
proc freq data=final.subject_profile;
    tables AEFL*CMFL / norow nocol nopercent;
    title "Relationship Between Adverse Events and Concomitant Medication Use";
run;


/* 2. Relationship by treatment group */
proc freq data=final.subject_profile;
    tables TRTGRP*AEFL*CMFL / norow nocol nopercent;
    title "AE and CM Relationship by Treatment Group";
run;


/* 3. Create a simple combined category */
data final.ae_cm_analysis;
    set final.subject_profile;

    length AE_CM_GROUP $40;

    if AEFL = "Y" and CMFL = "Y" then AE_CM_GROUP = "Had AE and Used Medication";
    else if AEFL = "Y" and CMFL = "N" then AE_CM_GROUP = "Had AE Only";
    else if AEFL = "N" and CMFL = "Y" then AE_CM_GROUP = "Used Medication Only";
    else if AEFL = "N" and CMFL = "N" then AE_CM_GROUP = "No AE and No Medication";

    label AE_CM_GROUP = "AE and Medication Use Category";
run;


/* 4. Frequency of combined AE-CM categories */
proc freq data=final.ae_cm_analysis;
    tables AE_CM_GROUP TRTGRP*AE_CM_GROUP / norow nocol nopercent;
    title "Combined AE and Medication Use Categories";
run;


/* 5. Graph for combined AE-CM categories */
proc sgplot data=final.ae_cm_analysis;
    vbar AE_CM_GROUP / group=TRTGRP groupdisplay=cluster stat=freq datalabel;
    xaxis label="AE and Medication Use Category" fitpolicy=rotate;
    yaxis label="Number of Subjects";
    title "AE and Medication Use Categories by Treatment Group";
run;