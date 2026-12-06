# USD millions, millions of users/tests, and decimal rates. Anchors are model judgments.
$valuationDate = [datetime]'2026-12-04'
$treasury = [decimal]0.0508
$erp = [decimal]0.0462
$growth = [decimal]0.025
$shares = [decimal]50.829260
$probabilities = [ordered]@{ A=0.55d; B=0.20d; C=0.20d; E=0.04d; D=0.01d }
$taxRate = 0.24d
$cashTaxFloor = 0.08d
$usableTax = 65d
$taxUseCeiling = 16d
$minimumCash = 60d
$cashPct = 0.05d
$historic = @{ Cash=1484.021d; AR=142.056d; DCR=106.188d; Prepaid=29.582d;
    AP=13.740d; Accrued=70.536d; Deferred=513.567d; PPE=53.020d; Intan=26.216d;
    Goodwill=40.341d; ROU=73.359d; Lease=84.216d; Restricted=2.735d; FixedOther=4.422d;
    Debt=0d; Equity=1481.597d; DTA=203.605d; TaxAR=0.618d; TaxAP=2.265d; DTL=0.242d }
$q4 = @{ Sub=278d; Ad=22d; Test=10.6d; IAP=9.4d; Other=2d; Ada=84d; DA=5d;
    Capex=12d; OtherReinvestment=0d; Adjustment=3d; CashTax=3d; Interest=12.426d;
    AR=17d; DCR=10d; Prepaid=4d; AP=2d; Accrued=4d; Deferred=54.5d }
$q4Sbc = 0.14d * (899.428d + 322d) - 120.334d
$incrementalBuybackCash = 82d - 76.455d
$q4Fraction2027 = 322d / (899.428d + 322d)
$rAndD2022 = 150.444d
$historicalTaxRate = 0.24d
$recover = @{ FailureYear=6; Cash=175d; AR=30d; PPESale=12d; IPSale=25d;
    Refunds=102d; OtherTrade=48d; LeaseExit=42d; WindDown=65d }

# Year, MAU, paid attach, annual paid yield, filled ads per free user, eCPM, IAP buyer share,
# annual orders per buyer, price per order, tests, realized test fee, residual revenue.
$languageInput = @{
    A = @'
1 171 .089 85 200 3.35 .034 2 3.5 .62 68 6
3 225 .098 83 215 3.5 .037 2 3.55 .67 69 7
5 280 .105 82 220 3.55 .040 2 3.60 .74 70 8
8 365 .112 86 227 3.70 .041 2.1 3.65 .90 71 9
10 420 .115 89 230 3.82 .040 2 3.65 1.00 72 10
14 512 .119 94 230 3.95 .041 2 3.85 1.20 76 13
17 557 .120 99 230 4.12 .041 2 4.05 1.28 79 15
20 584 .120 104 230 4.32 .041 2 4.25 1.34 83 17
'@
    C = @'
1 159 .084 83 199 3.30 .031 2 3.45 .61 68 5
3 150 .076 75 195 3.15 .029 2 3.40 .59 68 4
5 145 .070 71 190 3.02 .028 2 3.40 .58 69 4
8 132 .065 68 185 3.00 .028 2 3.45 .58 70 4
9 133 .065 69 185 3.04 .028 2 3.50 .59 71 4
10 135 .065 70 185 3.08 .028 2 3.55 .60 72 4
'@
    E = @'
1 165 .087 83 200 3.32 .032 2 3.45 .62 68 5
3 150 .081 78 192 3.20 .032 2 3.45 .64 68 5
5 160 .085 78 196 3.35 .033 2 3.50 .67 69 6
8 190 .089 83 201 3.49 .034 2 3.58 .70 70 7
9 200 .0895 84 202 3.53 .034 2 3.60 .71 71 7
10 205 .090 85 203 3.55 .034 2 3.62 .72 72 7
'@
}
$adjacentInput = @'
1 3 .060 77 180 3.30 .034 2 3.50 0 0 0
3 25 .074 78 190 3.50 .036 2 3.60 0 0 0
5 65 .080 78 205 3.70 .039 2 3.75 0 0 0
8 120 .094 82 215 3.85 .040 2 3.90 0 0 0
10 170 .100 85 215 3.88 .041 2 3.95 0 0 0
14 245 .105 92 218 4.00 .041 2 4.20 0 0 0
17 275 .105 98 220 4.12 .041 2 4.40 0 0 0
20 290 .105 105 220 4.30 .041 2 4.65 0 0 0
'@

