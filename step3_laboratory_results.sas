/* Step 3: Create Laboratory Results dataset */

libname final "/home/u64502235/FinalProject";

data final.lb;
    length 
        USUBJID $15
        VISIT $20
        LBDTC $10
        LBTEST $20
        LBORRESU $10
        LBSTRESC $10;

    do subj = 1 to 50;

        USUBJID = cats("SUBJ", put(subj, z3.));

        do VISITNUM = 1 to 3;

            if VISITNUM = 1 then do;
                VISIT = "Baseline";
                LBDATE = '01JAN2026'd + subj;
            end;
            else if VISITNUM = 2 then do;
                VISIT = "Week 4";
                LBDATE = '01JAN2026'd + subj + 28;
            end;
            else if VISITNUM = 3 then do;
                VISIT = "Week 8";
                LBDATE = '01JAN2026'd + subj + 56;
            end;

            do testnum = 1 to 3;

                if testnum = 1 then do;
                    LBTEST = "Hemoglobin";
                    LBORRES = round(11 + ranuni(456) * 5, 0.1);
                    LBORRESU = "g/dL";

                    if LBORRES < 12 then LBSTRESC = "Low";
                    else if LBORRES <= 15.5 then LBSTRESC = "Normal";
                    else LBSTRESC = "High";
                end;

                else if testnum = 2 then do;
                    LBTEST = "WBC";
                    LBORRES = round(3 + ranuni(456) * 8, 0.1);
                    LBORRESU = "10^9/L";

                    if LBORRES < 4 then LBSTRESC = "Low";
                    else if LBORRES <= 10 then LBSTRESC = "Normal";
                    else LBSTRESC = "High";
                end;

                else if testnum = 3 then do;
                    LBTEST = "Platelets";
                    LBORRES = round(120 + ranuni(456) * 330, 1);
                    LBORRESU = "10^9/L";

                    if LBORRES < 150 then LBSTRESC = "Low";
                    else if LBORRES <= 400 then LBSTRESC = "Normal";
                    else LBSTRESC = "High";
                end;

                LBDTC = put(LBDATE, yymmdd10.);

                label
                    USUBJID  = "Unique Subject Identifier"
                    VISITNUM = "Visit Number"
                    VISIT    = "Visit Name"
                    LBDTC    = "Laboratory Date"
                    LBTEST   = "Laboratory Test Name"
                    LBORRES  = "Original Result"
                    LBORRESU = "Original Unit"
                    LBSTRESC = "Result Category";

                format LBDATE date9.;

                output;
            end;
        end;
    end;

    drop subj testnum;
run;


/* Print first 30 records */
proc print data=final.lb(obs=30) label;
    title "Laboratory Results Dataset - First 30 Records";
run;


/* Check number of records */
proc sql;
    select count(*) as Number_of_Lab_Records
    from final.lb;
quit;


/* Frequency of lab result categories */
proc freq data=final.lb;
    tables LBTEST*LBSTRESC / norow nocol nopercent;
    title "Laboratory Result Categories by Test";
run;


/* Summary statistics by lab test */
proc means data=final.lb mean min max std;
    class LBTEST;
    var LBORRES;
    title "Laboratory Results Summary by Test";
run;