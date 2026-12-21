param([switch]$WriteAudit)
$ErrorActionPreference = 'Stop'
[Threading.Thread]::CurrentThread.CurrentCulture = [Globalization.CultureInfo]::InvariantCulture
# Re-entered from the 10-Q, prospectus, valuation cutoff and documented driver judgments.
$date = [datetime]'2026-12-16'
$sep = [datetime]'2026-09-30'
$calendarEnd = [datetime]'2026-12-31'
$calendarNext = [datetime]'2027-12-31'
$elapsed = [decimal]($date-$sep).Days
$quarter = [decimal]($calendarEnd-$sep).Days
$stub = ($quarter-$elapsed)/$quarter
$nextYearSlice = [decimal]($date.AddYears(1)-$calendarEnd).Days/($calendarNext-$calendarEnd).Days
$shortRevenue = (([decimal]31+34)/2-[decimal]22.285)*$stub
$rawCash = [decimal]1936.114
$adjustedCash = $rawCash-[decimal]110*$elapsed/$quarter-10
$cashFloor = [decimal]100
$cashSurplus = $adjustedCash-$cashFloor
$openDebt = [decimal]55.345
$annualCoupon = [decimal]0.09
$sepFunding = [decimal]4.607+[decimal]55.345+[decimal]3.974
$bookIncMinority = [decimal]454.091+[decimal]2465.745
$capital = $bookIncMinority+$sepFunding-$rawCash
$borrowRatio = $sepFunding/$capital
$spot = [decimal]0.0484+[decimal]0.0462
$growthRate = [decimal]0.03
$monarchFace = [decimal]40
$scheduledAmortization = @{
    2026=[decimal]16.7-[decimal]12.554
    2027=[decimal]15.7
    2028=[decimal]15.7
    2029=[decimal]15.1
    2030=[decimal]5.7
}
# Spread the after-2030 balance across the residual period of the 13-year licensed technology life.
$residualIP = [decimal]101.027
foreach ($amount in $scheduledAmortization.Values) { $residualIP -= $amount }
foreach ($fy in 2031..2038) { $scheduledAmortization[$fy] = $residualIP/8 }
$shareMillions = ([decimal]45555575+220260482+189452+5584728+122791)/1000000
$weights = [ordered]@{ A=[decimal]0.20; B=[decimal]0.25; C=[decimal]0.30; D=[decimal]0.20; E=[decimal]0.05 }
$names = @{ A='Trapped-Ion Lead'; B='Competitive Utility'; C='Research Franchise'; D='Rival Displacement'; E='Orderly Winddown' }