# Year, billing fee, hosting/user, AI/user, support/user, ad cost share, cost/test,
# cash expense ratios for R&D, marketing and admin, SBC ratio, D&A ratio,
# physical and software capex ratios, acquisition ratio, deferred sub ratio, AR/revenue.
$costInput = @{
    A = @'
1 .176 .58 .24 .115 .032 22 .205 .125 .117 .140 .016 .020 .010 .008 .500 .132
3 .169 .55 .28 .118 .032 22 .192 .120 .104 .126 .015 .014 .010 .007 .490 .129
5 .163 .54 .30 .121 .033 23 .184 .114 .094 .114 .014 .012 .009 .006 .480 .126
10 .153 .58 .32 .135 .033 24 .171 .111 .085 .099 .013 .010 .009 .003 .470 .121
14 .149 .60 .34 .146 .034 25 .174 .117 .084 .094 .013 .010 .009 .003 .455 .117
20 .145 .64 .37 .158 .034 27 .180 .122 .086 .090 .013 .010 .009 .002 .440 .112
'@
    C = @'
1 .176 .59 .27 .118 .032 22 .218 .137 .120 .141 .016 .020 .010 .006 .480 .132
3 .173 .59 .32 .120 .033 23 .217 .153 .121 .140 .019 .015 .011 .003 .448 .135
5 .170 .57 .32 .119 .034 24 .199 .145 .114 .127 .020 .013 .011 .002 .425 .134
7 .164 .52 .29 .113 .034 25 .180 .130 .102 .113 .018 .011 .010 .001 .412 .128
10 .160 .50 .28 .113 .035 26 .171 .120 .093 .104 .017 .011 .009 .001 .405 .124
'@
    E = @'
1 .172 .58 .24 .115 .032 22 .212 .139 .119 .140 .016 .020 .010 .007 .480 .129
3 .150 .58 .26 .122 .034 23 .216 .150 .125 .134 .019 .016 .012 .004 .447 .118
5 .140 .57 .27 .126 .034 24 .203 .141 .115 .120 .018 .013 .011 .003 .440 .108
8 .131 .58 .29 .135 .034 25 .186 .126 .101 .108 .016 .012 .010 .002 .430 .103
10 .129 .59 .30 .140 .034 26 .182 .121 .096 .103 .015 .011 .010 .002 .425 .101
'@
}

# Model levers and ranges for independent endpoint runs. Values are defaults until evidence changes them.
$levers = [ordered]@{
    CoreReach=420d; CoreAttach=0.115d; CoreYield=89d; ProductRD=0.18d; CoreSBC=0.09d;
    AdjacentReach=170d; AdjacentAttach=0.10d; AdjacentYield=85d; AdjacentRD=0.028d;
    Billing=0.145d; AI=0.37d; Hosting=0.64d; Support=0.158d; AdYield=3.82d; IAPBuyers=0.040d;
    TestVolume=1d; TestPrice=72d; Sales=0.122d; Admin=0.086d; Capex=0.019d; Amort=0.013d;
    Deferred=0.44d; AR=0.112d; Acquisitions=0.002d; Tax=0.24d; TaxPool=65d; OpCash=60d;
    MatureGrowth=0.025d; SubstitutionReach=135d; DistributionReach=205d
}
$ranges = [ordered]@{
    CoreReach=@(315d,500d); CoreAttach=@(.085d,.145d); CoreYield=@(74d,105d);
    ProductRD=@(.135d,.225d); CoreSBC=@(.06d,.135d); AdjacentReach=@(85d,250d);
    AdjacentAttach=@(.06d,.13d); AdjacentYield=@(70d,100d); AdjacentRD=@(.012d,.06d);
    Billing=@(.108d,.190d); AI=@(.20d,.64d); Hosting=@(.46d,.85d); Support=@(.10d,.23d);
    AdYield=@(2.90d,4.65d); IAPBuyers=@(.025d,.062d); TestVolume=@(.65d,1.45d); TestPrice=@(63d,86d);
    Sales=@(.096d,.153d); Admin=@(.065d,.113d); Capex=@(.013d,.031d); Amort=@(.008d,.019d);
    Deferred=@(.34d,.51d); AR=@(.080d,.150d); Acquisitions=@(0d,.012d); Tax=@(.21d,.28d);
    TaxPool=@(35d,95d); OpCash=@(38d,90d); MatureGrowth=@(.015d,.035d);
    SubstitutionReach=@(105d,170d); DistributionReach=@(165d,255d)
}
