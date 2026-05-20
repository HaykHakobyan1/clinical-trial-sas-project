/* Step 7: Create Concomitant Medications Dataset */

libname final "/home/u64502235/FinalProject";

data final.cm;
    length
        STUDYID $10
        USUBJID $15
        CMTRT $30
        CMINDC $40
        CMSTDTC $10
        CMENDTC $10;

    infile datalines dlm=":";

    input
        STUDYID $
        USUBJID $
        CMTRT $
        CMINDC $
        CMSTDT : date9.
        CMENDT : date9.;

    CMSTDTC = put(CMSTDT, yymmdd10.);
    CMENDTC = put(CMENDT, yymmdd10.);

    CMDUR = CMENDT - CMSTDT + 1;

    label
        STUDYID = "Study Identifier"
        USUBJID = "Unique Subject Identifier"
        CMTRT   = "Medication Name"
        CMINDC  = "Indication"
        CMSTDTC = "Medication Start Date"
        CMENDTC = "Medication End Date"
        CMDUR   = "Medication Duration in Days";

    format CMSTDT CMENDT date9.;

datalines;
STUDY001:SUBJ001:Paracetamol:Headache:05JAN2026:06JAN2026
STUDY001:SUBJ002:Metoclopramide:Nausea:10JAN2026:12JAN2026
STUDY001:SUBJ003:Vitamin D:Supplement:12JAN2026:20JAN2026
STUDY001:SUBJ005:Ibuprofen:Fatigue:21JAN2026:23JAN2026
STUDY001:SUBJ006:Ondansetron:Vomiting:22JAN2026:25JAN2026
STUDY001:SUBJ008:Paracetamol:Headache:01FEB2026:02FEB2026
STUDY001:SUBJ009:Paracetamol:Fever:03FEB2026:05FEB2026
STUDY001:SUBJ010:Cough Syrup:Cough:07FEB2026:10FEB2026
STUDY001:SUBJ011:Vitamin C:Supplement:08FEB2026:15FEB2026
STUDY001:SUBJ012:Metoclopramide:Nausea:09FEB2026:09FEB2026
STUDY001:SUBJ014:Betahistine:Dizziness:11FEB2026:13FEB2026
STUDY001:SUBJ015:Ibuprofen:Fatigue:14FEB2026:18FEB2026
STUDY001:SUBJ017:Paracetamol:Headache:17FEB2026:18FEB2026
STUDY001:SUBJ018:Ondansetron:Vomiting:20FEB2026:21FEB2026
STUDY001:SUBJ020:Paracetamol:Fever:23FEB2026:25FEB2026
STUDY001:SUBJ021:Cough Syrup:Cough:24FEB2026:27FEB2026
STUDY001:SUBJ023:Metoclopramide:Nausea:01MAR2026:02MAR2026
STUDY001:SUBJ024:Paracetamol:Headache:03MAR2026:04MAR2026
STUDY001:SUBJ025:Betahistine:Dizziness:05MAR2026:05MAR2026
STUDY001:SUBJ027:Vitamin D:Supplement:06MAR2026:20MAR2026
STUDY001:SUBJ028:Paracetamol:Fever:07MAR2026:11MAR2026
STUDY001:SUBJ030:Vitamin C:Supplement:08MAR2026:16MAR2026
STUDY001:SUBJ031:Cough Syrup:Cough:09MAR2026:12MAR2026
STUDY001:SUBJ033:Paracetamol:Headache:10MAR2026:11MAR2026
STUDY001:SUBJ034:Metoclopramide:Nausea:11MAR2026:12MAR2026
STUDY001:SUBJ036:Betahistine:Dizziness:12MAR2026:14MAR2026
STUDY001:SUBJ037:Vitamin D:Supplement:13MAR2026:27MAR2026
STUDY001:SUBJ039:Paracetamol:Fever:14MAR2026:18MAR2026
STUDY001:SUBJ040:Cough Syrup:Cough:15MAR2026:20MAR2026
STUDY001:SUBJ041:Vitamin C:Supplement:16MAR2026:25MAR2026
STUDY001:SUBJ043:Paracetamol:Headache:17MAR2026:17MAR2026
STUDY001:SUBJ044:Vitamin D:Supplement:18MAR2026:30MAR2026
STUDY001:SUBJ046:Betahistine:Dizziness:19MAR2026:21MAR2026
STUDY001:SUBJ047:Vitamin C:Supplement:20MAR2026:28MAR2026
STUDY001:SUBJ049:Paracetamol:Fever:21MAR2026:23MAR2026
STUDY001:SUBJ050:Vitamin D:Supplement:22MAR2026:31MAR2026
;
run;


/* Print CM dataset */
proc print data=final.cm label;
    title "Concomitant Medications Dataset";
run;


/* Count records */
proc sql;
    select count(*) as Number_of_CM_Records
    from final.cm;
quit;


/* Frequency tables */
proc freq data=final.cm;
    tables CMTRT CMINDC;
    title "Concomitant Medication Frequency Tables";
run;


/* Medication duration summary */
proc means data=final.cm mean min max std;
    class CMTRT;
    var CMDUR;
    title "Medication Duration Summary by Medication";
run;