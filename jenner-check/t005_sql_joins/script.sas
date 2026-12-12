/* Sample rows standing in for allscore.xlsx and score_data_id.xlsx */
data allscore0;
	input stuid math;
	datalines;
1 61
2 55
3 70
4 68
;
run;

data score_data0;
	input stu_id score2;
	datalines;
3 72
4 66
5 80
6 59
;
run;

proc sql;
	create table allscore1 as
	select stuid,
			math
	from allscore0;
quit;

proc sql;
	create table score_data1 as
	select stu_id,
			score2
	from score_data0;
quit;

/*Inner join*/
proc sql;
	create table matching_student as
	select stu_id, stuid, math, score2
	from score_data1 as g 
	inner join allscore1 as ng on stu_id = stuid;
quit;

proc print data=matching_student;
title 'Inner join';
run;

/* RIGHT JOIN */
proc sql;
	create table matching_student as
	select stu_id, stuid, math, score2
	from score_data1 as g 
	right join allscore1 as ng on stu_id = stuid;
quit;

proc print data=matching_student;
title 'Right join';
run;

/* FULL JOIN */
proc sql;
	create table matching_student as
	select stu_id, stuid, math, score2
	from score_data1 as g 
	full join allscore1 as ng on stu_id = stuid;
quit;

proc print data=matching_student;
title 'Full join';
run;
