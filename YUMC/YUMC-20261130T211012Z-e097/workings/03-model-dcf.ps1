# Yum China FCFE model as of November 30, 2026. USD millions except counts, ratios and USD/share.
$ErrorActionPreference = 'Stop'

# Treasury November 30 par yield and Damodaran November 1 adjusted-payout premium.
$treasury = [decimal]0.0493
$erp = [decimal]0.0441
$shares = [decimal]335.908655
$valuationDate = [datetime]'2026-11-30'
$tax = [decimal]0.275
$nciRate = [decimal]0.056
$minimumCash = [decimal]535
$restrictedStoredValueDeposit = [decimal]21
$trappedCashProxy = [decimal]649
$meituan = [decimal]39
$taxCashHistory = [decimal[]](370,393,324,311,266)
$pretaxHistory = [decimal[]](1358,1331,1226,1269,1152)

# Q3 2026 10-Q pp. 5-6 and Notes 7, 9, 10 and 11.
$bs = [ordered]@{
    Cash=535; ShortDeposits=1132; LongDeposits=670; EquityInvestments=390
    Receivables=117; Inventory=434; Prepaids=390; Payables=2234; TaxPayable=135
    CapexPayable=133; Fixed=2660; Goodwill=2046; Intangibles=1416
    RightOfUse=2072; CurrentOperatingLease=425; LongOperatingLease=1709
    CurrentFinanceLease=6; LongFinanceLease=47; BankDebt=1549
    OtherAssets=379; DeferredTaxAssets=166; DeferredTaxLiabilities=468; OtherLiabilities=169
    CommonEquity=5361; MinorityEquity=735; PizzaBrand=1264
}
# Q3 10-Q MD&A and FY2025 Form 10-K. Segment order: KFC owned/other, Pizza owned/other,
# All Other external, corporate external. Corporate segment includes procurement.
$ytdRevenue = [decimal[]](7251,137,1885,28,168,417)
$q425Revenue = [decimal[]](2087,38,529,11,53,105)
$q426Growth = [decimal[]](0.075,0.30,0.055,0.45,0.20,0.32)
$yearEnd25 = [decimal[]](11032,1965,3830,338)
$sep26 = [decimal[]](11749,2558,4136,604)
$q4NewCore = [decimal[]](393,180)
$q4FranchiseMix = [decimal]0.45
$otherYearEnd26 = [decimal]930
$q4UnitShareOpenedByNov = [decimal]0.30
$decShareQ4 = [decimal]1 / [decimal]3
$janNovShareAnnual = [decimal]11 / [decimal]12
$q425BaseOpMargin = [decimal]187 / [decimal]2823
$q426FullQuarterPizzaRoyaltySaving = [decimal]0.027
$fy26Capex = [decimal]650
$ytd26Capex = [decimal]417
$q426DA = [decimal]122
$q426WC = [decimal]90
$q426GrossInterest = [decimal]8
$q426NonOperatingPretaxIncome = [decimal]15
$q426Sbc = [decimal]11
$q426MinorityIncomeAndDistributions = [decimal]14
$capitalReturnTarget = [decimal]1500
$capitalReturnsYtd = [decimal]1080
$decDividend = [decimal]98
# Cash used through November is an allocation of the implied Q4 envelope, not an execution disclosure.
$octNovBuybackFraction = [decimal]2 / [decimal]3

