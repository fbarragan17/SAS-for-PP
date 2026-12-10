options obs=100; /* cap input rows for the captured run */
libname Final "."; /* stand-in for the author's course library */

data Final.aveprices;
  length commodity $8;
  do year=2019 to 2020;
    do month=1 to 3;
      do c=1 to 3;
        commodity = scan("Corn Wheat Rice", c, " ");
        price = round(2 + c + month/10 + (year-2019)/5, 0.01);
        output;
      end;
    end;
  end;
  drop c;
run;
