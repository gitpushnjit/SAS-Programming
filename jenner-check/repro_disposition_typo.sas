/* 20 simulated claims, Disposition values as in the TSA file */
data claims_in;
	length Disposition $30;
	input Disposition & $30.;
	datalines;
Approve in Full
Approve in Full
Approve in Full
Approve in Full
Approve in Full
Settle
Settle
Settle
Deny
Deny
-
-
losed: Contractor Claim
losed: Contractor Claim
losed: Contractor Claim
Closed: Canceled
Closed: Canceled
Closed: Canceled
Closed: Canceled
Closed: Canceled
;
run;

/* As written in TSA_Claims.sas (variable spelled Dispostion) */
data claims_as_written;
	set claims_in;

	if Disposition in ('-', '') then
		Disposition="Unknown";
	else if Dispostion='losed: Contractor Claim' then
		Dispostion='Closed:Contractor Claim';
	else if Dispostion='Closed: Canceled' then
		Dispostion='Closed:Canceled';
run;

/* Same steps with Disposition spelled the same way throughout */
data claims_fixed;
	set claims_in;

	if Disposition in ('-', '') then
		Disposition="Unknown";
	else if Disposition='losed: Contractor Claim' then
		Disposition='Closed:Contractor Claim';
	else if Disposition='Closed: Canceled' then
		Disposition='Closed:Canceled';
run;

title "As written";

proc freq data=claims_as_written;
	tables Disposition / nocum nopercent;
run;

title "Disposition spelled consistently";

proc freq data=claims_fixed;
	tables Disposition / nocum nopercent;
run;