# Anchor columns P1, P4, P7, P10. Percent inputs below are entered as decimals.
# Core growth is fiscal FY27 in first column and rolling year end in later columns.
# KFC/PH Vol and Ticket are like-for-like; FloorMix adjusts for average unit maturation/site mix.
# The four unit growth series are total net openings split by the marginal franchise mix.
$case = [ordered]@{
 A = @{
   Probability=[decimal]0.60; G=[decimal]0.0225; R=[decimal]0.14; Fade=4
   Kg=0.100,0.084,0.039,0.018; Pg=0.125,0.100,0.050,0.022
   Kfr=0.47,0.47,0.46,0.45; Pfr=0.48,0.49,0.48,0.46
   Kv=0.030,0.026,0.019,0.015; Kt=-0.015,-0.007,0.001,0.009; Km=-0.014,-0.012,-0.008,-0.007
   Pv=0.044,0.032,0.022,0.016; Pt=-0.028,-0.009,0.003,0.007; Pm=-0.016,-0.013,-0.008,-0.006
   Kff=-0.02,-0.015,-0.005,0.003; Pff=-0.03,-0.020,-0.006,0.002; Ct=-0.018,-0.012,-0.006,0.005; Og=0.07,0.055,0.035,0.023
   Kfood=0.307,0.310,0.313,0.314; Klabor=0.268,0.267,0.268,0.269; Kocc=0.248,0.243,0.243,0.244
   Pfood=0.335,0.332,0.332,0.334; Plabor=0.275,0.273,0.274,0.276; Pocc=0.238,0.235,0.235,0.236
   Ksupport=0.032,0.031,0.031,0.032; Psupport=0.050,0.047,0.046,0.047
   KfcContribution=0.36,0.38,0.38,0.37; PhContribution=0.30,0.32,0.33,0.33
   CorporateTake=0.06,0.06,0.06,0.06; CorporateGna=0.0167,0.0157,0.0154,0.0156; OtherMargin=0.00,0.03,0.04,0.04
   Maintain=0.026,0.0285,0.039,0.047; SupportCapex=0.0045,0.0045,0.0045,0.0045
   DA=0.0355,0.0340,0.0340,0.0345; WC=-0.051,-0.051,-0.050,-0.050
   Interest=0.0275,0.030,0.030,0.030
 }
 B = @{
   Probability=[decimal]0.20; G=[decimal]0.0225; R=[decimal]0.165; Fade=7
   Kg=0.117,0.103,0.055,0.020; Pg=0.145,0.130,0.065,0.026
   Kfr=0.63,0.68,0.68,0.65; Pfr=0.65,0.70,0.70,0.67
   Kv=0.031,0.029,0.020,0.016; Kt=-0.014,-0.006,0.004,0.010; Km=-0.010,-0.008,-0.005,-0.005
   Pv=0.044,0.036,0.025,0.018; Pt=-0.026,-0.009,0.004,0.009; Pm=-0.012,-0.010,-0.006,-0.005
   Kff=-0.035,-0.025,-0.010,0.004; Pff=-0.045,-0.03,-0.014,0.004; Ct=-0.030,-0.021,-0.009,0.006; Og=0.075,0.065,0.039,0.026
   Kfood=0.3065,0.308,0.309,0.312; Klabor=0.267,0.264,0.264,0.265; Kocc=0.248,0.241,0.240,0.241
   Pfood=0.334,0.330,0.329,0.332; Plabor=0.275,0.271,0.270,0.272; Pocc=0.237,0.232,0.232,0.234
   Ksupport=0.032,0.031,0.031,0.032; Psupport=0.050,0.047,0.046,0.047
   KfcContribution=0.36,0.40,0.42,0.41; PhContribution=0.30,0.35,0.38,0.37
   CorporateTake=0.06,0.07,0.075,0.075; CorporateGna=0.0168,0.0156,0.0150,0.0150; OtherMargin=0.00,0.03,0.04,0.04
   Maintain=0.026,0.028,0.037,0.043; SupportCapex=0.005,0.0055,0.0065,0.0080
   DA=0.0350,0.0330,0.0320,0.0325; WC=-0.051,-0.052,-0.053,-0.053
   Interest=0.0275,0.029,0.029,0.029
 }
 C = @{
   Probability=[decimal]0.15; G=[decimal]0.0175; R=[decimal]0.115; Fade=4
   Kg=0.086,0.042,0.020,0.010; Pg=0.100,0.050,0.026,0.014
   Kfr=0.45,0.46,0.48,0.46; Pfr=0.46,0.48,0.49,0.47
   Kv=0.022,0.016,0.010,0.012; Kt=-0.025,-0.019,-0.004,0.006; Km=-0.016,-0.009,-0.006,-0.003
   Pv=0.032,0.019,0.013,0.014; Pt=-0.044,-0.023,-0.006,0.004; Pm=-0.020,-0.012,-0.006,-0.004
   Kff=-0.038,-0.032,-0.012,0.004; Pff=-0.041,-0.036,-0.015,0.002; Ct=-0.026,-0.020,-0.009,0.002; Og=0.05,0.034,0.023,0.017
   Kfood=0.313,0.320,0.319,0.319; Klabor=0.271,0.279,0.277,0.278; Kocc=0.252,0.264,0.263,0.263
   Pfood=0.342,0.350,0.348,0.347; Plabor=0.285,0.290,0.289,0.288; Pocc=0.245,0.256,0.256,0.257
   Ksupport=0.033,0.034,0.034,0.034; Psupport=0.051,0.052,0.051,0.051
   KfcContribution=0.35,0.34,0.34,0.34; PhContribution=0.29,0.27,0.28,0.28
   CorporateTake=0.06,0.055,0.055,0.055; CorporateGna=0.017,0.017,0.0167,0.0165; OtherMargin=0.00,0.00,0.01,0.02
   Maintain=0.026,0.030,0.038,0.0425; SupportCapex=0.0050,0.0065,0.0055,0.0045
   DA=0.036,0.036,0.035,0.035; WC=-0.051,-0.045,-0.043,-0.043
   Interest=0.03,0.034,0.035,0.035
 }
 D = @{
   Probability=[decimal]0.03; G=[decimal]0.015; R=[decimal]0.105; Fade=9
   Kg=0.012,-0.003,0.000,-0.008,0.010; Pg=0.086,0.064,0.044,0.035,0.024
   Kfr=0.47,0.50,0.48,0.55,0.43; Pfr=0.49,0.50,0.49,0.49,0.48
   Kv=0.002,0.000,0.006,-0.025,0.012; Kt=-0.030,-0.023,-0.018,-0.035,0.004; Km=-0.010,-0.008,-0.007,-0.011,-0.005
   Pv=0.030,0.025,0.022,0.020,0.017; Pt=-0.005,0.001,0.004,0.004,0.007; Pm=-0.012,-0.009,-0.008,-0.008,-0.006
   Kff=-0.04,-0.03,-0.018,-0.05,0.002; Pff=-0.02,-0.010,-0.006,-0.006,0.004; Ct=-0.02,-0.016,-0.009,-0.045,0.001; Og=0.045,0.032,0.026,0.022,0.020
   Kfood=0.315,0.317,0.317,0.323,0.321; Klabor=0.271,0.275,0.275,0.282,0.278; Kocc=0.251,0.254,0.254,0.267,0.262
   Pfood=0.333,0.332,0.333,0.334,0.334; Plabor=0.274,0.274,0.275,0.275,0.275; Pocc=0.236,0.235,0.235,0.236,0.236
   Ksupport=0.033,0.034,0.035,0.038,0.035; Psupport=0.048,0.047,0.046,0.047,0.047
   KfcContribution=0.36,0.35,0.34,0.30,0.33; PhContribution=0.31,0.33,0.33,0.33,0.33
   CorporateTake=0.06,0.058,0.057,0.055,0.055; CorporateGna=0.0165,0.0167,0.0172,0.0180,0.0170; OtherMargin=0.02,0.03,0.04,0.04,0.04
   Maintain=0.032,0.036,0.037,0.037,0.0435; SupportCapex=0.0045,0.0045,0.0045,0.004,0.004
   DA=0.035,0.035,0.035,0.035,0.035; WC=-0.050,-0.048,-0.047,-0.041,-0.041
   Interest=0.031,0.033,0.034,0.040,0.040
 }
}
$yearsNormal = [int[]](1,4,7,10)
$yearsD = [int[]](3,6,8,9,10)
$franchiseStoreSalesRatioForKpi = [decimal]0.50
$buildCost = [decimal[]](0.194,0.149)
$buildInflation = [decimal]0.02
$sbcRate = [decimal]0.0034
$normalAcquisitions = [decimal]0
# Distress assumptions. Percentage recoveries are judgment, not observed bankruptcy results.
$eProbability = [decimal]0.02
$distress = @{
    Cash=0.65; Receivables=0.75; Inventory=0.45; Prepaids=0.10; Fixed=0.30
    PizzaBrand=0.40; QuotedInvestment=0.75; OtherStakeProceeds=75; KfcTransferPremium=650
    PayablesClaim=0.80; OperatingLeaseClaim=0.40; Administration=100
}

