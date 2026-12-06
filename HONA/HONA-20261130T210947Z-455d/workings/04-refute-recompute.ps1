
$ErrorActionPreference='Stop'
# Independent case calculation. Driver inputs below are the Model stage's assumptions.
# Source lines and notes for all filed inputs are in 04-refute.
$driverInput = @'
ID,Period,ESv,EPv,CSv,Price,ESg,EPg,CSg,RD,SGA,Cap,DA,WC,Other
A,1,0.050,0.047,0.037,0.017,0.443,0.278,0.387,0.044,0.085,0.041,0.026,0.149,0.0035
A,2,0.059,0.055,0.045,0.018,0.447,0.287,0.389,0.043,0.083,0.043,0.026,0.149,0.004
A,3,0.057,0.048,0.050,0.018,0.450,0.303,0.393,0.042,0.081,0.044,0.026,0.148,0.004
A,4,0.048,0.036,0.042,0.017,0.451,0.316,0.396,0.041,0.080,0.041,0.026,0.147,0.0038
A,5,0.039,0.030,0.033,0.016,0.452,0.324,0.397,0.040,0.079,0.037,0.0255,0.146,0.0035
A,6,0.030,0.025,0.026,0.016,0.452,0.328,0.398,0.040,0.079,0.035,0.025,0.145,0.0034
A,7,0.022,0.018,0.020,0.016,0.451,0.330,0.398,0.040,0.079,0.034,0.0248,0.145,0.0033
A,8,0.017,0.015,0.015,0.016,0.450,0.330,0.397,0.040,0.079,0.034,0.0245,0.145,0.0032
A,9,0.012,0.011,0.011,0.015,0.449,0.328,0.396,0.040,0.079,0.034,0.0245,0.145,0.0032
A,10,0.010,0.010,0.010,0.015,0.448,0.327,0.395,0.040,0.079,0.034,0.0245,0.145,0.0032
B,1,0.055,0.048,0.038,0.017,0.444,0.279,0.387,0.046,0.085,0.043,0.026,0.150,0.0045
B,2,0.075,0.058,0.049,0.018,0.452,0.289,0.390,0.047,0.083,0.046,0.027,0.152,0.005
B,3,0.090,0.063,0.056,0.019,0.460,0.307,0.395,0.047,0.081,0.047,0.028,0.153,0.0055
B,4,0.087,0.052,0.056,0.019,0.467,0.324,0.399,0.046,0.080,0.045,0.028,0.153,0.0055
B,5,0.074,0.044,0.050,0.018,0.470,0.334,0.402,0.044,0.078,0.041,0.028,0.152,0.005
B,6,0.060,0.035,0.039,0.018,0.473,0.337,0.403,0.043,0.077,0.038,0.027,0.151,0.0045
B,7,0.047,0.026,0.029,0.017,0.473,0.338,0.403,0.042,0.076,0.037,0.0265,0.150,0.004
B,8,0.032,0.019,0.022,0.016,0.472,0.337,0.402,0.041,0.076,0.036,0.026,0.150,0.0038
B,9,0.021,0.014,0.015,0.015,0.470,0.335,0.401,0.041,0.076,0.036,0.026,0.150,0.0036
B,10,0.010,0.010,0.010,0.015,0.468,0.334,0.400,0.041,0.076,0.036,0.026,0.150,0.0036
C,1,0.046,0.041,0.036,0.014,0.441,0.275,0.386,0.044,0.086,0.040,0.026,0.150,0.0035
C,2,0.040,0.031,0.039,0.011,0.442,0.279,0.387,0.044,0.085,0.042,0.026,0.153,0.004
C,3,0.030,0.019,0.037,0.007,0.439,0.275,0.386,0.044,0.085,0.041,0.026,0.154,0.004
C,4,0.022,0.009,0.034,0.005,0.433,0.265,0.383,0.044,0.085,0.038,0.0255,0.154,0.0038
C,5,0.016,0.002,0.031,0.005,0.428,0.254,0.379,0.044,0.084,0.035,0.025,0.154,0.0035
C,6,0.014,0.002,0.025,0.006,0.422,0.249,0.377,0.043,0.084,0.033,0.0245,0.153,0.0033
C,7,0.014,0.005,0.021,0.007,0.419,0.245,0.375,0.043,0.083,0.032,0.024,0.152,0.0032
C,8,0.013,0.008,0.018,0.008,0.418,0.244,0.374,0.042,0.083,0.032,0.024,0.152,0.0030
C,9,0.012,0.010,0.015,0.008,0.418,0.244,0.374,0.042,0.083,0.032,0.024,0.152,0.0030
C,10,0.012,0.012,0.012,0.008,0.418,0.244,0.374,0.042,0.083,0.032,0.024,0.152,0.0030
'@ | ConvertFrom-Csv
$caseMeta=@{A=@(0.60d,0.025d,0.14d,0d);B=@(0.20d,0.025d,0.14d,0d);C=@(0.15d,0.020d,0d,0.008d)}
[decimal]$distressWeight=0.05
[decimal]$treasury=0.0493
[decimal]$erp=0.0441
[decimal]$shareCount=317.7
[decimal]$initialPrincipal=16005
[decimal]$operatingCash=600
[decimal]$outsideUSReserve=200
[decimal]$cashIncrease=450
[decimal]$cashAtSeptember=1558
[decimal]$declaredDividend=0.40
[decimal]$basicShares=317.031836
[decimal]$bookMinority=83
[decimal]$pensionClaim=139
[decimal]$fundedPensionAssets=3039
[decimal]$reportedAssets=23032
[decimal]$reportedLiabilities=25521
[decimal]$debtNetCarrying=15856
[decimal]$interestPayable=24
[decimal]$septemberContractWC=2324d+4624d+1467d-2931d-2687d
[decimal]$priorCapitalAssets=2318d+3035d+2239d
[decimal]$beforeValWCUse=90
[decimal]$committedFacility=3000
[decimal]$maxGrossLeverage=3.5
[decimal]$maxNetLeverage=2.5
[decimal]$baseDebtRate=0.061
[decimal]$sofr=0.0398
[decimal]$floatingNoteSpread=0.0063
[decimal]$industryReturn=0.2129
[decimal]$fixedRefiFraction=254d/360d
[decimal[]]$reportedNineMonth=@(5299d,4341d,3878d)
[decimal[]]$estimatedQ4=@(2030d,1645d,1385d)
[decimal[]]$q4GrossMargin=@(0.440d,0.270d,0.384d)
# Q4 other items in filing/forecast order.
$quarter=@{RD=236d; SGA=470d; SBC=31d; Env=24d; AcqAm=27d; Brand=56.25d; Minority=10d; DA=135d; Cap=222d; Other=20d}
[decimal[]]$sepCash=@(85d,15d,0d,0d,0d,0d,0d,0d,0d,0d)
[decimal[]]$acqAm=@(105d,103d,98d,92d,86d,78d,70d,63d,55d,49d)
[decimal[]]$brand=@(225d,225d,225d,225d,112.5d,0d,0d,0d,0d,0d)
[decimal]$regularSBC=0.006
[decimal]$envRate=0.005
[decimal]$minorityRate=0.0021
[decimal]$earlyTax=0.195
[decimal]$matureTax=0.205
[decimal]$earlyCredit=5
$bondInput=@'
Maturity,Par,Coupon
2028,1250,0.0390
2029,1250,0.0400
2029,500,0.0461
2031,2000,0.0430
2033,1750,0.0460
2036,3250,0.0495
2046,1000,0.05622
2056,3500,0.05732
2066,1500,0.05852
'@ | ConvertFrom-Csv
# FY2025, 9M2026 and 9M2025. Signed cash-flow changes as filed.
$history=@'
Line,FY25,Q326YTD,Q325YTD
Sales,17404,13518,12896
Cost,11341,8592,8152
RD,677,586,520
SGA,1670,1757,1189
Pretax,3349,2079,2674
Net,2722,1635,2292
NICommon,2687,1606,2265
Dep,275,214,204
Amort,137,141,99
Capex,504,428,372
SBC,83,89,62
AR,-118,-231,-390
Inventory,-390,-323,-262
ContractAssets,-149,-95,-76
AP,196,23,-57
ContractLiabilities,268,14,4
OtherAssets,-31,-185,78
OtherLiabilities,581,-143,59
CFO,3705,1014,1864
Acquisitions,0,0,0
Investments,1,5,1
CustomerRD,1074,913,830
Separation,269,540,160
SeparationSGA,146,413,71
'@ | ConvertFrom-Csv
[decimal]$recoveryCash=400
[decimal]$postRestructuringCash=2350d-550d-350d-130d
[decimal]$resolutionCosts=600
[int]$resolutionPeriod=3

