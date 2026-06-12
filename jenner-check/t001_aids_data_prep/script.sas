/* AIDS Model - Data Preparation (projet.sas adapted for inline data)
   Original: khlinguyen/AIDS_model/projet.sas
   Substitution: replaced PROC IMPORT of 6 FRED .xls files with inline DATALINES
   matching the column shapes used downstream (observation_date, quantity/price series).
*/

/* Tobacco quantity index (DTOBRA3A086NBEA) - annual 1986-2019 */
data q_tobac_raw;
  input observation_date :yymmdd10. DTOBRA3A086NBEA;
  format observation_date date9.;
  datalines;
1986-01-01 100.0
1987-01-01 97.3
1988-01-01 95.1
1989-01-01 92.8
1990-01-01 90.0
1991-01-01 87.5
1992-01-01 85.2
1993-01-01 83.0
1994-01-01 82.1
1995-01-01 80.5
1996-01-01 79.3
1997-01-01 78.0
1998-01-01 76.8
1999-01-01 75.5
2000-01-01 73.9
2001-01-01 71.2
2002-01-01 68.8
2003-01-01 66.5
2004-01-01 64.3
2005-01-01 62.1
2006-01-01 60.0
2007-01-01 58.3
2008-01-01 56.5
2009-01-01 54.8
2010-01-01 53.2
2011-01-01 51.7
2012-01-01 50.4
2013-01-01 49.2
2014-01-01 48.0
2015-01-01 47.1
2016-01-01 46.3
2017-01-01 45.5
2018-01-01 44.8
2019-01-01 44.1
;
run;

/* Alcohol quantity index (DAOPRA3A086NBEA) */
data q_alco_raw;
  input observation_date :yymmdd10. DAOPRA3A086NBEA;
  format observation_date date9.;
  datalines;
1986-01-01 85.2
1987-01-01 86.4
1988-01-01 87.8
1989-01-01 88.5
1990-01-01 87.9
1991-01-01 86.3
1992-01-01 87.1
1993-01-01 88.0
1994-01-01 89.2
1995-01-01 90.1
1996-01-01 91.5
1997-01-01 92.3
1998-01-01 93.8
1999-01-01 95.0
2000-01-01 96.7
2001-01-01 97.5
2002-01-01 98.3
2003-01-01 99.1
2004-01-01 100.5
2005-01-01 101.8
2006-01-01 103.2
2007-01-01 104.7
2008-01-01 103.9
2009-01-01 102.5
2010-01-01 103.8
2011-01-01 105.2
2012-01-01 106.8
2013-01-01 108.3
2014-01-01 110.1
2015-01-01 112.5
2016-01-01 114.8
2017-01-01 117.2
2018-01-01 119.6
2019-01-01 121.8
;
run;

/* Recreational goods quantity index (DREIRA3A086NBEA) */
data q_recrea_raw;
  input observation_date :yymmdd10. DREIRA3A086NBEA;
  format observation_date date9.;
  datalines;
1986-01-01 70.5
1987-01-01 73.2
1988-01-01 76.1
1989-01-01 78.8
1990-01-01 80.2
1991-01-01 79.5
1992-01-01 82.3
1993-01-01 85.0
1994-01-01 88.5
1995-01-01 92.1
1996-01-01 96.3
1997-01-01 100.8
1998-01-01 105.5
1999-01-01 110.2
2000-01-01 116.0
2001-01-01 119.5
2002-01-01 123.8
2003-01-01 128.2
2004-01-01 134.7
2005-01-01 140.5
2006-01-01 147.3
2007-01-01 154.8
2008-01-01 158.2
2009-01-01 160.5
2010-01-01 165.8
2011-01-01 171.2
2012-01-01 177.5
2013-01-01 183.8
2014-01-01 190.5
2015-01-01 197.2
2016-01-01 204.8
2017-01-01 212.5
2018-01-01 220.3
2019-01-01 228.0
;
run;

/* Tobacco price index (CUSR0000SEGA) */
data p_tobac_raw;
  input observation_date :yymmdd10. CUSR0000SEGA;
  format observation_date date9.;
  datalines;
1986-01-01 100.0
1987-01-01 108.5
1988-01-01 118.3
1989-01-01 128.5
1990-01-01 139.2
1991-01-01 148.0
1992-01-01 157.5
1993-01-01 167.3
1994-01-01 177.8
1995-01-01 188.5
1996-01-01 199.2
1997-01-01 210.8
1998-01-01 222.5
1999-01-01 234.8
2000-01-01 248.2
2001-01-01 263.5
2002-01-01 280.8
2003-01-01 298.5
2004-01-01 316.2
2005-01-01 336.8
2006-01-01 358.5
2007-01-01 381.2
2008-01-01 406.8
2009-01-01 430.5
2010-01-01 455.2
2011-01-01 480.8
2012-01-01 506.5
2013-01-01 532.2
2014-01-01 556.8
2015-01-01 578.5
2016-01-01 598.2
2017-01-01 620.8
2018-01-01 645.5
2019-01-01 672.2
;
run;