if (([decimal]121 / ([decimal]1.1 * [decimal]1.1)) -ne [decimal]100) { throw 'Decimal discount check failed' }
$r = $treasury + $erp
$sepDebt = [decimal]$bs.BankDebt + $bs.CurrentFinanceLease + $bs.LongFinanceLease
$sepLiquid = [decimal]$bs.Cash + $bs.ShortDeposits + $bs.LongDeposits
$sepNwc = [decimal]$bs.Receivables + $bs.Inventory + $bs.Prepaids -
    ($bs.Payables - $bs.CurrentOperatingLease - $bs.CurrentFinanceLease - $bs.CapexPayable)
$opLease = [decimal]$bs.CurrentOperatingLease + $bs.LongOperatingLease
$otherNet = [decimal]$bs.RightOfUse - $opLease + $bs.OtherAssets + $bs.DeferredTaxAssets -
    $bs.OtherLiabilities - $bs.DeferredTaxLiabilities - $bs.CapexPayable - $bs.TaxPayable + $restrictedStoredValueDeposit
$goodwillAndBrand = [decimal]$bs.Goodwill + $bs.Intangibles
$sepIc = $minimumCash + $sepNwc + $bs.Fixed + $goodwillAndBrand + $otherNet
$sepIcCheck = [decimal]$bs.CommonEquity + $bs.MinorityEquity + $sepDebt - $sepLiquid - $bs.EquityInvestments + $minimumCash + $restrictedStoredValueDeposit
if ($sepIc -ne $sepIcCheck) { throw 'September invested capital mismatch' }
$leverage = $sepDebt / $sepIc

