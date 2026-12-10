proc sort data=Final.aveprices out=aveprices nodupkey;
	by year month commodity;
run;
proc transpose data=aveprices out=dataset_n;
	by year month;
	id commodity;
	var price;
run;
