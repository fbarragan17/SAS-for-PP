proc freq data=Final.birthwgt;
	table Drinking * lowbirthwgt;
	table AgeGroup * lowbirthwgt;
run;