$q4 = [decimal[]](0,0,0,0,0,0)
$fy26 = [decimal[]](0,0,0,0,0,0)
$q4Total = [decimal]0
$fy26Total = [decimal]0
for ($i=0; $i -lt $q4.Count; $i++) {
    $q4[$i] = $q425Revenue[$i] * ([decimal]1 + $q426Growth[$i])
    $fy26[$i] = $ytdRevenue[$i] + $q4[$i]
    $q4Total += $q4[$i]
    $fy26Total += $fy26[$i]
}
if (([decimal]9171 - $ytdRevenue[0] - $ytdRevenue[2]) -ne [decimal]35) {
    throw 'Check 9M core versus All Other company sales input'
}
$q4Ebit = $q4Total * $q425BaseOpMargin + $q4[2] * $q426FullQuarterPizzaRoyaltySaving
$q4Capex = $fy26Capex - $ytd26Capex
$preDateQuarter = [decimal]1 - $decShareQ4
$nearCashInvestment = $q426DA - $q4Capex - $q426WC
$stubActualCash = $preDateQuarter * (($q4Ebit - $q426GrossInterest + $q426NonOperatingPretaxIncome) *
    ([decimal]1 - $tax) - $q426MinorityIncomeAndDistributions + $q426Sbc + $nearCashInvestment)
$stubBuybacks = ($capitalReturnTarget - $capitalReturnsYtd - $decDividend) * $octNovBuybackFraction
$novLiquid = $sepLiquid + $stubActualCash - $stubBuybacks
$excessAssets = $novLiquid - $minimumCash - $restrictedStoredValueDeposit - $trappedCashProxy + $meituan
$startNwc = $sepNwc + $preDateQuarter * $q426WC
$startFixed = [decimal]$bs.Fixed + $preDateQuarter * ($q4Capex - $q426DA)
$startIc = $minimumCash + $startNwc + $startFixed + $goodwillAndBrand + $otherNet
$startCommon = $startIc - $sepDebt - $bs.MinorityEquity
$yearEnd26 = [decimal[]](
    ($sep26[0] + $q4NewCore[0]*([decimal]1-$q4FranchiseMix)),
    ($sep26[1] + $q4NewCore[0]*$q4FranchiseMix),
    ($sep26[2] + $q4NewCore[1]*([decimal]1-$q4FranchiseMix)),
    ($sep26[3] + $q4NewCore[1]*$q4FranchiseMix)
)
$nov26Units = [decimal[]](0,0,0,0)
for ($i=0; $i -lt 4; $i++) {
    $nov26Units[$i] = $sep26[$i] + ($yearEnd26[$i] - $sep26[$i]) * $q4UnitShareOpenedByNov
}
$nov26Revenue = $fy26Total - $q4Total*$decShareQ4 + [decimal]2823*$decShareQ4
$cashReserveRatio = $minimumCash / $nov26Revenue

function Get-Assumption($id, $key, $year) {
    if ($id -eq 'D' -and $year -le 2) { $id = 'A' }
    $ys = $yearsNormal
    if ($id -eq 'D') { $ys = $yearsD }
    $v = $case[$id][$key]
    for ($j=1; $j -lt $ys.Length; $j++) {
        if ($year -le $ys[$j]) {
            $weight = ([decimal]$year - $ys[$j-1]) / ([decimal]$ys[$j] - $ys[$j-1])
            return [decimal]$v[$j-1] + $weight * ([decimal]$v[$j] - [decimal]$v[$j-1])
        }
    }
    return [decimal]$v[-1]
}

function Get-OperatingProfit($id,$year,[decimal[]]$rev) {
    $kr = $rev[0]+$rev[1]
    $pr = $rev[2]+$rev[3]
    $total = $kr + $pr + $rev[4] + $rev[5]
    $kFood = $rev[0] * (Get-Assumption $id Kfood $year)
    $pFood = $rev[2] * (Get-Assumption $id Pfood $year)
    $kLabor = $rev[0] * (Get-Assumption $id Klabor $year)
    $pLabor = $rev[2] * (Get-Assumption $id Plabor $year)
    $kOcc = $rev[0] * (Get-Assumption $id Kocc $year)
    $pOcc = $rev[2] * (Get-Assumption $id Pocc $year)
    $kEbit = $rev[0]-$kFood-$kLabor-$kOcc +
        $rev[1]*(Get-Assumption $id KfcContribution $year) - $kr*(Get-Assumption $id Ksupport $year)
    $pEbit = $rev[2]-$pFood-$pLabor-$pOcc +
        $rev[3]*(Get-Assumption $id PhContribution $year) - $pr*(Get-Assumption $id Psupport $year)
    $otherEbit = $rev[4]*(Get-Assumption $id OtherMargin $year)
    $corpEbit = $rev[5]*(Get-Assumption $id CorporateTake $year) - $total*(Get-Assumption $id CorporateGna $year)
    # SBC is inside the expense ratios, so this separately disclosed model attribution is not deducted again.
    [pscustomobject]@{K=$kEbit; P=$pEbit; Other=$otherEbit; Corp=$corpEbit; Total=$kEbit+$pEbit+$otherEbit+$corpEbit
      Food=$kFood+$pFood; Labor=$kLabor+$pLabor; Occupancy=$kOcc+$pOcc; Sbc=$total*$sbcRate}
}

