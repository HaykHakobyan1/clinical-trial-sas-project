/* Final Internship Project */
/* Clinical Trial Data Processing and Analysis Using SAS */

/* 1. Create library */
libname final "/home/u64502235/FinalProject";


/* 2. Create Demographics dataset with 50 patients */
data final.dm;
    length 
        STUDYID $10
        USUBJID $15
        SEX $1
        TRTGRP $12
        COUNTRY $20;

    infile datalines dlm=":";

    input 
        STUDYID $
        USUBJID $
        AGE
        SEX $
        TRTGRP $
        COUNTRY $;

    label
        STUDYID = "Study Identifier"
        USUBJID = "Unique Subject Identifier"
        AGE     = "Age"
        SEX     = "Sex"
        TRTGRP  = "Treatment Group"
        COUNTRY = "Country";

datalines;
STUDY001:SUBJ001:24:M:Placebo:Armenia
STUDY001:SUBJ002:35:F:Drug A:Armenia
STUDY001:SUBJ003:42:M:Drug A:Georgia
STUDY001:SUBJ004:29:F:Placebo:Armenia
STUDY001:SUBJ005:61:F:Drug B:Armenia
STUDY001:SUBJ006:54:M:Drug B:Georgia
STUDY001:SUBJ007:47:F:Placebo:Armenia
STUDY001:SUBJ008:33:M:Drug A:Armenia
STUDY001:SUBJ009:39:F:Drug B:Georgia
STUDY001:SUBJ010:58:M:Placebo:Armenia
STUDY001:SUBJ011:27:F:Drug A:Armenia
STUDY001:SUBJ012:45:M:Drug B:Armenia
STUDY001:SUBJ013:52:F:Placebo:Georgia
STUDY001:SUBJ014:31:M:Drug A:Armenia
STUDY001:SUBJ015:66:F:Drug B:Armenia
STUDY001:SUBJ016:38:M:Placebo:Armenia
STUDY001:SUBJ017:49:F:Drug A:Georgia
STUDY001:SUBJ018:56:M:Drug B:Armenia
STUDY001:SUBJ019:22:F:Placebo:Armenia
STUDY001:SUBJ020:41:M:Drug A:Armenia
STUDY001:SUBJ021:63:F:Drug B:Georgia
STUDY001:SUBJ022:36:M:Placebo:Armenia
STUDY001:SUBJ023:28:F:Drug A:Armenia
STUDY001:SUBJ024:44:M:Drug B:Georgia
STUDY001:SUBJ025:59:F:Placebo:Armenia
STUDY001:SUBJ026:32:M:Drug A:Armenia
STUDY001:SUBJ027:50:F:Drug B:Armenia
STUDY001:SUBJ028:46:M:Placebo:Georgia
STUDY001:SUBJ029:37:F:Drug A:Armenia
STUDY001:SUBJ030:55:M:Drug B:Armenia
STUDY001:SUBJ031:26:F:Placebo:Armenia
STUDY001:SUBJ032:40:M:Drug A:Georgia
STUDY001:SUBJ033:48:F:Drug B:Armenia
STUDY001:SUBJ034:34:M:Placebo:Armenia
STUDY001:SUBJ035:57:F:Drug A:Armenia
STUDY001:SUBJ036:62:M:Drug B:Georgia
STUDY001:SUBJ037:30:F:Placebo:Armenia
STUDY001:SUBJ038:43:M:Drug A:Armenia
STUDY001:SUBJ039:51:F:Drug B:Armenia
STUDY001:SUBJ040:39:M:Placebo:Georgia
STUDY001:SUBJ041:25:F:Drug A:Armenia
STUDY001:SUBJ042:53:M:Drug B:Armenia
STUDY001:SUBJ043:46:F:Placebo:Armenia
STUDY001:SUBJ044:60:M:Drug A:Georgia
STUDY001:SUBJ045:64:F:Drug B:Armenia
STUDY001:SUBJ046:21:M:Placebo:Armenia
STUDY001:SUBJ047:37:F:Drug A:Armenia
STUDY001:SUBJ048:55:M:Drug B:Georgia
STUDY001:SUBJ049:33:F:Placebo:Armenia
STUDY001:SUBJ050:68:M:Drug A:Armenia
;
run;


/* 3. Print Demographics dataset */
proc print data=final.dm label;
    title "Demographics Dataset - 50 Patients";
run;


/* 4. Check number of patients by treatment group, sex, and country */
proc freq data=final.dm;
    tables TRTGRP SEX COUNTRY;
    title "Frequency Tables for Demographics";
run;


/* 5. Basic statistics for age */
proc means data=final.dm mean min max std;
    var AGE;
    class TRTGRP;
    title "Age Summary by Treatment Group";
run;