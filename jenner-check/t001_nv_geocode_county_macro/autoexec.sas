/* cap input rows for the captured run */
options obs=100;

/* stand-in for the Common Core geographic extract the script imports */
data work.IMPORT;
  length CNTY15 $5 NMCNTY15 $20 NAME $30 LSTATE $2 LZIP $5 LSTREE $30 OPSTFIPS $5;
  infile datalines dsd;
  input CNTY15 $ NMCNTY15 $ NAME $ LSTATE $ LZIP $ LAT1516 LON1516;
  OPSTFIPS='32'; LSTREE='1 Main St';
  datalines;
32003,Clark County,Palo Verde High,NV,89101,36.17,-115.14
32003,Clark County,Chaparral High,NV,89104,36.16,-115.07
32031,Washoe County,Reno High,NV,89501,39.53,-119.81
32510,Carson City,Carson High,NV,89701,39.16,-119.77
32017,Lincoln County,Pahranagat Valley High,NV,89043,37.62,-115.12
06037,Los Angeles County,Elsewhere High,CA,90001,34.05,-118.24
;
run;