function Invoke-Scenario($id,[decimal]$discountRate,[string]$mode='Base') {
    $rows = [System.Collections.Generic.List[object]]::new()
    $units = [decimal[]]$nov26Units.Clone()
    $previousRev = [decimal[]](0,0,0,0,0,0)
    $previousAverage = [decimal[]](0,0,0,0)
    $oldDebt = $sepDebt
    $oldNwc=$startNwc
    $oldCash=$minimumCash
    $fixed=$startFixed
    $common=$startCommon
    $discount=[decimal]1
    $pv=[decimal]0
    $unitBuildPrice=[decimal[]]$buildCost.Clone()
    $lastRevenue=$nov26Revenue
    $l = $leverage
    if ($mode -eq 'NoBorrow') { $l=[decimal]0 }
    $fy27Check=$null
    for ($yr=1; $yr -le 10; $yr++) {
        $start = $units
        $basis = $start
        if ($yr -eq 1) { $basis=$yearEnd26 }
        $kn = ($basis[0]+$basis[1])*(Get-Assumption $id Kg $yr)
        $pn = ($basis[2]+$basis[3])*(Get-Assumption $id Pg $yr)
        $kmix = Get-Assumption $id Kfr $yr
        $pmix = Get-Assumption $id Pfr $yr
        $newUnits = [decimal[]](($kn*([decimal]1-$kmix)),($kn*$kmix),($pn*([decimal]1-$pmix)),($pn*$pmix))
        $units = [decimal[]](0,0,0,0)
        $avg = [decimal[]](0,0,0,0)
        $fyAvg26 = [decimal[]](0,0,0,0)
        $fyAvg27 = [decimal[]](0,0,0,0)
        for ($i=0; $i -lt 4; $i++) {
            if ($yr -eq 1) {
                $units[$i]=$basis[$i]+$newUnits[$i]*$janNovShareAnnual
                $fyAvg26[$i]=($yearEnd25[$i]+$yearEnd26[$i])/[decimal]2
                $fyAvg27[$i]=$yearEnd26[$i]+$newUnits[$i]/[decimal]2
            } else { $units[$i]=$start[$i]+$newUnits[$i] }
            $avg[$i]=($start[$i]+$units[$i])/[decimal]2
        }
        $ks=([decimal]1+(Get-Assumption $id Kv $yr))*([decimal]1+(Get-Assumption $id Kt $yr))
        $ps=([decimal]1+(Get-Assumption $id Pv $yr))*([decimal]1+(Get-Assumption $id Pt $yr))
        $yields=[decimal[]](
            ($ks*([decimal]1+(Get-Assumption $id Km $yr))),
            ([decimal]1+(Get-Assumption $id Kff $yr)),
            ($ps*([decimal]1+(Get-Assumption $id Pm $yr))),
            ([decimal]1+(Get-Assumption $id Pff $yr))
        )
        $otherGrowth = Get-Assumption $id Og $yr
        $procYield = Get-Assumption $id Ct $yr
        $rev=[decimal[]](0,0,0,0,0,0)
        $map=[int[]](0,1,2,3)
        if ($yr -eq 1) {
            $fy27=[decimal[]](0,0,0,0,0,0)
            for ($i=0; $i -lt 4; $i++) {
                $s=$map[$i]
                $fy27[$s]=$fy26[$s]*$fyAvg27[$i]/$fyAvg26[$i]*$yields[$i]
            }
            $fy27[4]=$fy26[4]*([decimal]1+$otherGrowth)
            $fy27[5]=$fy26[5]*($fyAvg27[1]+$fyAvg27[3])/($fyAvg26[1]+$fyAvg26[3])*([decimal]1+$procYield)
            for ($i=0; $i -lt $rev.Length; $i++) { $rev[$i]=$q4[$i]*$decShareQ4+$fy27[$i]*$janNovShareAnnual }
            $op27=Get-OperatingProfit $id 1 $fy27
            $fiscalRevenue=$fy27[0]+$fy27[1]+$fy27[2]+$fy27[3]+$fy27[4]+$fy27[5]
            $fiscalCapex=$fy27[0]*(Get-Assumption $id Maintain 1)+$fy27[2]*(Get-Assumption $id Maintain 1)+
                $fiscalRevenue*(Get-Assumption $id SupportCapex 1)+
                [Math]::Max([decimal]0,$newUnits[0])*$unitBuildPrice[0]+[Math]::Max([decimal]0,$newUnits[2])*$unitBuildPrice[1]
            $fy27Check=[pscustomobject]@{KOwn=$fy27[0]; KFr=$fy27[1]; POwn=$fy27[2]; PFr=$fy27[3]; Other=$fy27[4]; Corp=$fy27[5]
                Revenue=$fiscalRevenue; EBIT=$op27.Total; Capex=$fiscalCapex; DA=$fiscalRevenue*(Get-Assumption $id DA 1); NetCoreUnits=$kn+$pn}
            $capex=$q4Capex*$decShareQ4+$fiscalCapex*$janNovShareAnnual
            $da=$q426DA*$decShareQ4+$fy27Check.DA*$janNovShareAnnual
            $ebit=$q4Ebit*$decShareQ4+$op27.Total*$janNovShareAnnual
            $kEbit=(($q425Revenue[0]+$q425Revenue[1]) * [decimal]223 / [decimal]2125)*
                ($q4[0]+$q4[1])/([decimal]2125)*$decShareQ4+$op27.K*$janNovShareAnnual
            $nci=$q426MinorityIncomeAndDistributions*$decShareQ4+$op27.K*$nciRate*$janNovShareAnnual
        } else {
            for ($i=0; $i -lt 4; $i++) {
                $s=$map[$i]
                $rev[$s]=$previousRev[$s]*$avg[$i]/$previousAverage[$i]*$yields[$i]
            }
            $rev[4]=$previousRev[4]*([decimal]1+$otherGrowth)
            $rev[5]=$previousRev[5]*($avg[1]+$avg[3])/($previousAverage[1]+$previousAverage[3])*([decimal]1+$procYield)
            $op=Get-OperatingProfit $id $yr $rev
            $ebit=$op.Total
            $kEbit=$op.K
            $nci=$kEbit*$nciRate
            $periodRevenue=$rev[0]+$rev[1]+$rev[2]+$rev[3]+$rev[4]+$rev[5]
            $capex=($rev[0]+$rev[2])*(Get-Assumption $id Maintain $yr)+
                $periodRevenue*(Get-Assumption $id SupportCapex $yr)+
                [Math]::Max([decimal]0,$newUnits[0])*$unitBuildPrice[0]+[Math]::Max([decimal]0,$newUnits[2])*$unitBuildPrice[1]
            $da=$periodRevenue*(Get-Assumption $id DA $yr)
        }
        $revenue=$rev[0]+$rev[1]+$rev[2]+$rev[3]+$rev[4]+$rev[5]
        $nwcRatio = Get-Assumption $id WC $yr
        if ($mode -eq 'Hold' -and $yr -gt $case[$id].Fade) {
            $p=$rows[$case[$id].Fade-1]
            $ebit=$p.Margin*$revenue
            $capex=$p.Capex/$p.Revenue*$revenue
            $da=$p.DA/$p.Revenue*$revenue
            $nwcRatio=$p.Nwc/$p.Revenue
        }
        $opCash=$cashReserveRatio*$revenue
        $nwc=$nwcRatio*$revenue
        $deltaWc=$nwc-$oldNwc+$opCash-$oldCash
        $invest=$capex-$da+$deltaWc+$normalAcquisitions
        $newDebt=$l*$invest
        $rate=Get-Assumption $id Interest $yr
        $interest=$oldDebt*$rate
        $taxExpense=($ebit-$interest)*$tax
        $commonIncome=$ebit-$interest-$taxExpense-$nci
        $fcfe=$commonIncome-$invest+$newDebt
        $debt=$oldDebt+$newDebt
        $fixed+=$capex-$da
        $brand=$goodwillAndBrand
        $ic=$opCash+$nwc+$fixed+$brand+$otherNet
        $common+=$commonIncome-$fcfe
        $difference=$ic-$debt-$bs.MinorityEquity-$common
        if ([Math]::Abs($difference) -gt [decimal]0.000001) { throw "Balance mismatch for $id year $yr : $difference" }
        if ($debt -lt 0) { throw "Negative funding balance in $id" }
        $discount*=([decimal]1+$discountRate)
        $pv+=$fcfe/$discount
        $rows.Add([pscustomobject]@{
            Year=$yr; End=$valuationDate.AddYears($yr).ToString('yyyy-MM-dd'); Revenue=$revenue
            K=$rev[0]+$rev[1]; P=$rev[2]+$rev[3]; KOwn=$rev[0]; KFr=$rev[1]; POwn=$rev[2]; PFr=$rev[3]; Other=$rev[4]; Corp=$rev[5]
            KUnits=$units[0]+$units[1]; PUnits=$units[2]+$units[3]; KFUnits=$units[1]; PFUnits=$units[3]
            KSss=$ks-1; PSss=$ps-1; Growth=$revenue/$lastRevenue-1
            KSystemProxy=$rev[0]*([decimal]1+$franchiseStoreSalesRatioForKpi*$avg[1]/$avg[0])
            Ebit=$ebit; Margin=$ebit/$revenue; Sbc=$revenue*$sbcRate; Interest=$interest; Tax=$taxExpense; Nci=$nci; NI=$commonIncome
            DA=$da; Capex=$capex; DeltaWC=$deltaWc; OtherInvest=$normalAcquisitions; Invest=$invest; Borrow=$newDebt; FCFE=$fcfe
            Cash=$opCash; Nwc=$nwc; Fixed=$fixed; Brand=$brand; OtherNet=$otherNet; IC=$ic; Debt=$debt; Minority=$bs.MinorityEquity; Common=$common
        })
        $oldDebt=$debt
        $oldNwc=$nwc
        $oldCash=$opCash
        $previousRev=$rev
        $previousAverage=$avg
        $lastRevenue=$revenue
        for ($i=0; $i -lt 2; $i++) { $unitBuildPrice[$i]*=([decimal]1+$buildInflation) }
    }
    $last=$rows[9]
    $kpiFirst=[decimal]0
    $kpiSecond=[decimal]0
    if ($id -eq 'D') {
        for ($i=2; $i -le 6; $i++) { $kpiFirst += $rows[$i].KSystemProxy }
        for ($i=3; $i -le 7; $i++) { $kpiSecond += $rows[$i].KSystemProxy }
        $kpiFirst/=[decimal]5
        $kpiSecond/=[decimal]5
        if ($kpiFirst -ge $rows[1].KSystemProxy -or $kpiSecond -ge $rows[2].KSystemProxy) {
            throw ('D does not breach the two contract proxy tests: {0:N2}/{1:N2} and {2:N2}/{3:N2}' -f $kpiFirst,$rows[1].KSystemProxy,$kpiSecond,$rows[2].KSystemProxy)
        }
    }
    if ([Math]::Abs($last.Growth - $case[$id].G) -gt [decimal]0.02) { throw "Terminal revenue growth too far from g for $id" }
    $g=$case[$id].G
    $returnNew=$case[$id].R
    if ($g -ge $discountRate) { throw 'Discount rate must exceed g' }
    $ebit11=$last.Ebit*([decimal]1+$g)
    $nopat11=$ebit11*([decimal]1-$tax)
    $int11=$last.Debt*(Get-Assumption $id Interest 10)
    $ni11=($ebit11-$int11)*([decimal]1-$tax)-$last.Nci*([decimal]1+$g)
    $invest11=$g/$returnNew*$nopat11
    $borrow11=$invest11*$l
    $fcfe11=$ni11-$invest11+$borrow11
    $tv=$fcfe11/($discountRate-$g)
    $pvTv=$tv/$discount
    $unfloored=($pv+$pvTv+$excessAssets)/$shares
    [pscustomobject]@{
        ID=$id; Rows=$rows; FY27=$fy27Check; KPI1=$kpiFirst; KPI2=$kpiSecond; G=$g; R=$returnNew; Reinvest=$g/$returnNew; NOPAT11=$nopat11; NI11=$ni11
        Investment11=$invest11; Borrow11=$borrow11; FCFE11=$fcfe11; TV=$tv; PvTv=$pvTv; PvCash=$pv
        Unfloored=$unfloored; Value=[Math]::Max([decimal]0,$unfloored); Margin10=$last.Margin
    }
}