$knownTwoYears=1d
for($period=1;$period -le 2;$period++) { $knownTwoYears *= 1.10d }
if(121d/$knownTwoYears -ne 100d) {throw 'Decimal unit check failed.'}
'Decimal unit check: 121 discounted two years at 10% = 100.'

[decimal]$r=$treasury+$erp
[decimal]$weightTotal=$caseMeta.A[0]+$caseMeta.B[0]+$caseMeta.C[0]+$distressWeight
if($weightTotal -ne 1d){throw 'Weights do not add to 1.'}
[decimal]$netOperatingCapital=$reportedAssets-$cashAtSeptember-$fundedPensionAssets-($reportedLiabilities-$debtNetCarrying-$pensionClaim-$interestPayable)
[decimal]$debtShare=$initialPrincipal/($operatingCash+$netOperatingCapital)
[decimal]$excessCash=$cashAtSeptember+$cashIncrease-$declaredDividend*$basicShares-$operatingCash-$outsideUSReserve
[decimal]$openingWorkingCapital=$septemberContractWC+$beforeValWCUse
[decimal]$openingLongLived=$priorCapitalAssets+($quarter.Cap-$quarter.DA)*2d/3d
[decimal]$openingNetOther=$netOperatingCapital-$septemberContractWC-$priorCapitalAssets+$quarter.Other*2d/3d-($sepCash[0]+$sepCash[1])
[decimal]$openingCapital=$operatingCash+$openingWorkingCapital+$openingLongLived+$openingNetOther
$trail=@{}
foreach($line in $history){$trail[$line.Line]=[decimal]$line.FY25+[decimal]$line.Q326YTD-[decimal]$line.Q325YTD}
[decimal]$trailingOperating=$trail.Sales-$trail.Cost-$trail.RD-$trail.SGA
[decimal]$trailingCoreUse=-($trail.AR+$trail.Inventory+$trail.ContractAssets+$trail.AP+$trail.ContractLiabilities)
[decimal]$trailingBroadUse=$trailingCoreUse-$trail.OtherAssets-$trail.OtherLiabilities
[decimal]$ic24=16845d-244d-8017d
[decimal]$ic25=17685d-213d-9189d+9d
[decimal]$roic25=3716d*0.79d/(($ic24+$ic25)/2d)
[decimal]$roicTail=$trailingOperating*0.79d/(($ic25+$netOperatingCapital)/2d)
[decimal]$q4Revenue=$estimatedQ4[0]+$estimatedQ4[1]+$estimatedQ4[2]
[decimal]$q4Gross=0
for($seg=0;$seg -lt 3;$seg++){ $q4Gross+=$estimatedQ4[$seg]*$q4GrossMargin[$seg] }
'History: sales={0}, EBIT={1}, pretax={2}, consolidated NI={3}, NI common={4}, DA={5}, capex={6}, SBC={7}, WC={8}, broad WC={9}, acquisitions={10}, investment additions={11}, sponsored RD={12}, CFO={13}, CFO-capex={14}, separation={15}, separation SGA={16}' -f $trail.Sales,$trailingOperating,$trail.Pretax,$trail.Net,$trail.NICommon,($trail.Dep+$trail.Amort),$trail.Capex,$trail.SBC,$trailingCoreUse,$trailingBroadUse,$trail.Acquisitions,$trail.Investments,$trail.CustomerRD,$trail.CFO,($trail.CFO-$trail.Capex),$trail.Separation,$trail.SeparationSGA
'Capital: IC={0:N2}; L={1:P7}; excess cash={2:N4}; Nov opening assets={3:N2}; discount={4:P2}; weights={5:F2}' -f ($netOperatingCapital+$operatingCash),$debtShare,$excessCash,$openingCapital,$r,$weightTotal
'Historical ROIC proxy as stated: FY25={0:P4}; trailing={1:P4}' -f $roic25,$roicTail
# Related-party financing balances sourced from the Information Statement Note 3.
# The FY25 pension asset is separately identified in the comparative Q3 balance sheet.
[decimal]$adjustedIC24=$ic24-24d+34d
[decimal]$adjustedIC25=$ic25-44d+16d-13d
[decimal]$adjustedROIC25=3716d*0.79d/(($adjustedIC24+$adjustedIC25)/2d)
[decimal]$adjustedTailROIC=$trailingOperating*0.79d/(($adjustedIC25+$netOperatingCapital)/2d)
'Historical ROIC diagnostic on consistent known classifications: capital FY24={0:N0}; FY25={1:N0}; FY25={2:P4}; trailing={3:P4}' -f $adjustedIC24,$adjustedIC25,$adjustedROIC25,$adjustedTailROIC
'Moat cross-check: minimum protected capital share at industry benchmark={0:P4}; commercial aftermarket FY25 sales share={1:P4}' -f ((0.14d-$r)/($industryReturn-$r)),(7661d/17404d)
'Distress break-even sustainable cash: {0:N2}' -f (($initialPrincipal+$bookMinority+$pensionClaim+$resolutionCosts-$recoveryCash)*$r)
'Q426: revenue={0:N2}; gross={1:N2}; EBIT={2:N2}; FY26 adj EBIT check={3:N2}; FY26 comparable sales growth={4:P4}; FY26 capex={5}' -f $q4Revenue,$q4Gross,($q4Gross-$quarter.RD-$quarter.SGA-$quarter.SBC-$quarter.Env-$quarter.AcqAm-$quarter.Brand),(1061d+1016d+1161d+$q4Gross-$quarter.RD-$quarter.SGA),((13518d+$q4Revenue)/17716d-1d),(428d+$quarter.Cap)

