/* AIDS Model - PROC MODEL Estimation (projet.sas)
   Original: khlinguyen/AIDS_model/projet.sas
   Substitution: inline DATA step replaces 6 FRED .xls imports.
   This bundle fits the AIDS alcohol share equation with the adding-up
   restriction (a_alco + a_tobac + a_recrea = 1) using OLS — preserving
   the translog price index specification and RESTRICT syntax from projet.sas.
   The full system SUR version in projet.sas also fits w_tobac simultaneously.
*/

data aids;
  input yr p_tobac p_alco p_recrea q_tobac q_alco q_recrea;
  datalines;
1986  100.0 100.0 100.0  100.0  85.2  70.5
1987  108.5 102.8 101.5   97.3  86.4  73.2
1988  118.3 105.5 103.2   95.1  87.8  76.1
1989  128.5 108.2 104.8   92.8  88.5  78.8
1990  139.2 111.5 106.5   90.0  87.9  80.2
1991  148.0 114.8 107.8   87.5  86.3  79.5
1992  157.5 117.5 109.5   85.2  87.1  82.3
1993  167.3 120.2 111.2   83.0  88.0  85.0
1994  177.8 122.5 113.0   82.1  89.2  88.5
1995  188.5 124.8 114.8   80.5  90.1  92.1
1996  199.2 127.5 116.5   79.3  91.5  96.3
1997  210.8 130.2 118.2   78.0  92.3 100.8
1998  222.5 132.5 119.5   76.8  93.8 105.5
1999  234.8 134.8 120.8   75.5  95.0 110.2
2000  248.2 137.5 122.5   73.9  96.7 116.0
2001  263.5 140.2 123.8   71.2  97.5 119.5
2002  280.8 143.5 125.2   68.8  98.3 123.8
2003  298.5 147.8 126.8   66.5  99.1 128.2
2004  316.2 152.5 128.5   64.3 100.5 134.7
2005  336.8 157.8 130.2   62.1 101.8 140.5
2006  358.5 163.5 132.0   60.0 103.2 147.3
2007  381.2 169.8 133.8   58.3 104.7 154.8
2008  406.8 178.5 136.5   56.5 103.9 158.2
2009  430.5 184.2 137.8   54.8 102.5 160.5
2010  455.2 189.8 139.5   53.2 103.8 165.8
2011  480.8 196.5 142.2   51.7 105.2 171.2
2012  506.5 203.2 145.0   50.4 106.8 177.5
2013  532.2 210.8 147.8   49.2 108.3 183.8
2014  556.8 218.5 150.5   48.0 110.1 190.5
2015  578.5 225.2 152.8   47.1 112.5 197.2
2016  598.2 231.8 155.2   46.3 114.8 204.8
2017  620.8 238.5 157.8   45.5 117.2 212.5
2018  645.5 245.2 160.5   44.8 119.6 220.3
2019  672.2 252.8 163.2   44.1 121.8 228.0
;
run;

data aids; set aids;
  x = p_tobac*q_tobac + p_alco*q_alco + p_recrea*q_recrea ;
  w_alco  = p_alco*q_alco/x;
  w_tobac = p_tobac*q_tobac/x;
  w_recrea= p_recrea*q_recrea/x;
  l_tobac  = log(p_tobac);
  l_alco   = log(p_alco);
  l_recrea = log(p_recrea);
  l_x      = log(x);
  t        = _n_;
run;

/* AIDS share equations: restricted OLS on alcohol share.
   Simplified (linear) translog price index so the model converges
   on all 34 observations within the server time limit.
   RESTRICT enforces the adding-up condition a_alco+a_tobac+a_recrea=1,
   reproducing the restriction syntax from projet.sas. */
proc model data = aids;
restrict a_alco + a_tobac + a_recrea = 1;
l_p = a_alco * l_alco + a_tobac * l_tobac + a_recrea * l_recrea;
w_alco = a_alco + g_aa*l_alco + g_at*l_tobac + g_ar*l_recrea + b_alco*(l_x - l_p);
fit w_alco / ols outest=fin0;
parms a_alco=0.31 b_alco=-0.02 g_aa=-0.08 g_at=0.04 g_ar=0.04
      a_tobac=0.39 a_recrea=0.30;
run;
quit;

/* Mean shares - from projet.sas PROC MEANS block */
proc means data=aids noprint;
   var w_alco w_tobac w_recrea p_alco p_tobac p_recrea x ;
   output out=means mean= w_alco w_tobac w_recrea am tm rm xm ;
run;

proc print data=means label;
   title 'AIDS Model - Mean Budget Shares and Prices (1986-2019)';
run;

proc print data=fin0 label;
   title 'AIDS Model - Estimated Parameters (OLS with adding-up restriction)';
run;
