/* Step 12: Create Graphs for Final Project */

libname final "/home/u64502235/FinalProject";


/* Graph 1: Mean BMI by Treatment Group */
proc sgplot data=final.subject_profile;
    vbar TRTGRP / response=BMI stat=mean datalabel;
    xaxis label="Treatment Group";
    yaxis label="Mean BMI";
    title "Graph 1: Mean BMI by Treatment Group";
run;


/* Graph 2: Adverse Event Flag by Treatment Group */
proc sgplot data=final.subject_profile;
    vbar TRTGRP / group=AEFL groupdisplay=cluster stat=freq datalabel;
    xaxis label="Treatment Group";
    yaxis label="Number of Subjects";
    title "Graph 2: Subjects with Adverse Events by Treatment Group";
run;


/* Graph 3: Concomitant Medication Flag by Treatment Group */
proc sgplot data=final.subject_profile;
    vbar TRTGRP / group=CMFL groupdisplay=cluster stat=freq datalabel;
    xaxis label="Treatment Group";
    yaxis label="Number of Subjects";
    title "Graph 3: Concomitant Medication Use by Treatment Group";
run;


/* Graph 4: Hemoglobin Shift by Treatment Group */
proc sgplot data=final.subject_profile;
    vbar HGB_SHIFT / group=TRTGRP groupdisplay=cluster stat=freq datalabel;
    xaxis label="Hemoglobin Shift from Baseline to Week 8" fitpolicy=rotate;
    yaxis label="Number of Subjects";
    title "Graph 4: Hemoglobin Shift by Treatment Group";
run;