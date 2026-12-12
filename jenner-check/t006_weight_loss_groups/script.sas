/* Sample rows standing in for Weight_loss.xlsx */
data WL0;
	input pid gender $ walk_steps weight0 weight1 weight2;
	datalines;
1 F 4200 180 176 9999
2 M 11000 210 204 198
3 F 7500 165 9999 158
4 M 3000 190 189 188
5 F 12000 150 146 141
6 M 8000 220 215 210
7 F 5200 175 172 170
8 M 2500 200 200 199
;
run;

/* Proc means */
proc sort data = WL0;
by gender;
run;

proc means data = WL0 MAXDEC=1;
by gender;
var weight0 - weight2 walk_steps;
run;

/* Clean data : chang value '9999' to missing */
/* create weight difference variables */
data WL1 (drop=i);
set WL0;
   ARRAY sc (3) weight0 - weight2;     
   DO i = 1 TO 3;                       
      IF sc(i) = 9999 THEN sc(i) =.;   
   END;  
wd1 = weight0 - weight1;
wd2 = weight0 - weight2;
wd3 = weight1 - weight2;

run; 

/* Create group for walk_steps and wd2 in a new dataset*/
data WL2;
	set WL1;

	IF walk_steps >= 10000 THEN
		DO;
			ws_group='greater than 100000';
		end;
	Else If walk_steps >=5000 and walk_steps <=10000 then
		do;
			ws_group='5000-100000';
		END;
	else
		do;
			ws_group='less than 5000';
		END;
		
		IF wd2 >= 5 THEN
		DO;
			wd2_group='losing > 5 lb';
		end;
	Else If wd2 <= 5 then
		do;
			wd2_group='losing <= 5 lb';
		END;
	else
		do;
			wd2_group='not losing weight';
		END;
		
run;

/* Cross-tab for walk steps groups and weight loss groups*/
proc sort data = WL2;
by wd2_group;
run;

proc freq data = WL2;
table ws_group;
by wd2_group;
run;
