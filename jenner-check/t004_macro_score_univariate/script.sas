/* Sample rows standing in for allscore.xlsx */
data allscore0;
	input stuid read math science write;
	datalines;
1 57 61 58 52
2 63 55 60 65
3 48 70 52 49
4 72 68 75 70
5 55 49 51 58
6 66 73 69 62
7 59 64 57 60
8 70 58 66 71
;
run;

/* Replace score vars names using macro */
%let score1 = read;
%let score2 = math;
%let score3 = science;
%let score4 = write;

proc print data = allscore0;
var &score1;
run;

/*macro for univariate */
%macro score_univariate(score_var= );
	proc univariate data = allscore0;
	var &score_var;
	run;
%mend score_univariate;

%score_univariate(score_var= &score1)
%score_univariate(score_var= &score2)
%score_univariate(score_var= &score3)
%score_univariate(score_var= &score4);
