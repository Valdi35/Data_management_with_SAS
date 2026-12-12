/* Sample rows standing in for Weight_loss.xlsx */
data weightLoss;
	input pid gender $ walk_steps weight0 weight1 weight2;
	datalines;
1 F 4200 180 176 9999
2 M 11000 210 204 198
3 F 7500 165 9999 158
4 M 3000 190 189 188
5 F 12000 150 146 141
6 M 8000 220 215 210
;
run;

/* Change value 9999 to missing */
data weightLoss0 (drop=i);
	set weightLoss;
	array var{*} weight0 weight1 weight2;
	do i = 1 to dim(var);
		if var{i} = 9999 then var{i}=.;
	end;
run;

/*Transform data from one record per PID to multiple
record per PID using transpose */
proc sort data=weightLoss0 out=weightLoss0;
by pid;
run;

proc transpose data=weightLoss0
	out=weightLoss1 (rename = (col1 = all_weight _name_=weight_type)
								drop = _label_
								where = (all_weight ne .));
	by pid gender walk_steps;
	var weight0 - weight2;
run;

proc print data = weightLoss1;
title 'Weight loss: multiple records per patient id';
run;