$eAssets=[ordered]@{
    Cash=$novLiquid*[decimal]$distress.Cash
    Receivables=$bs.Receivables*[decimal]$distress.Receivables
    Inventory=$bs.Inventory*[decimal]$distress.Inventory
    Prepaids=$bs.Prepaids*[decimal]$distress.Prepaids
    Fixed=$startFixed*[decimal]$distress.Fixed
    PizzaBrand=$bs.PizzaBrand*[decimal]$distress.PizzaBrand
    QuotedInvestment=$meituan*[decimal]$distress.QuotedInvestment
    OtherStakeProceeds=[decimal]$distress.OtherStakeProceeds
    KfcTransferPremium=[decimal]$distress.KfcTransferPremium
}
$eClaims=[ordered]@{
    Debt=$sepDebt
    Payables=($bs.Payables-$bs.CurrentOperatingLease-$bs.CurrentFinanceLease)*[decimal]$distress.PayablesClaim
    Taxes=[decimal]$bs.TaxPayable
    OperatingLease=$opLease*[decimal]$distress.OperatingLeaseClaim
    OtherLiabilities=[decimal]$bs.OtherLiabilities
    Administration=[decimal]$distress.Administration
}
$eResidual=[decimal]0
foreach ($v in $eAssets.Values) { $eResidual += $v }
foreach ($v in $eClaims.Values) { $eResidual -= $v }
$eUnfloored=$eResidual/([decimal]1+$r)/$shares
$eValue=[Math]::Max([decimal]0,$eUnfloored)

