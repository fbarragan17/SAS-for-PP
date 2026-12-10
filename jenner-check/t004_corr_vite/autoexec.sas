options obs=100; /* cap input rows for the captured run */
libname Final "."; /* stand-in for the author's course library */

data Final.vite;
  do i=1 to 50;
    ldl = 90 + mod(i*17,60);
    hdl = 35 + mod(i*11,30);
    trig = 80 + mod(i*29,120);
    sbp = 105 + mod(i*13,45);
    plaque = 0.2 + mod(i*7,10)/10 + (60-hdl)/100;
    output;
  end;
  drop i;
run;