# Inputs only, transcribed from the prior model driver register. No calculated schedule is read by Simulate.
$driverRows = @'
ID,Year,Units,UnitPrice,Access,AccessPrice,Projects,ProjectPrice,HardwareCost,AccessCost,ProjectCost,RD,Selling,Admin,SBC,Capex
X,1,2,18,20,1.4,16,1.25,.72,.44,.64,302,39,65,88,94
A,2,3,19,30,1.4,20,1.5,.71,.43,.63,335,46,74,91,125
A,3,6,20,50,1.6,24,1.6,.69,.41,.61,375,57,85,101,180
A,4,12,21,80,1.8,32,1.7,.65,.39,.60,398,69,96,115,240
A,5,23,22,100,1.9,30,1.8,.61,.36,.58,418,86,109,134,320
A,6,31,22,170,2,40,1.8,.57,.34,.57,434,108,123,151,450
A,7,39,23,260,2,45,1.9,.55,.32,.55,467,138,139,180,560
A,8,48,24,390,2.1,50,2,.52,.31,.54,518,174,159,210,700
A,9,60,24,630,2.15,60,2,.50,.30,.53,578,226,184,248,870
A,10,70,25,960,2.2,69,2,.49,.29,.52,640,289,215,285,1100
B,2,2,18,28,1.35,18,1.25,.73,.46,.65,210,36,54,58,77
B,3,4,19,46,1.4,20,1.4,.71,.45,.64,155,36,43,45,79
B,4,7,19,65,1.45,24,1.5,.69,.43,.63,125,38,40,42,85
B,5,10,20,80,1.5,20,1.5,.66,.41,.61,105,40,41,40,96
B,6,14,20,122,1.5,27,1.5,.64,.40,.60,108,43,44,43,116
B,7,18,20,172,1.5,34,1.5,.62,.39,.59,120,54,48,51,149
B,8,21,20,250,1.5,40,1.5,.60,.38,.58,137,65,54,60,180
B,9,25,20,350,1.5,45,1.6,.59,.37,.57,150,76,59,69,208
B,10,30,20,480,1.5,50,1.6,.58,.36,.56,168,90,64,80,258
C,2,3,18,22,1.3,16,1.25,.73,.46,.64,176,27,39,47,75
C,3,4,19,30,1.3,18,1.3,.72,.44,.62,94,19,25,24,45
C,4,5,19,36,1.3,21,1.3,.69,.42,.61,61,16,20,15,35
C,5,6,20,40,1.3,20,1.4,.65,.41,.60,51,16,19,13,34
C,6,7,20,52,1.31,21,1.42,.63,.40,.59,49,16,19,13,34
C,7,8,20,62,1.32,23,1.45,.62,.39,.58,48,17,19,14,36
C,8,9,20,72,1.33,24,1.5,.61,.39,.58,48,18,20,15,38
C,9,10,20,94,1.34,24,1.55,.60,.38,.57,49,19,21,17,40
C,10,10,20,100,1.35,25,1.6,.60,.38,.57,51,20,22,18,41
D,2,2,17,24,1.25,18,1.3,.74,.52,.66,115,23,31,34,55
D,3,2,16,32,1.2,18,1.4,.74,.51,.65,54,15,22,17,30
D,4,2,15,36,1.2,15,1.45,.73,.49,.63,25,11,14,9,20
D,5,2,15,40,1.25,10,2,.72,.47,.61,17,10,12,7,16
D,6,1,15,56,1.35,15,1.75,.71,.45,.60,15,10,11,6,15
D,7,1,15,62,1.38,17,1.8,.70,.44,.59,14,10,11,6,15
D,8,1,15,66,1.4,18,1.85,.69,.43,.58,14,11,11,6,15
D,9,0,15,77,1.42,19,1.9,.69,.42,.57,14,11,12,6,17
D,10,0,15,80,1.4,20,1.9,.69,.42,.57,14,11,12,6,20
'@ | ConvertFrom-Csv
$deploymentGrowth = @{ A=@('.30','.24','.20','.16','.13','.10','.08','.06','.048','.038'); B=@('.23','.18','.145','.115','.09','.075','.06','.05','.044','.037') }
$matureCost = @{ A=@('.49','.32','.53','.105','.072','.044','.046'); B=@('.57','.39','.56','.105','.075','.048','.048') }
$expansion = @{ A=[decimal]0.92;B=[decimal]0.52 }
$pricing = @{ A=[decimal]1;B=[decimal]0.93;C=[decimal]0.95;D=[decimal]1 }
$freezeAt = @{ A=10;B=10;C=6;D=6 }
$researchSizes = @{ A=@(750,4000); B=@(350,1400); C=@(200,375); D=@(100,150) }

function Floor([decimal]$x) { [Math]::Max([decimal]0,$x) }
function Check([decimal]$a,[decimal]$b,[string]$label) {
    $distance=[Math]::Abs([decimal]($a-$b))
    if ($distance -gt [decimal]0.00000001) { throw "$label mismatch $a $b" }
}
function Present([decimal]$cash,[decimal]$req,[int]$years) {
    $factor = [decimal]1
    for ($k=0; $k -lt $years; $k++) { $factor *= 1+$req }
    $cash/$factor
}
Check (Present 121 ([decimal]0.10) 2) 100 'known yield calculation'
$sumWeight=[decimal]0
foreach ($weight in $weights.Values) { $sumWeight += $weight }
Check $sumWeight 1 'probability check'
Check $capital ([decimal]162.598+[decimal]101.027+[decimal]771.506+[decimal]30.171-[decimal]31.995+
    ([decimal]3.254+[decimal]0.336+[decimal]8.057+[decimal]11.546+[decimal]39.894+[decimal]20.373)-
    ([decimal]19.478+[decimal]60.475+[decimal]0.605-[decimal]2.858-[decimal]4.607-[decimal]3.974)) 'invested capital asset route'

