/* Step 4: Create Improved Adverse Events dataset */

libname final "/home/u64502235/FinalProject";

data final.ae;
    length
        STUDYID $10
        USUBJID $15
        AETERM $30
        AESEV $10
        AESER $1
        AESTDTC $10
        AEENDTC $10;

    infile datalines dlm=":";

    input
        STUDYID $
        USUBJID $
        AETERM $
        AESEV $
        AESER $
        AESTDT : date9.
        AEENDT : date9.;

    AESTDTC = put(AESTDT, yymmdd10.);
    AEENDTC = put(AEENDT, yymmdd10.);

    AEDUR = AEENDT - AESTDT + 1;

    label
        STUDYID = "Study Identifier"
        USUBJID = "Unique Subject Identifier"
        AETERM  = "Adverse Event Term"
        AESEV   = "Severity"
        AESER   = "Serious Event"
        AESTDTC = "AE Start Date"
        AEENDTC = "AE End Date"
        AEDUR   = "AE Duration in Days";

    format AESTDT AEENDT date9.;

datalines;
STUDY001:SUBJ001:Headache:Mild:N:05JAN2026:06JAN2026
STUDY001:SUBJ002:Nausea:Moderate:N:10JAN2026:12JAN2026
STUDY001:SUBJ003:Dizziness:Mild:N:15JAN2026:15JAN2026
STUDY001:SUBJ005:Fatigue:Moderate:N:20JAN2026:24JAN2026
STUDY001:SUBJ006:Vomiting:Severe:Y:22JAN2026:25JAN2026
STUDY001:SUBJ008:Headache:Mild:N:01FEB2026:02FEB2026
STUDY001:SUBJ009:Fever:Moderate:N:03FEB2026:05FEB2026
STUDY001:SUBJ010:Cough:Mild:N:07FEB2026:10FEB2026
STUDY001:SUBJ012:Nausea:Mild:N:09FEB2026:09FEB2026
STUDY001:SUBJ014:Dizziness:Moderate:N:11FEB2026:13FEB2026
STUDY001:SUBJ015:Fatigue:Severe:Y:14FEB2026:18FEB2026
STUDY001:SUBJ017:Headache:Mild:N:17FEB2026:18FEB2026
STUDY001:SUBJ018:Vomiting:Moderate:N:20FEB2026:21FEB2026
STUDY001:SUBJ020:Fever:Mild:N:23FEB2026:25FEB2026
STUDY001:SUBJ021:Cough:Moderate:N:24FEB2026:27FEB2026
STUDY001:SUBJ023:Nausea:Mild:N:01MAR2026:02MAR2026
STUDY001:SUBJ024:Headache:Moderate:N:03MAR2026:04MAR2026
STUDY001:SUBJ025:Dizziness:Mild:N:05MAR2026:05MAR2026
STUDY001:SUBJ027:Fatigue:Moderate:N:06MAR2026:09MAR2026
STUDY001:SUBJ028:Fever:Severe:Y:07MAR2026:11MAR2026
STUDY001:SUBJ031:Cough:Mild:N:09MAR2026:12MAR2026
STUDY001:SUBJ033:Headache:Moderate:N:10MAR2026:11MAR2026
STUDY001:SUBJ034:Nausea:Mild:N:11MAR2026:12MAR2026
STUDY001:SUBJ036:Dizziness:Moderate:N:12MAR2026:14MAR2026
STUDY001:SUBJ037:Fatigue:Mild:N:13MAR2026:16MAR2026
STUDY001:SUBJ039:Fever:Moderate:N:14MAR2026:18MAR2026
STUDY001:SUBJ040:Cough:Severe:Y:15MAR2026:20MAR2026
STUDY001:SUBJ043:Headache:Mild:N:17MAR2026:17MAR2026
STUDY001:SUBJ046:Dizziness:Mild:N:19MAR2026:21MAR2026
STUDY001:SUBJ049:Fever:Mild:N:21MAR2026:23MAR2026
;
run;


/* Print adverse events */
proc print data=final.ae label;
    title "Adverse Events Dataset - Improved Version";
run;


/* Count adverse events */
proc sql;
    select count(*) as Number_of_AE_Records
    from final.ae;
quit;


/* Frequency of adverse events */
proc freq data=final.ae;
    tables AETERM AESEV AESER;
    title "Adverse Event Frequency Tables - Improved Version";
run;


/* Average duration by severity */
proc means data=final.ae mean min max std;
    class AESEV;
    var AEDUR;
    title "Adverse Event Duration Summary by Severity - Improved Version";
run;