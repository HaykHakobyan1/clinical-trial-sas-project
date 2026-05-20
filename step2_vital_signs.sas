/* Step 2: Create Vital Signs dataset */

data final.vs;
    length USUBJID $15 VISIT $20 VSDTC $10;

    do subj = 1 to 50;

        USUBJID = cats("SUBJ", put(subj, z3.));

        do VISITNUM = 1 to 3;

            if VISITNUM = 1 then do;
                VISIT = "Baseline";
                VSDATE = '01JAN2026'd + subj;
            end;
            else if VISITNUM = 2 then do;
                VISIT = "Week 4";
                VSDATE = '01JAN2026'd + subj + 28;
            end;
            else if VISITNUM = 3 then do;
                VISIT = "Week 8";
                VSDATE = '01JAN2026'd + subj + 56;
            end;

            /* Create simulated height, weight, and temperature */
            HEIGHT = round(155 + ranuni(123) * 35, 0.1);
            WEIGHT = round(55 + ranuni(123) * 40, 0.1);
            TEMP   = round(36.1 + ranuni(123) * 1.6, 0.1);

            /* Create BMI */
            BMI = round(WEIGHT / ((HEIGHT / 100) ** 2), 0.1);

            /* Character date variable */
            VSDTC = put(VSDATE, yymmdd10.);

            label
                USUBJID  = "Unique Subject Identifier"
                VISITNUM = "Visit Number"
                VISIT    = "Visit Name"
                VSDTC    = "Visit Date"
                HEIGHT   = "Height in cm"
                WEIGHT   = "Weight in kg"
                TEMP     = "Body Temperature"
                BMI      = "Body Mass Index";

            format VSDATE date9.;

            output;
        end;
    end;

    drop subj;
run;


/* Print first 20 records */
proc print data=final.vs(obs=20) label;
    title "Vital Signs Dataset - First 20 Records";
run;


/* Check number of records by visit */
proc freq data=final.vs;
    tables VISIT VISITNUM;
    title "Vital Signs Frequency by Visit";
run;


/* Summary statistics for vital signs */
proc means data=final.vs mean min max std;
    class VISIT;
    var HEIGHT WEIGHT TEMP BMI;
    title "Vital Signs Summary by Visit";
run;