function MaxDecimal([decimal]$a,[decimal]$b) { if($a -gt $b){return $a}; return $b }
function MinDecimal([decimal[]]$options) {
    [decimal]$choice=$options[0]
    foreach($candidate in $options){ if($candidate -lt $choice){$choice=$candidate} }
    return $choice
}

function Solve($id,[decimal]$rate,[bool]$useMaturityDates,[bool]$includePension,[bool]$noBorrow,[bool]$preFade,$basePeriods) {
    if($id -eq 'D') {
        $estate=$postRestructuringCash/$rate+$recoveryCash-$initialPrincipal-$resolutionCosts-$bookMinority
        if($includePension){$estate-=$pensionClaim}
        [decimal]$divisor=1
        for($k=1;$k -le $resolutionPeriod;$k++){$divisor*=1d+$rate}
        return [pscustomobject]@{Value=(MaxDecimal 0d ($estate/$divisor/$shareCount));Raw=$estate/$divisor/$shareCount;Estate=$estate}
    }

    $inputs=@($driverInput | Where-Object ID -eq $id)
    [decimal]$g=$caseMeta[$id][1]
    [decimal]$normalR=$caseMeta[$id][2]
    [decimal]$creditSpread=$caseMeta[$id][3]
    if($id -eq 'C'){$normalR=$r}
    [decimal]$terminalR=$normalR
    if($id -eq 'C'){$terminalR=$rate}
    [decimal]$newRate=$baseDebtRate+$creditSpread
    [decimal]$bookCommon=$openingCapital-$initialPrincipal-$bookMinority
    [decimal]$wc=$openingWorkingCapital
    [decimal]$capAssets=$openingLongLived
    [decimal]$otherAssets=$openingNetOther
    [decimal]$debt=$initialPrincipal
    [decimal]$pv=0
    [decimal]$factor=1
    [decimal[]]$lastSegment=@(0d,0d,0d)
    [decimal]$freezeMargin=0
    $schedule=foreach($rec in $inputs){
        [int]$p=$rec.Period
        $ratioRow=$rec
        if($preFade -and $p -gt 4){$ratioRow=$inputs[3]}
        [decimal[]]$vol=@([decimal]$rec.ESv,[decimal]$rec.EPv,[decimal]$rec.CSv)
        [decimal[]]$grossRate=@([decimal]$ratioRow.ESg,[decimal]$ratioRow.EPg,[decimal]$ratioRow.CSg)
        [decimal]$janToNov=0
        [decimal]$calendarFY27=0
        [decimal]$sales=0
        [decimal]$gross=0
        for($seg=0;$seg -lt 3;$seg++){
            [decimal]$change=1d+$vol[$seg]+[decimal]$rec.Price
            if($p -eq 1){
                [decimal]$dec26=$estimatedQ4[$seg]/3d
                [decimal]$fy27Segment=($reportedNineMonth[$seg]+$estimatedQ4[$seg])*$change
                [decimal]$stub=$fy27Segment-$dec26*$change
                $lastSegment[$seg]=$stub+$dec26
                $calendarFY27+=$fy27Segment
                $janToNov+=$stub
                $gross+=$dec26*$q4GrossMargin[$seg]+$stub*$grossRate[$seg]
            } else {
                $lastSegment[$seg]*=$change
                $gross+=$lastSegment[$seg]*$grossRate[$seg]
            }
            $sales+=$lastSegment[$seg]
        }
        [decimal]$development=$sales*[decimal]$ratioRow.RD
        [decimal]$general=$sales*[decimal]$ratioRow.SGA
        [decimal]$sbc=$sales*$regularSBC
        [decimal]$remediation=$sales*$envRate
        [decimal]$minority=$sales*$minorityRate
        [decimal]$acquiredAmort=$acqAm[$p-1]
        [decimal]$annualBrand=$brand[$p-1]
        [decimal]$capex=$sales*[decimal]$ratioRow.Cap
        [decimal]$deprAmort=$sales*[decimal]$ratioRow.DA
        [decimal]$otherInvestment=$sales*[decimal]$rec.Other
        if($p -eq 1){
            $development=$quarter.RD/3d+$janToNov*[decimal]$rec.RD
            $general=$quarter.SGA/3d+$janToNov*[decimal]$rec.SGA
            $sbc=$quarter.SBC/3d+$janToNov*$regularSBC
            $remediation=$quarter.Env/3d+$janToNov*$envRate
            $minority=$quarter.Minority/3d+$janToNov*$minorityRate
            $acquiredAmort=$quarter.AcqAm/3d+$acqAm[0]*11d/12d
            $capex=$quarter.Cap/3d+$janToNov*[decimal]$rec.Cap
            $deprAmort=$quarter.DA/3d+$janToNov*[decimal]$rec.DA
            $otherInvestment=$quarter.Other/3d+$janToNov*[decimal]$rec.Other
        }
        [decimal]$operatingIncome=$gross-$development-$general-$sbc-$remediation-$acquiredAmort-$annualBrand
        if($p -eq 4){$freezeMargin=$operatingIncome/$sales}
        if($preFade -and $p -gt 4){$operatingIncome=$sales*$freezeMargin}
        [decimal]$wcClose=$sales*[decimal]$ratioRow.WC
        [decimal]$wcUse=$wcClose-$wc
        [decimal]$tax=$matureTax
        [decimal]$credit=0
        if($p -le 2){$tax=$earlyTax; $credit=$earlyCredit}
        [decimal]$nopat=$operatingIncome*(1d-$tax)
        if($p -ge 9){
            if($preFade){$otherInvestment=$basePeriods[$p-1].Other}
            else{
                [decimal]$normalizedOther=$g/$normalR*$nopat-$capex+$deprAmort-$wcUse
                if($p -eq 9){$otherInvestment=($otherInvestment+$normalizedOther)/2d}
                else{$otherInvestment=$normalizedOther}
            }
        }

        # Calculate coupon from opening debt. The independent restatement reprices the
        # maturing portion when the indenture says it matures, never net new borrowing.
        [decimal]$interest=($debt-16000d)*$newRate
        foreach($note in $bondInput){
            [decimal]$coupon=$note.Coupon
            if([decimal]$note.Par -eq 500d){$coupon=$sofr+$floatingNoteSpread}
            [int]$year=$note.Maturity
            if($year -lt (2026+$p)){ $coupon=$newRate }
            elseif($useMaturityDates -and $year -eq (2026+$p)){
                # The fixed and floating old notes both switch on March 16.
                $coupon+=$fixedRefiFraction*($newRate-$coupon)
            }
            $interest+=[decimal]$note.Par*$coupon
        }
        [decimal]$incomeToCommon=($operatingIncome-$interest)*(1d-$tax)+$credit-$minority
        [decimal]$reinvestment=$capex-$deprAmort+$wcUse+$otherInvestment
        [decimal]$legacySep=$sepCash[$p-1]
        [decimal]$draw=0
        if(-not $noBorrow -and $id -ne 'C' -and $reinvestment -gt 0d){
            [decimal]$economicEBITDA=$operatingIncome+$deprAmort
            [decimal]$adjEBITDA=$economicEBITDA+$sbc+$remediation+$annualBrand
            [decimal]$limit=MinDecimal @((3.5d*$economicEBITDA),(2.5d*$adjEBITDA+$operatingCash))
            [decimal]$headroom=MaxDecimal 0d ($limit-$debt)
            $draw=MinDecimal @(($debtShare*$reinvestment),$reinvestment,$headroom,($initialPrincipal+$committedFacility-$debt))
        }
        [decimal]$ownerFlow=$incomeToCommon-$reinvestment-$legacySep+$draw
        $factor*=1d+$rate
        $pv+=$ownerFlow/$factor
        $wc=$wcClose
        $capAssets+=$capex-$deprAmort
        $otherAssets+=$otherInvestment+$legacySep
        $debt+=$draw
        $bookCommon+=$incomeToCommon-$ownerFlow
        [decimal]$assetSide=$operatingCash+$wc+$capAssets+$otherAssets
        [decimal]$fundingSide=$debt+$bookMinority+$bookCommon
        if([math]::Abs($assetSide-$fundingSide) -gt 0.000001d){throw "Balance failure: $id, $p"}
        [pscustomobject]@{P=$p; ES=$lastSegment[0]; EP=$lastSegment[1]; CS=$lastSegment[2]; Sales=$sales; FY27=$calendarFY27; Stub=$janToNov
            Gross=$gross; EBIT=$operatingIncome; NOPAT=$nopat; Int=$interest; NI=$incomeToCommon; WCUse=$wcUse; WC=$wc; DandA=$deprAmort
            Cap=$capex; Other=$otherInvestment; Sep=$legacySep; Investment=$reinvestment+$legacySep; Draw=$draw; CF=$ownerFlow
            PV=$ownerFlow/$factor; Assets=$assetSide; BalanceError=$assetSide-$fundingSide; Debt=$debt; Equity=$bookCommon; SBC=$sbc; Env=$remediation}
    }
    $mature=$schedule[-1]
    [decimal]$growthFactor=1d+$g
    [decimal]$rev11=$mature.Sales*$growthFactor
    [decimal]$operating11=$mature.EBIT*$growthFactor
    [decimal]$nopat11=$operating11*(1d-$matureTax)
    [decimal]$capital11=$g/$terminalR*$nopat11
    [decimal]$normalizedInterest11=$debt*$newRate
    [decimal]$ni11=($operating11-$normalizedInterest11)*(1d-$matureTax)-$rev11*$minorityRate
    [decimal]$draw11=0
    if(-not $noBorrow -and $id -ne 'C'){
        [decimal]$operatingEBITDA11=($mature.EBIT+$mature.DandA)*$growthFactor
        [decimal]$adjustedEBITDA11=$operatingEBITDA11+($mature.SBC+$mature.Env)*$growthFactor
        [decimal]$headroom11=MaxDecimal 0d ((MinDecimal @(($maxGrossLeverage*$operatingEBITDA11),($maxNetLeverage*$adjustedEBITDA11+$operatingCash)))-$debt)
        $draw11=MinDecimal @(($capital11*$debtShare),$capital11,($debt*$g),$headroom11)
    }
    [decimal]$cf11=$ni11-$capital11+$draw11
    [decimal]$tv=$cf11/($rate-$g)
    [decimal]$cashBridge=$excessCash
    if($includePension){$cashBridge-=$pensionClaim}
    [decimal]$raw=($pv+$tv/$factor+$cashBridge)/$shareCount
    [pscustomobject]@{Value=(MaxDecimal 0d $raw);Raw=$raw;Rows=$schedule;PV=$pv;PVTerminal=$tv/$factor;TV=$tv;NOPAT11=$nopat11;NI11=$ni11
        I11=$capital11;B11=$draw11;CF11=$cf11; R11=$terminalR; Ratio11=$g/$terminalR; FinalDiscount=$factor}
}

