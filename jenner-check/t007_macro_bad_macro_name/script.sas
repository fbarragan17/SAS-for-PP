data cars01;
	set Final.cars;
/*Section 1*/
		if msrp >=40000 then highprice_car = 1;
		else if msrp >= 0 then highprice_car = 0;
		
		if mpg_highway >32 then efficient_mileage_car = 1;
		else if mpg_highway <= 32 then efficient_mileage_car = 0;
run;

/*Section 2*/
%let carvars = msrp highprice_car mpg_city mpg_highway efficient_mileage_car;

%macro bad_macro_name;
/*Section 3*/
%do x=1 %to 5;
	%let var=%scan(&carvars, &x, " ");
/*End Section 3*/

/*Section 4*/
	%if &x = 2 | &x =5 %then %do;
		proc logistic data=cars01;
			title "bad title 2";
			title2 "Model &x: ";
			class origin drivetrain;
			model &var (event='1') =weight enginesize horsepower length origin drivetrain;
		run;
		quit;
	%end;
/*End Section 4*/

/*Section 5*/
	%else %do;
		proc glm data=cars01;
			title "bad title 1";
			title2 "Model &x: ";
			class origin drivetrain;
			model &var = weight enginesize horsepower length origin drivetrain/solution;
		run;
		quit;
	%end;
/*End Section 5*/
%end;
%mend;

/*Section 6*/
%bad_macro_name;
