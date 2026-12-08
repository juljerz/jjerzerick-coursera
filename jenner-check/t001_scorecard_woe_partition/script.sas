
* WOE Transform : 36a0defc-68a5-4763-bfe9-6d402a5a49bd;
* ;DATA temp_lib.DS1;
SET temp_lib.DS0;
/* Dependent variable default */
IF MISSING(avg_credit_cost) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF avg_credit_cost<=9.49 THEN DO;
    WOE_avg_credit_cost = 0.7941126380092877;
END;
ELSE IF avg_credit_cost>9.49 AND avg_credit_cost<=48.9 THEN DO;
    WOE_avg_credit_cost = 0.4191857053633075;
END;
ELSE IF avg_credit_cost>48.9 AND avg_credit_cost<=101.25 THEN DO;
    WOE_avg_credit_cost = 0.15706325197928894;
END;
ELSE IF avg_credit_cost>101.25 AND avg_credit_cost<=261.38 THEN DO;
    WOE_avg_credit_cost = -0.3120722128453657;
END;
ELSE IF avg_credit_cost>261.38 THEN DO;
    WOE_avg_credit_cost = -0.6666979884093267;
END;

IF MISSING(tot_balance_due) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF tot_balance_due<10.0 THEN DO;
    WOE_tot_balance_due = 0.3767875311045534;
END;
ELSE IF tot_balance_due>=10.0 AND tot_balance_due<=86.0 THEN DO;
    WOE_tot_balance_due = -0.0026997595835022326;
END;
ELSE IF tot_balance_due>86.0 AND tot_balance_due<=1245.0 THEN DO;
    WOE_tot_balance_due = -0.5181704029814528;
END;
ELSE IF tot_balance_due>1245.0 THEN DO;
    WOE_tot_balance_due = -1.060176935717282;
END;

IF MISSING(tot_monthly_instalment) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF tot_monthly_instalment<=1081.0 THEN DO;
    WOE_tot_monthly_instalment = 0.30467285174986375;
END;
ELSE IF tot_monthly_instalment>1081.0 AND tot_monthly_instalment<=2865.0 THEN DO;
    WOE_tot_monthly_instalment = 0.08258928369865637;
END;
ELSE IF tot_monthly_instalment>2865.0 THEN DO;
    WOE_tot_monthly_instalment = -0.3442066011822205;
END;

IF MISSING(monthly_inst_to_income) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF monthly_inst_to_income<0.5 THEN DO;
    WOE_monthly_inst_to_income = 0.28749094730995395;
END;
ELSE IF monthly_inst_to_income>=0.5 AND monthly_inst_to_income<=1.11 THEN DO;
    WOE_monthly_inst_to_income = 0.15819533716875334;
END;
ELSE IF monthly_inst_to_income>1.11 AND monthly_inst_to_income<=2.07 THEN DO;
    WOE_monthly_inst_to_income = -0.1831888898314241;
END;
ELSE IF monthly_inst_to_income>2.07 THEN DO;
    WOE_monthly_inst_to_income = -0.48465194265043976;
END;

IF MISSING(active_loans_in_arrears) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF active_loans_in_arrears<=0.0 THEN DO;
    WOE_active_loans_in_arrears = -0.8250868118500999;
END;
ELSE IF active_loans_in_arrears>0.0 AND active_loans_in_arrears<=1.0 THEN DO;
    WOE_active_loans_in_arrears = -0.19567201731762784;
END;
ELSE IF active_loans_in_arrears>1.0 AND active_loans_in_arrears<=4.0 THEN DO;
    WOE_active_loans_in_arrears = 0.18331802580353157;
END;
ELSE IF active_loans_in_arrears>4.0 THEN DO;
    WOE_active_loans_in_arrears = 0.6322045259544012;
END;

IF MISSING(tot_loans_in_arrears) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF tot_loans_in_arrears<=0.0 THEN DO;
    WOE_tot_loans_in_arrears = 0.15380974319317042;