function Write-CsvRows($rows, [string[]]$fields) {
    Write-Output ($fields -join '|')
    foreach ($row in $rows) {
        $result = foreach ($field in $fields) {
            $v=$row.$field
            if ($v -is [decimal]) { $v.ToString('0.0000',[cultureinfo]::InvariantCulture) } else { $v }
        }
        Write-Output ($result -join '|')
    }
}

[pscustomobject]@{R=$r; Shares=$shares; L=$leverage; ExcessAssets=$excessAssets; SepIC=$sepIc; SepDebt=$sepDebt
    SepNwc=$sepNwc; SepLiquid=$sepLiquid; OctNovOperatingNet=$stubActualCash; OctNovBuybacks=$stubBuybacks
    NovLiquid=$novLiquid; NovCash=$minimumCash; NovNwc=$startNwc; NovFixed=$startFixed; Brand=$goodwillAndBrand
    OtherNet=$otherNet; NovIC=$startIc; NovCommon=$startCommon; NovNCI=$bs.MinorityEquity
    Nov26Revenue=$nov26Revenue; ReserveRatio=$cashReserveRatio; FY26Revenue=$fy26Total; FY26EBIT=([decimal]1246+$q4Ebit); Q4Revenue=$q4Total; Q4EBIT=$q4Ebit
    Q4NwcInvestment=$q426WC; Q4Capex=$q4Capex; Q4DA=$q426DA
    TTMCashTaxRate=(($taxCashHistory[0]+$taxCashHistory[3]-$taxCashHistory[4])/($pretaxHistory[0]+$pretaxHistory[3]-$pretaxHistory[4])); FY25CashTaxRate=($taxCashHistory[0]/$pretaxHistory[0])
    FY24CashTaxRate=($taxCashHistory[1]/$pretaxHistory[1]); FY23CashTaxRate=($taxCashHistory[2]/$pretaxHistory[2])
} | Format-List
Write-Output ('Q4 segments by driver ' + ($q4 -join ' '))
Write-Output ('FY26 segments by driver ' + ($fy26 -join ' '))
Write-Output ('Nov26 core unit counts ' + ($nov26Units -join ' '))
Write-Output ('Dec26 core unit counts ' + ($yearEnd26 -join ' '))
Write-Output ('Dec26 total stores ' + ($yearEnd26[0]+$yearEnd26[1]+$yearEnd26[2]+$yearEnd26[3]+$otherYearEnd26))
Write-Output ('December base revenue {0:F4}, EBIT {1:F4}, capex {2:F4}, DA {3:F4}, noncash WC {4:F4}' -f ($q4Total*$decShareQ4),($q4Ebit*$decShareQ4),($q4Capex*$decShareQ4),($q426DA*$decShareQ4),($q426WC*$decShareQ4))
$weighted = $eValue*$eProbability
$sum = $eProbability
foreach ($id in $case.Keys) {
    $base=Invoke-Scenario $id $r
    $minus=Invoke-Scenario $id ($r-[decimal]0.01)
    $plus=Invoke-Scenario $id ($r+[decimal]0.01)
    $noBorrow=Invoke-Scenario $id $r NoBorrow
    $hold=Invoke-Scenario $id $r Hold
    $sum+=$case[$id].Probability
    $weighted+=$base.Value*$case[$id].Probability
    Write-Output ('OUTCOME '+$id)
    $base.FY27 | Format-List
    Write-CsvRows $base.Rows @('Year','K','P','Other','Corp','Revenue','KUnits','KFUnits','PUnits','PFUnits','KSss','PSss','Growth','Ebit','Margin','Sbc','Interest','Tax','Nci','NI')
    Write-CsvRows $base.Rows @('Year','DA','Capex','DeltaWC','Invest','Borrow','FCFE','Cash','Nwc','Fixed','IC','Debt','Common')
    Write-CsvRows @($base) @('ID','G','R','Reinvest','NOPAT11','NI11','Investment11','Borrow11','FCFE11','TV','PvTv','PvCash','Unfloored','Value')
    if ($id -eq 'D') { Write-Output ('KFC KPI proxy first {0:F4} vs {1:F4}; second {2:F4} vs {3:F4}' -f $base.KPI1,$base.Rows[1].KSystemProxy,$base.KPI2,$base.Rows[2].KSystemProxy) }
    Write-Output ('Sensitivity {0:F4} {1:F4} {2:F4} {3:F4}' -f $minus.Value,$plus.Value,$noBorrow.Value,$hold.Value)
}
if ($sum -ne [decimal]1) { throw 'Probability total mismatch' }
$eAssets | Format-Table -AutoSize
$eClaims | Format-Table -AutoSize
Write-Output ('E residual {0:F4}, unfloored {1:F4}, floored {2:F4}' -f $eResidual,$eUnfloored,$eValue)
Write-Output ('Probability-weighted fair value {0:F6}' -f $weighted)

