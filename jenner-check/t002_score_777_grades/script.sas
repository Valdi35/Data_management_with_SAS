/* Sample rows standing in for score_data_miss777.xlsx */
data miss_data0;
	input name $ score1 score2 score3;
	datalines;
Anna 95 88 92
Ben 777 72 65
Chloe 81 777 79
Dev 55 48 62
Eli 70 68 777
Fay 100 97 99
Gus 40 35 50
;
run;

/* Create a new dataset using the precedent */
data scoredata1;
	set miss_data0;
run;

/* Convert 777 in score to missing */
data scoredata1;
	set scoredata1;

	if score1=777 then
		do;
			score1=' ';
		end;
	else if score2=777 then
		do;
			score2=' ';
		end;
	else if score3=777 then
		do;
			score3=' ';
		end;
run;

/* Compute average */
data scoredata1;
	set scoredata1;
	average_score=mean(score1, score2, score3);
run;

/* Compute a new variable : Grade */
data scoredata1;
	set scoredata1;

	IF average_score >=90 THEN
		DO;
			grade='A';
			pass='pass';
		end;
	Else If average_score >=80 then
		do;
			grade='B';
			pass='pass';
		END;
	Else If average_score >=70 then
		do;
			grade='C';
			pass='pass';
		END;
	Else If average_score >=60 then
		do;
			grade='D';
			pass='pass';
		END;
	Else If 0=< average_score < 60 then
		do;
			grade='F';
			pass='fail';
		END;
	else
		do;
			grade=' ';
			pass=' ';
		END;
run;

/* Print */
proc print data=scoredata1;
run;