/* Alcohol price index (CUSR0000SAF116) */
data p_alco_raw;
  input observation_date :yymmdd10. CUSR0000SAF116;
  format observation_date date9.;
  datalines;
1986-01-01 100.0
1987-01-01 102.8
1988-01-01 105.5
1989-01-01 108.2
1990-01-01 111.5
1991-01-01 114.8
1992-01-01 117.5
1993-01-01 120.2
1994-01-01 122.5
1995-01-01 124.8
1996-01-01 127.5
1997-01-01 130.2
1998-01-01 132.5
1999-01-01 134.8
2000-01-01 137.5
2001-01-01 140.2
2002-01-01 143.5
2003-01-01 147.8
2004-01-01 152.5
2005-01-01 157.8
2006-01-01 163.5
2007-01-01 169.8
2008-01-01 178.5
2009-01-01 184.2
2010-01-01 189.8
2011-01-01 196.5
2012-01-01 203.2
2013-01-01 210.8
2014-01-01 218.5
2015-01-01 225.2
2016-01-01 231.8
2017-01-01 238.5
2018-01-01 245.2
2019-01-01 252.8
;
run;

/* Recreational price index (DREIRG3A086NBEA) */
data p_recrea_raw;
  input observation_date :yymmdd10. DREIRG3A086NBEA;
  format observation_date date9.;
  datalines;
1986-01-01 100.0
1987-01-01 101.5
1988-01-01 103.2
1989-01-01 104.8
1990-01-01 106.5
1991-01-01 107.8
1992-01-01 109.5
1993-01-01 111.2
1994-01-01 113.0
1995-01-01 114.8
1996-01-01 116.5
1997-01-01 118.2
1998-01-01 119.5
1999-01-01 120.8
2000-01-01 122.5
2001-01-01 123.8
2002-01-01 125.2
2003-01-01 126.8
2004-01-01 128.5
2005-01-01 130.2
2006-01-01 132.0
2007-01-01 133.8
2008-01-01 136.5
2009-01-01 137.8
2010-01-01 139.5
2011-01-01 142.2
2012-01-01 145.0
2013-01-01 147.8
2014-01-01 150.5
2015-01-01 152.8
2016-01-01 155.2
2017-01-01 157.8
2018-01-01 160.5
2019-01-01 163.2
;
run;

/* --- Data cleaning: from projet.sas (filter annual, rename columns) --- */
data p_tobac; set p_tobac_raw;
if Month(observation_date) > 01  then delete;
if Year(observation_date) < 1986 | Year(observation_date) > 2019 then delete;
rename  CUSR0000SEGA = p_tobac;
LABEL CUSR0000SEGA = "p_tobac";
run;
data p_alco; set p_alco_raw;
if Month(observation_date) > 01 then delete;
if Year(observation_date) < 1986 | Year(observation_date) > 2019 then delete;
rename CUSR0000SAF116  = p_alco;
LABEL CUSR0000SAF116 = "p_alco";
run;
data p_recrea; set p_recrea_raw;
if Month(observation_date) > 01  then delete;
if Year(observation_date) < 1986 | Year(observation_date) > 2019 then delete;
rename DREIRG3A086NBEA = p_recrea;
LABEL  DREIRG3A086NBEA = "p_recrea";
run;
data q_tobac; set q_tobac_raw;
if Year(observation_date) < 1986 | Year(observation_date) > 2019 then delete;
rename  DTOBRA3A086NBEA = q_tobac;
LABEL DTOBRA3A086NBEA = "q_tobac";
run;
data q_alco; set q_alco_raw;
if Year(observation_date) < 1986 | Year(observation_date) > 2019 then delete;
rename  DAOPRA3A086NBEA = q_alco;
LABEL  DAOPRA3A086NBEA = "q_alco";
run;
data q_recrea; set q_recrea_raw;
if Year(observation_date) < 1986 | Year(observation_date) > 2019 then delete;
rename  DREIRA3A086NBEA = q_recrea;
LABEL DREIRA3A086NBEA = "q_recrea";
run;

/* Merge all series into AIDS dataset */
data aids; merge q_tobac q_alco q_recrea p_tobac p_alco p_recrea ;
format observation_date year4.;
run;

/* Calculate budget shares and log prices */
data aids; set aids;
x = p_tobac*q_tobac + p_alco*q_alco + p_recrea*q_recrea ;
w_alco = p_alco*q_alco/x;
w_tobac = p_tobac*q_tobac/x;
w_recrea = p_recrea*q_recrea/x;
run;

data aids; set aids;
l_tobac = log(p_tobac);
l_alco = log(p_alco);
l_recrea = log(p_recrea);
l_x = log(x);
run;

data aids; set aids;
t = _n_ ;
co1 = cos(1/2*3.14159*t);
si1 = sin(1/2*3.14159*t);
run;

/* Summary of the prepared AIDS dataset */
proc means data=aids n mean min max;
   var w_alco w_tobac w_recrea p_tobac p_alco p_recrea x;
   title 'AIDS Model - Budget Shares and Price Indices Summary';
run;

proc print data=aids(obs=10) label;
   var observation_date w_alco w_tobac w_recrea;
   title 'AIDS Model - First 10 Observations: Budget Shares';
run;