END;
ELSE IF tot_loans_in_arrears>0.0 THEN DO;
    WOE_tot_loans_in_arrears = -0.5559066505226182;
END;

IF MISSING(worst_arrears_l1m) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF worst_arrears_l1m<=1.0 THEN DO;
    WOE_worst_arrears_l1m = 0.23465616639960057;
END;
ELSE IF worst_arrears_l1m>1.0 AND worst_arrears_l1m<=5.0 THEN DO;
    WOE_worst_arrears_l1m = -0.08399934361604969;
END;
ELSE IF worst_arrears_l1m>5.0 AND worst_arrears_l1m<=9.0 THEN DO;
    WOE_worst_arrears_l1m = -0.7358681176834176;
END;
ELSE IF worst_arrears_l1m>9.0 THEN DO;
    WOE_worst_arrears_l1m = -1.5016172242727537;
END;

IF MISSING(worst_arrears_l3m) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF worst_arrears_l3m<=4.0 THEN DO;
    WOE_worst_arrears_l3m = 0.21649707656858805;
END;
ELSE IF worst_arrears_l3m>4.0 AND worst_arrears_l3m<=8.0 THEN DO;
    WOE_worst_arrears_l3m = -0.28679798607445056;
END;
ELSE IF worst_arrears_l3m>8.0 AND worst_arrears_l3m<=12.0 THEN DO;
    WOE_worst_arrears_l3m = -0.8763622444257535;
END;
ELSE IF worst_arrears_l3m>12.0 THEN DO;
    WOE_worst_arrears_l3m = -1.5345989342210875;
END;

IF MISSING(worst_arrears_l6m) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF worst_arrears_l6m<=-1.0 THEN DO;
    WOE_worst_arrears_l6m = 0.5861620146287392;
END;
ELSE IF worst_arrears_l6m>-1.0 AND worst_arrears_l6m<=2.0 THEN DO;
    WOE_worst_arrears_l6m = 0.2903779584374125;
END;
ELSE IF worst_arrears_l6m>2.0 AND worst_arrears_l6m<=8.0 THEN DO;
    WOE_worst_arrears_l6m = -0.5405621863604673;
END;
ELSE IF worst_arrears_l6m>8.0 THEN DO;
    WOE_worst_arrears_l6m = -1.4628854499730912;
END;

IF MISSING(worst_arrears_l24m) THEN DO;
    /* No WOE value assigned for this segment */
END;
ELSE IF worst_arrears_l24m<=0.0 THEN DO;
    WOE_worst_arrears_l24m = 0.739208187987202;
END;
ELSE IF worst_arrears_l24m>0.0 AND worst_arrears_l24m<=7.0 THEN DO;
    WOE_worst_arrears_l24m = -0.004958037377193672;
END;
ELSE IF worst_arrears_l24m>7.0 AND worst_arrears_l24m<=14.0 THEN DO;
    WOE_worst_arrears_l24m = -0.8618606687981205;
END;
ELSE IF worst_arrears_l24m>14.0 THEN DO;
    WOE_worst_arrears_l24m = -1.2200280932403034;
END;RUN;
* Partition : 07ec3641-a206-4e49-941e-4b8345f7b377;


proc sql noprint;
    select count(*) into :nb_records
    from temp_lib.DS1;
quit;

data temp_lib.DS2 temp_lib.DS3;
    set temp_lib.DS1;
    retain __rem0 __rem1;
    if _n_ = 1 then do;
        __rem0 = round(&nb_records * 0.7);
        __rem1 = &nb_records - (__rem0);
    end;
    __p = ranuni(1000);
    if __p < __rem0 / (__rem0 + __rem1) then do;
        __rem0 = __rem0 - 1;
        output temp_lib.DS2;
    end;
    else do;
        __rem1 = __rem1 - 1;
        output temp_lib.DS3;
    end;
    drop __p __rem0 __rem1;
RUN;
