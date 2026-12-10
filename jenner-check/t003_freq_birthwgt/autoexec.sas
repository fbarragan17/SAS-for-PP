options obs=100; /* cap input rows for the captured run */
libname Final "."; /* stand-in for the author's course library */

data Final.birthwgt;
  do i=1 to 80;
    Drinking = mod(i,3)=0;
    AgeGroup = mod(i,4)+1;
    lowbirthwgt = (mod(i*i,11) < 2 + Drinking);
    output;
  end;
  drop i;
run;
