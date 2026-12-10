proc logistic data=Final.loanapp;
	class loanpurp mortapp /param=reference;
	model loanapproved = loanpurp mortapp creditscore price;
run;