[decimal]$originalWeighted=0
[decimal]$timingWeighted=0
[decimal]$correctedWeighted=0
'ID | standalone | exact coupons | plus pension claim | rate -1% | rate +1% | zero borrowing | P4 ratios'
foreach($id in @('A','B','C','D')){
    $pass=Solve $id $r $false $false $false $false $null
    $timing=Solve $id $r $true $false $false $false $null
    $restated=Solve $id $r $true $true $false $false $null
    $lower=Solve $id ($r-0.01d) $true $true $false $false $null
    $higher=Solve $id ($r+0.01d) $true $true $false $false $null
    $unleveredFunding=Solve $id $r $true $true $true $false $null
    $freeze=Solve $id $r $true $true $false $true $restated.Rows
    '{0} | {1:F8} | {2:F8} | {3:F8} | {4:F8} | {5:F8} | {6:F8} | {7:F8}' -f $id,$pass.Value,$timing.Value,$restated.Value,$lower.Value,$higher.Value,$unleveredFunding.Value,$freeze.Value
    if($id -eq 'D'){
        'D unfloored original={0:F8}; corrected={1:F8}; estate={2:N4}; low rate estate={3:N4}' -f $pass.Raw,$restated.Raw,$restated.Estate,$lower.Estate
        [decimal]$prob=$distressWeight
    } else {
        [decimal]$prob=$caseMeta[$id][0]
        'P1 sales={0:N2}; FY27={1:N2}; Jan-Nov27={2:N2}; cash base={3:N4}; discounted cash base={4:N4}; last balance check={5:N9}; P4 freeze base={6:N4}' -f $pass.Rows[0].Sales,$pass.Rows[0].FY27,$pass.Rows[0].Stub,$pass.Rows[0].CF,$pass.Rows[0].PV,$pass.Rows[-1].BalanceError,(Solve $id $r $false $false $false $true $pass.Rows).Value
        'P11 NOPAT={0:N4}; NI={1:N4}; I={2:N4}; draw={3:N4}; flow={4:N4}; TV={5:N4}; PV TV={6:N4}; PV explicit original={7:N4}; PV explicit corrected={8:N4}; D10={9:F9}' -f $restated.NOPAT11,$restated.NI11,$restated.I11,$restated.B11,$restated.CF11,$restated.TV,$restated.PVTerminal,$pass.PV,$restated.PV,$restated.FinalDiscount
        'P1-P10 owner cash flows reproduced: ' + (($pass.Rows | ForEach-Object {'{0:N2}' -f $_.CF}) -join ' / ')
        'P1-P10 owner cash flows corrected: ' + (($restated.Rows | ForEach-Object {'{0:N2}' -f $_.CF}) -join ' / ')
        'P1-P10 coupon timing increment: ' + ((1..10 | ForEach-Object {'{0:N4}' -f ($timing.Rows[$_-1].Int-$pass.Rows[$_-1].Int)}) -join ' / ')
        'P10 gross margin={0:P4}; EBIT margin={1:P4}; incremental P1-P4 EBIT/revenue={2:P4}; incremental P4-P10 EBIT/revenue={3:P4}' -f ($pass.Rows[9].Gross/$pass.Rows[9].Sales),($pass.Rows[9].EBIT/$pass.Rows[9].Sales),(($pass.Rows[3].EBIT-$pass.Rows[0].EBIT)/($pass.Rows[3].Sales-$pass.Rows[0].Sales)),(($pass.Rows[9].EBIT-$pass.Rows[3].EBIT)/($pass.Rows[9].Sales-$pass.Rows[3].Sales))
        'P4 comparable EBIT bridge={0:N4}; P4-P10 incremental EBIT/revenue before brand/amortization runoff={1:P4}' -f ($pass.Rows[3].EBIT+$pass.Rows[3].SBC+$pass.Rows[3].Env+$brand[3]+$acqAm[3]),(($pass.Rows[9].EBIT-$pass.Rows[3].EBIT-$brand[3]-$acqAm[3]+$acqAm[9])/($pass.Rows[9].Sales-$pass.Rows[3].Sales))
        'P1-P10 closing net operating assets: ' + (($restated.Rows | ForEach-Object {'{0:N2}' -f $_.Assets}) -join ' / ')
        'P1-P10 closing debt: ' + (($restated.Rows | ForEach-Object {'{0:N2}' -f $_.Debt}) -join ' / ')
        'P1-P10 closing common book equity: ' + (($restated.Rows | ForEach-Object {'{0:N2}' -f $_.Equity}) -join ' / ')
    }
    $originalWeighted+=$prob*$pass.Value
    $timingWeighted+=$prob*$timing.Value
    $correctedWeighted+=$prob*$restated.Value
}
'Weighted original {0:F8}; exact maturities {1:F8}; restated {2:F8}; maturity delta {3:+0.00000000;-0.00000000;0}; pension delta {4:+0.00000000;-0.00000000;0}' -f $originalWeighted,$timingWeighted,$correctedWeighted,($timingWeighted-$originalWeighted),($correctedWeighted-$timingWeighted)