function YearAmount([int]$year) { [decimal]$scheduledAmortization[$year] }
function Simulate([string]$key,[decimal]$required,[string]$mode,[bool]$useNewEvidence=$false) {
    $liquidOpening=$adjustedCash
    $standaloneNote=[decimal]0
    if ($useNewEvidence) {
        $liquidOpening-=$monarchFace
        $standaloneNote=$monarchFace
    }
    if ($key -eq 'E') {
        $spent=[decimal]420+425+325+150
        $recovery=$liquidOpening-$spent+80+$standaloneNote-129-$openDebt
        $pv=Present $recovery $required 4
        return @{ Value=(Floor ($pv/$shareMillions)); Raw=($pv/$shareMillions); PV=$pv; Recovery=$recovery; CashBeforeSale=($liquidOpening-$spent) }
    }

    $leverage=$borrowRatio
    if ($mode -eq 'debt-free') { $leverage=[decimal]0 }
    $physical=[decimal]162.598+([decimal]24-[decimal]7.1)*$elapsed/$quarter
    $capitalSoftware=[decimal]1.262
    $quarterAmort=[decimal]4.184
    if ($useNewEvidence) { $quarterAmort=YearAmount 2026 }
    $oldIP=[decimal]101.027-$quarterAmort*$elapsed/$quarter
    $fixedNonDep=[decimal]771.506+[decimal]30.171
    $rentLiability=[decimal]31.995
    $oldLease=[decimal]11.546-[decimal]1.444*$elapsed/$quarter
    $sepTradeAssets=[decimal]3.254+[decimal]0.336+[decimal]8.057+[decimal]39.894+[decimal]20.373
    $sepTradeLiabilities=[decimal]19.478+[decimal]60.475+[decimal]0.605-[decimal]2.858-[decimal]4.607-[decimal]3.974
    $latestWorking=$sepTradeAssets-$capitalSoftware+$oldLease-$sepTradeLiabilities
    $liquidReserve=$cashFloor
    $finDebt=$openDebt
    $equity=$liquidReserve+$latestWorking+$physical+$capitalSoftware+$oldIP+$fixedNonDep-$rentLiability-$finDebt
    $USLoss=[decimal]0
    $UKLoss=[decimal]200
    $endYear=10
    if ($deploymentGrowth.ContainsKey($key)) { $endYear=20 }
    $inputs=@($driverRows | Where-Object { $_.ID -eq 'X' -or $_.ID -eq $key })
    $rows=[System.Collections.Generic.List[object]]::new()
    $sumExplicit=[decimal]0
    $cumVolume=[decimal]1
    $previousListRevenue=[decimal]0
    for ($n=1; $n -le $endYear; $n++) {
        $d=$inputs[([Math]::Min(10,$n)-1)]
        if ($n -gt 10) { $cumVolume *= 1+[decimal]$deploymentGrowth[$key][$n-11] }
        $listHardware=[decimal]$d.Units*[decimal]$d.UnitPrice*$cumVolume
        $listAccess=[decimal]$d.Access*[decimal]$d.AccessPrice*$cumVolume
        $services=[decimal]$d.Projects*[decimal]$d.ProjectPrice*$cumVolume
        $phase = [Math]::Min([decimal]1,(Floor ([decimal]($n-2)/6)))
        $hardware=$listHardware*(1-$phase*(1-$pricing[$key]))
        $subscriptions=$listAccess

        $variableRates=@([decimal]$d.HardwareCost,[decimal]$d.AccessCost,[decimal]$d.ProjectCost)
        $shared=@([decimal]$d.RD,[decimal]$d.Selling,[decimal]$d.Admin,[decimal]$d.SBC)
        $spend=[decimal]$d.Capex
        if ($n -eq 1) {
            $hardware=$hardware*$nextYearSlice
            $subscriptions=$subscriptions*$nextYearSlice+$shortRevenue*[decimal]0.55
            $services=$services*$nextYearSlice+$shortRevenue*[decimal]0.45
            $listHardware=$hardware
            $listAccess=$subscriptions
            $stubCost=@([decimal]70.5,[decimal]6.6,[decimal]16.6,[decimal]25)
            for ($k=0;$k -lt 4;$k++) { $shared[$k]=$shared[$k]*$nextYearSlice+$stubCost[$k]*$stub }
            $spend=$spend*$nextYearSlice+24*$stub
            $oldLease-=[decimal]1.444*$stub+[decimal]5.773*$nextYearSlice
        }
        if ($n -eq 2) { $oldLease=[decimal]0 }
        $listSales=$listHardware+$listAccess+$services

        if ($n -gt 10) {
            $shareOfFade=[decimal]($n-10)/10
            for ($k=0;$k -lt 3;$k++) {
                $variableRates[$k]=$variableRates[$k]*(1-$shareOfFade)+[decimal]$matureCost[$key][$k]*$shareOfFade
            }
            for ($k=0;$k -lt 4;$k++) {
                $shared[$k]=$shared[$k]*$cumVolume*(1-$shareOfFade)+[decimal]$matureCost[$key][$k+3]*$listSales*$shareOfFade
            }
            # Capex solves capex less depreciation = incremental volume times capital intensity.
            $spend=($physical*[decimal]0.135+($listSales-$previousListRevenue)*$expansion[$key])/[decimal]0.94
        }

        $grossSales=$hardware+$subscriptions+$services
        $systemCost=$listHardware*$variableRates[0]
        $serverCost=$listAccess*$variableRates[1]
        $projectCost=$services*$variableRates[2]
        $direct=$systemCost+$serverCost+$projectCost
        $newOperatingCash=[Math]::Max($cashFloor,$grossSales*[decimal]0.015)
        $customerBalances=$hardware*[decimal]0.13+$subscriptions*[decimal]0.08+$services*[decimal]0.14
        $inventory=$systemCost*[decimal]0.34+$serverCost*[decimal]0.09
        $accounts=$customerBalances+$inventory+$grossSales*[decimal]0.027+$oldLease
        $credit=$direct*[decimal]0.11+($hardware+$services)*[decimal]0.08+$grossSales*[decimal]0.02
        $newWorking=$accounts-$credit

        $policyAmort=[decimal]16.7
        if ($useNewEvidence) {
            $fyStart=$date.Year+$n-1
            $periodEnd=$date.AddYears($n)
            $currentCalendarEnd=[datetime]::new($fyStart,12,31)
            $endOfNextYear=$currentCalendarEnd.AddYears(1)
            $previousCalendarEnd=$currentCalendarEnd.AddYears(-1)
            $remaining=[decimal]($currentCalendarEnd-$date.AddYears($n-1)).Days/($currentCalendarEnd-$previousCalendarEnd).Days
            if ($n -eq 1) { $remaining=$stub }
            $nextFrac=[decimal]($periodEnd-$currentCalendarEnd).Days/($endOfNextYear-$currentCalendarEnd).Days
            $policyAmort=(YearAmount $fyStart)*$remaining+(YearAmount ($fyStart+1))*$nextFrac
        }
        $IPCharge=[Math]::Min($policyAmort,$oldIP)
        $softwareCharge=$capitalSoftware*[decimal]0.25
        $newSoftware=[Math]::Max([decimal]1.6,$grossSales*[decimal]0.008)
        $normalExpense=$direct+$shared[0]+$shared[1]+$shared[2]+$shared[3]
        $freeze=$mode -in @('reported-fade','corrected-fade') -and $n -gt $freezeAt[$key]
        if ($freeze) {
            $at=$rows[$freezeAt[$key]-1]
            $spend=$grossSales*$at.Capex/$at.Revenue
            $targetDA=$grossSales*$at.DA/$at.Revenue
            $tangibleCharge=[Math]::Min($physical+$spend,(Floor ($targetDA-$IPCharge-$softwareCharge)))
            $newWorking=$grossSales*$at.Working/$at.Revenue
            if ($mode -eq 'reported-fade') { $newSoftware=$grossSales*$at.SoftwareSpend/$at.Revenue }
            $normalExpense=$grossSales*(1-$at.Margin)-($tangibleCharge+$IPCharge+$softwareCharge)
            if ($mode -eq 'corrected-fade') {
                Check ($tangibleCharge+$IPCharge+$softwareCharge) $targetDA "$key P$n D&A freeze"
            }
        } else {
            $tangibleCharge=[Math]::Min($physical+$spend,$physical*[decimal]0.135+$spend*[decimal]0.06)
        }
        $da=$tangibleCharge+$IPCharge+$softwareCharge
        $ebit=$grossSales-$normalExpense-$da
        $interest=$finDebt*$annualCoupon
        $taxBase=$ebit-$interest+$shared[3]*[decimal]0.30
        $usIncome=$taxBase*[decimal]0.75
        $ukIncome=$taxBase*[decimal]0.25
        $useUS=[Math]::Min($USLoss,(Floor ($usIncome*[decimal]0.80)))
        $useUK=[Math]::Min($UKLoss,(Floor ($ukIncome*[decimal]0.50)))
        $tax=[Math]::Max([decimal]0.5,((Floor ($usIncome-$useUS))*[decimal]0.24+(Floor ($ukIncome-$useUK))*[decimal]0.25))
        $USLoss+=(Floor (-$usIncome))-$useUS
        $UKLoss+=(Floor (-$ukIncome))-$useUK
        $net=$ebit-$interest-$tax

        $WCChange=($newWorking+$newOperatingCash)-($latestWorking+$liquidReserve)
        $invest=$spend+$newSoftware+$WCChange-$da
        $loan=[Math]::Max(-$finDebt,$invest*$leverage)
        $ownerFlow=$net-$invest+$loan
        Check $ownerFlow ($net+$da-$spend-$WCChange-$newSoftware+$loan) "$key P$n owner flow"
        $pv=Present $ownerFlow $required $n
        $sumExplicit+=$pv

        $physical+=$spend-$tangibleCharge
        $charge=[decimal]0
        if ($key -eq 'D' -and $n -eq 5) {
            $charge=[Math]::Min($physical,[decimal]85)
            $physical-=$charge
        }
        $oldIP-=$IPCharge
        $capitalSoftware+=$newSoftware-$softwareCharge
        $finDebt+=$loan
        $latestWorking=$newWorking
        $liquidReserve=$newOperatingCash
        $equity+=$net-$ownerFlow-$charge
        $assets=$liquidReserve+$newWorking+$credit+$physical+$capitalSoftware+$oldIP+$fixedNonDep
        $liabilities=$credit+$finDebt+$rentLiability+$equity
        Check $assets $liabilities "$key P$n balance sheet"
        $rows.Add([pscustomobject]@{
            ID=$key; Period=$n; Date=$date.AddYears($n).ToString('yyyy-MM-dd')
            Revenue=$grossSales; EBIT=$ebit; Margin=($ebit/$grossSales); Tax=$tax; NI=$net
            DA=$da; LegacyAmortization=$IPCharge; Capex=$spend; WCInvestment=$WCChange; SoftwareSpend=$newSoftware; Borrowing=$loan
            OwnerCF=$ownerFlow; PV=$pv; Working=$newWorking; SBC=$shared[3]; Assets=$assets; LiabilitiesEquity=$liabilities
            Debt=$finDebt; USLoss=$USLoss; UKLoss=$UKLoss
        })
        $previousListRevenue=$listSales
    }

    $last=$rows[$rows.Count-1]
    $nextEBIT=$last.EBIT*(1+$growthRate)
    $blendedTax=[decimal]0.75*[decimal]0.24+[decimal]0.25*[decimal]0.25
    $unshieldedSBC=$last.SBC*(1+$growthRate)*[decimal]0.30
    $normalizedNOPAT=$nextEBIT-(Floor ($nextEBIT+$unshieldedSBC))*$blendedTax
    $lastInterest=$last.Debt*$annualCoupon
    $nextNI=$nextEBIT-$lastInterest-(Floor ($nextEBIT-$lastInterest+$unshieldedSBC))*$blendedTax
    $reinvest=$normalizedNOPAT*$growthRate/$required
    $nextCF=$nextNI-$reinvest*(1-$leverage)
    $terminal=$nextCF/($required-$growthRate)
    $terminalPV=Present $terminal $required $endYear
    $assetValue=$sumExplicit+$terminalPV+$liquidOpening-$cashFloor+$standaloneNote
    return @{Value=(Floor ($assetValue/$shareMillions)); Raw=($assetValue/$shareMillions); Rows=$rows; Explicit=$sumExplicit
        TerminalPV=$terminalPV; TerminalReinvestment=$reinvest; NOPAT=$normalizedNOPAT; TerminalCF=$nextCF; PV=$assetValue }
}

