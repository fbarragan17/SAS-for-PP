options obs=100; /* cap input rows for the captured run */
libname Final "."; /* stand-in for the author's course library */

data Final.study_gpa;
  do i=1 to 40;
    section = 1 + (i > 20);
    GPA = 2.2 + mod(i*13,15)/10 + (section=1)*0.3;
    output;
  end;
  drop i;
run;
