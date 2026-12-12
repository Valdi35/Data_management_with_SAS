/* ------------ */
/* Do Loops */
/* ------------ */

data salaryincrease1 (drop= counter);
	interest = 0.03;
	salary = 60000;
	do counter = 1 to 5;
		salary + salary * interest;
		year + 1;
		output;
	end;
	format salary dollar10.2;
run;

proc print data=salaryincrease1;
run;

data salaryincrease2 (drop=counter);
	interest = 0.03;
	salary = 60000;
	do until(salary gt 100000);
		salary + salary * interest;
		year + 1;
		output;
	end;
	format salary dollar10.2;
run;

proc print data=salaryincrease2;
run;
