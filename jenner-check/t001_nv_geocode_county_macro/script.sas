*Create GeoCode dataset for state of Nevada from common core geographic dataset;
data geocode_nv;
set work.IMPORT;
if LSTATE='NV';
Keep CNTY15 LAT1516 LON1516 NAME NMCNTY15 LSTATE LZIP LSTREE OPSTFIPS;
rename LAT1516 = Y LON1516 = X LZIP = ZIP;
run; 

/*Create format for county level codes*/
proc format library= work;
value FMTCOUNTY
	1= '32001'
	3= '32003'
	5='32005'
	7= '32007'
	9= '32009'
	11='32011'
	13='32013'
	15='32015'
	17='32017'
	19='32019'
    21='32021'
	23='32023'
	27='32027'
    29='32029'
    31='32031'
	33='32033'
	510='32510';
	run;
options fmtsearch = (work.formats);

/*Create data step to apply format and generate html variables in my data source*/
Data Geocode_Nv2;
set Geocode_Nv;
if cnty15 = 32001 then county = 1;
else if cnty15 = 32003 then county=3;
else if cnty15 = 32005 then county=5;
else if cnty15 = 32007 then county=7;
else if cnty15 = 32009 then county=9;
else if cnty15 = 32011 then county=11;
else if cnty15 = 32013 then county=13;
else if cnty15 = 32015 then county=15;
else if cnty15 = 32017 then county=17;
else if cnty15 = 32019 then county=19;
else if cnty15 = 32021 then county=21;
else if cnty15 = 32023 then county=23;
else if cnty15 = 32027 then county=27;
else if cnty15 = 32029 then county=29;
else if cnty15 = 32031 then county=31;
else if cnty15 = 32033 then county=33;
else if cnty15 = 32510 then county=510;
format county FMTCOUNTY.;


/* The HTML variable. */
   length htmlvar $1024.;

/* Assign values to HTML variables. */
    if NMCNTY15 = 'Clark County' then
          htmlvar = 'href="Clark.htm"';
       else if NMCNTY15 = 'Carson City' then
            htmlvar = 'href="Carson.htm"';
       else if NMCNTY15 = 'Washoe County' then 
            htmlvar = 'href="washoe.htm"';
	   else if NMCNTY15 = 'Churchill County' then
	   		htmlvar = 'href= "Churchill.htm"';
	   else if NMCNTY15 = 'Douglas County' then
	   		htmlvar = 'href= "Douglas.htm"';
	   else if NMCNTY15 = 'Elko County' then
	   		htmlvar = 'href= "Elko.htm"';
	   else if NMCNTY15 = 'Esmeralda County' then
	   		htmlvar = 'href= "Esmeralda.htm"';
	   else if NMCNTY15 = 'Eureka County' then
	   		htmlvar = 'href= "Eureka.htm"';
	   else if NMCNTY15 = 'Humboldt County' then
	   		htmlvar = 'href= "Humboldt.htm"';
	   else if NMCNTY15 = 'Lander County' then
	   		htmlvar = 'href= "Lander.htm"';
	   else if NMCNTY15 = 'Lincoln County' then
	   		htmlvar = 'href= "Lincoln.htm"';
	   else if NMCNTY15 = 'Lyon County' then
	   		htmlvar = 'href= "Lyon.htm"';
	   else if NMCNTY15 = 'Mineral County' then
	   		htmlvar = 'href= "Mineral.htm"';
	   else if NMCNTY15 = 'Nye County' then
	   		htmlvar = 'href= "Nye.htm"';
	   else if NMCNTY15 = 'Pershing County' then
	   		htmlvar = 'href= "Pershing.htm"';
	   else if NMCNTY15 = 'Storey County' then
	   		htmlvar = 'href= "Storey.htm"';
	   else if NMCNTY15 = 'White Pine County' then
	   		htmlvar = 'href= "White_Pine.htm"';
run;

*Macro to generate county level datasets;
%macro county(data=, county=);
	
	data &data;
	set Geocode_nv(obs=2);
	state = 32;
	where cnty15 = "&county."; 
	run;	
%mend county;
%county (data=Counties1, county=32003) ;
%county (data=Counties2, county=32017) ;
%county (data=Counties3, county=32510) ;
%county (data=Counties4, county=32031) ;
%county (data=Counties5, county=32001) ;
%county (data=Counties6, county=32005) ;
%county (data=Counties7, county=32007) ;
%county (data=Counties8, county=32009) ;
%county (data=Counties9, county=32011) ;
%county (data=Counties10, county=32013) ;
%county (data=Counties11, county=32015) ;
%county (data=Counties12, county=32019) ;
%county (data=Counties13, county=32021) ;
%county (data=Counties14, county=32023) ;
%county (data=Counties15, county=32027) ;
%county (data=Counties16, county=32029) ;
%county (data=Counties17, county=32033) ;


proc print data=Geocode_Nv2; run;
proc print data=Counties1; run;
