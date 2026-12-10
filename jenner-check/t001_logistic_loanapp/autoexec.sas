options obs=100; /* cap input rows for the captured run */
libname Final "."; /* stand-in for the author's course library */

/* mock rows with the columns the script reads */
data Final.loanapp;
  do i=1 to 60;
    loanpurp = mod(i,3)+1;
    mortapp = mod(i*7,5)+1;
    creditscore = 560 + mod(i*37,200);
    price = 90000 + mod(i*7919,150000);
    loanapproved = (mod(i*i+i,7) < 4 or (creditscore>700 and mod(i,2)=0));
    output;
  end;
  drop i;
run;