$computed=[ordered]@{}
$revised=[ordered]@{}
$diagnostics=foreach($key in $weights.Keys) {
    $base=Simulate $key $spot 'base'
    $freezeOld=Simulate $key $spot 'reported-fade'
    $freezeNew=Simulate $key $spot 'corrected-fade'
    $minus=Simulate $key ($spot-[decimal]0.01) 'base'
    $plus=Simulate $key ($spot+[decimal]0.01) 'base'
    $debt=Simulate $key $spot 'debt-free'
    $newBase=Simulate $key $spot 'base' $true
    $newFreeze=Simulate $key $spot 'corrected-fade' $true
    $newMinus=Simulate $key ($spot-[decimal]0.01) 'base' $true
    $newPlus=Simulate $key ($spot+[decimal]0.01) 'base' $true
    $newDebt=Simulate $key $spot 'debt-free' $true
    $computed[$key]=$base
    $revised[$key]=$newBase
    if ($key -ne 'E') {
        foreach($point in @(5,10)) {
            $expected=$researchSizes[$key][[int]($point/5)-1]
            $actual=$base.Rows[$point-1].Revenue
            if ([Math]::Abs([decimal]($actual/$expected-1)) -gt [decimal]0.25) { throw "Size mismatch $key P$point" }
        }
        Check $base.TerminalReinvestment ($base.NOPAT*$growthRate/$spot) "$key terminal reinvestment"
        Check $newBase.TerminalReinvestment ($newBase.NOPAT*$growthRate/$spot) "$key corrected terminal reinvestment"
        if ($WriteAudit) {
            $newBase.Rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot "03-refute-$key.csv")
        }
    }
    [pscustomobject]@{
        ID=$key; ModelValue=$base.Value; Minus=$minus.Value; Plus=$plus.Value; WithoutDebt=$debt.Value
        OldFade=$freezeOld.Value; FixedFade=$freezeNew.Value; OldFadeRaw=$freezeOld.Raw; FixedFadeRaw=$freezeNew.Raw
        Explicit=$base.Explicit; TerminalReinvestment=$base.TerminalReinvestment; TerminalPV=$base.TerminalPV; Equity=$base.PV
        RevisedValue=$newBase.Value; RevisedMinus=$newMinus.Value; RevisedPlus=$newPlus.Value
        RevisedDebt=$newDebt.Value; RevisedFade=$newFreeze.Value; RevisedRaw=$newBase.Raw
        RevisedExplicit=$newBase.Explicit; RevisedTerminalReinvestment=$newBase.TerminalReinvestment
        RevisedTerminalPV=$newBase.TerminalPV; RevisedEquity=$newBase.PV; RevisedNOPAT=$newBase.NOPAT
    }
}
# The old output is only read here, after it has been independently recomputed.
$comparison=Import-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-values.csv')
foreach ($row in $diagnostics) {
    $old=$comparison | Where-Object ID -eq $row.ID
    Check $row.ModelValue ([decimal]$old.PerShare) "$($row.ID) base versus prior output"
    Check $row.OldFade ([decimal]$old.PreFade) "$($row.ID) old fade versus prior output"
    Check $row.WithoutDebt ([decimal]$old.NoDebt) "$($row.ID) no new borrowing versus prior output"
    Check $row.Minus ([decimal]$old.Minus) "$($row.ID) minus yield versus prior output"
    Check $row.Plus ([decimal]$old.Plus) "$($row.ID) plus yield versus prior output"
}
foreach($period in 1..2) {
    $sales=[decimal]0
    $net=[decimal]0
    foreach($key in 'A','B','C','D') {
        $periodRow=$revised[$key].Rows[$period-1]
        $sales+=$weights[$key]*$periodRow.Revenue
        $net+=$weights[$key]*$periodRow.NI
    }
    $conditionalWeight=1-$weights.E
    $main=$revised.C.Rows[$period-1]
    "P$period continuing-probability revenue=$($sales/$conditionalWeight), NI=$($net/$conditionalWeight), EPS=$($net/$conditionalWeight/$shareMillions)"
    "P$period represented weighted contribution revenue=$sales NI=$net EPS=$($net/$shareMillions)"
    "P$period C revenue=$($main.Revenue), NI=$($main.NI), EPS=$($main.NI/$shareMillions)"
}
$weighted=[decimal]0
$originalWeighted=[decimal]0
$weightedPrinted=[decimal]0
$flooredRows=foreach ($id in $weights.Keys) {
    $raw=$revised[$id].Value
    $originalWeighted+=$computed[$id].Value*$weights[$id]
    $printed=[decimal]::Round($raw,2,[MidpointRounding]::AwayFromZero)
    $weighted+=$raw*$weights[$id]
    $weightedPrinted+=$printed*$weights[$id]
    [ordered]@{ name=$names[$id]; probability=$weights[$id]; fair_value=$printed }
}
Check ([decimal]::Round($weighted,2)) ([decimal]::Round($weightedPrinted,2)) 'printed weighted fair value'
# Explicitly print cents in the JSON number token.
$lines=foreach($item in $flooredRows) {
    '  {"name": "'+$item.name+'", "probability": '+$item.probability.ToString('0.00')+', "fair_value": '+$item.fair_value.ToString('0.00')+'}'
}
$json="["+[Environment]::NewLine+($lines -join (','+[Environment]::NewLine))+[Environment]::NewLine+"]"
$parsed=ConvertFrom-Json -InputObject $json
Check $parsed.Count 5 'JSON count'
for($k=0;$k -lt $parsed.Count;$k++) {
    $p=$parsed[$k]
    if (($p.PSObject.Properties.Name -join ',') -cne 'name,probability,fair_value' -or $p.name -cne $flooredRows[$k].name) { throw 'JSON row shape or name mismatch' }
    Check ([decimal]$p.probability) $flooredRows[$k].probability 'JSON probability'
    Check ([decimal]$p.fair_value) $flooredRows[$k].fair_value 'JSON value'
}
"Rate=$spot, opening cash=$adjustedCash, excess=$cashSurplus, shares=$shareMillions, invested capital=$capital, leverage=$borrowRatio, P1=$($computed.A.Rows[0].Revenue)"
"Original weighted=$originalWeighted, revised weighted=$weighted, printed weighted=$weightedPrinted"
"Revised opening cash=$($adjustedCash-$monarchFace), surplus cash=$($cashSurplus-$monarchFace), separate note=$monarchFace, E cash before sale=$($revised.E.CashBeforeSale)"
$diagnostics | Format-List
if ($WriteAudit) {
    $diagnostics | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $PSScriptRoot '03-refute-values.csv')
    $json | Set-Content -Encoding UTF8 -LiteralPath (Join-Path $PSScriptRoot '03-refute-outcome-check.json')
}
$json
