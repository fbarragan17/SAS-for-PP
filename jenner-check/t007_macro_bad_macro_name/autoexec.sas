options obs=100; /* cap input rows for the captured run */
libname Final "."; /* stand-in for the author's course library */

data Final.cars;
  length origin drivetrain $8;
  do i=1 to 60;
    origin = scan("Asia Europe USA", mod(i,3)+1, " ");
    drivetrain = scan("Front Rear All", mod(i*5,3)+1, " ");
    weight = 2500 + mod(i*131,2500);
    enginesize = 1.5 + mod(i*7,40)/10;
    horsepower = 100 + mod(i*23,300);
    length = 160 + mod(i*3,40);
    msrp = 15000 + horsepower*90 + mod(i*977,9000);
    mpg_city = 14 + mod(i*5,20) - enginesize/2;
    mpg_highway = 20 + mod(i*7,18) - enginesize/3;
    output;
  end;
  drop i;
run;
