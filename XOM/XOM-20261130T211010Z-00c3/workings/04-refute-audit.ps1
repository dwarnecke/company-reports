$ErrorActionPreference = 'Stop'
# USD billions. Raw calendar drivers are transcribed from the model stage.
# The cash-flow and balance-sheet logic here is independent of the model script.
$history = @'
Line,FY25,YTD26,YTD25
Sales,323.905,308.193,243.866
TotalIncome,332.238,314.319,249.930
Pretax,41.268,47.627,33.237
Interest,0.603,0.705,0.440
AffiliateIncome,5.064,3.388,4.098
OtherIncome,3.269,2.738,1.966
CommonIncome,28.844,34.121,22.343
DDA,25.993,22.263,18.278
CashPPE,28.358,20.175,20.908
WCUse,7.728,1.641,5.000
SBC,0.812,0.780,0.601
Advances,4.133,1.579,0.973
Collections,3.406,1.431,0.949
NCICapital,0.088,0,0.068
CashInterestCapitalized,1.534,0.818,1.140
OCF,51.970,57.910,39.291
Borrowing,0.053,-8.326,-1.713
IdentifiedItems,-1.265,-2.895,-0.510
'@ | ConvertFrom-Csv
$calendarInputs = @'
Year,U,E,C,S,Oil,Gas,Brent,ChemPx,SpecPx,Uplift,EGross,CGross,SGross,SGA,RD,SBC,OtherOp,DDA,Capex,JV,Other,Tax,WC
2026,4.76,5.72,19.8,7.25,98,4.60,110,1.14,1.17,0.6,13.8,185,735,2.70,0.32,0.28,0.32,7.25,7.80,1.18,0.224,0.28,0.026
2027,4.93,5.72,20.9,7.62,79,4.55,86,1.08,1.10,0.7,9.9,171,675,10.9,1.30,1.05,1.28,27.6,30.0,4.70,1.30,0.29,0.026
2028,5.10,5.74,21.5,7.78,73,4.48,78,1.04,1.08,1.1,8.8,182,675,11.0,1.34,1.08,1.30,28.3,30.5,5.00,1.50,0.29,0.027
2029,5.30,5.77,22.1,7.94,71,4.52,76,1.04,1.09,1.5,8.8,190,688,11.2,1.38,1.11,1.32,29.0,31.5,5.20,1.75,0.29,0.028
2030,5.55,5.80,22.8,8.10,72,4.58,77,1.06,1.11,1.8,9.0,197,700,11.4,1.42,1.14,1.34,29.8,32.5,5.45,1.85,0.29,0.028
2031,5.68,5.82,23.3,8.27,73,4.65,78,1.08,1.13,2.0,9.1,202,712,11.6,1.46,1.17,1.36,30.6,33.0,5.60,1.90,0.29,0.028
2032,5.77,5.84,23.7,8.42,74,4.74,79,1.10,1.15,2.1,9.23,206,723,11.8,1.50,1.20,1.39,31.1,33.7,5.72,1.95,0.29,0.028
2033,5.85,5.85,24.0,8.54,75.4,4.83,80.5,1.12,1.17,2.15,9.35,210,735,12.0,1.54,1.23,1.42,31.7,34.4,5.85,2.00,0.29,0.028
2034,5.90,5.85,24.3,8.65,76.8,4.93,82.0,1.14,1.19,2.19,9.48,214,747,12.2,1.58,1.26,1.45,32.3,35.1,5.98,2.04,0.29,0.028
2035,5.94,5.85,24.6,8.76,78.3,5.03,83.5,1.16,1.21,2.22,9.61,218,760,12.4,1.62,1.30,1.48,32.9,35.9,6.11,2.08,0.29,0.028
2036,5.98,5.85,24.9,8.87,79.8,5.13,85.1,1.18,1.23,2.25,9.74,222,773,12.6,1.66,1.34,1.51,33.5,36.7,6.24,2.12,0.29,0.028
'@ | ConvertFrom-Csv
$scenarios = @'
ID,Probability,G,MoatReturn
A,0.60,0.0225,0.11
B,0.10,0.0225,0.11
C,0.15,0.0175,0.11
D,0.06,0.015,
E,0.08,0.015,0.11
F,0.01,,
'@ | ConvertFrom-Csv
$overlays = @'
ID,Field,FY2031,FY2036
B,Capture,14,45
B,DDA,0.24,0.63
B,Capex,0.72,0.95
B,Other,0.15,0.30
B,SGA,0.09,0.20
B,RD,0.10,0.14
C,U,-0.35,-0.75
C,Uplift,-2.10,-3.30
C,DDA,-0.75,-1.60
C,Capex,-1.80,-3.70
C,Other,0.25,0.35
C,SGA,0.12,0.18
D,U,-0.32,-0.58
D,Uplift,-2.10,-3.00
D,DDA,-0.55,-1.10
D,Capex,-1.25,-2.80
D,JV,-0.25,-0.45
D,Other,0.35,0.30
D,SGA,0.18,0.24
E,E,-0.46,-0.85
E,C,-1.60,-2.75
E,EGross,-2.10,-2.90
E,CGross,-34,-50
E,DDA,-0.18,-0.85
E,Capex,-0.65,-2.15
E,Other,1.10,0.35
E,Settlements,0.80,0.20
E,SGA,0.25,-0.15
'@ | ConvertFrom-Csv
# FY2025 Note 3 US and non-US external sales summed by segment; MD&A volumes.
$baseSales = @{U=39.389d; E=244.451d; C=22.209d; S=17.771d; Other=0.085d}
$baseVolume = @{U=4.736d; E=5.593d; C=21.303d; S=7.791d}
$baseOil = 65.18d
$baseGas = 4.28d
$baseBrent = 69d
$headlineRate = 0.0493d + 0.0441d
$commonShares = 4.079222444d + 0.040654d
$debtCost = 0.05d
$taxShield = 0.25d
$minorityShare = 0.035d
$cashFloor = 5d
$reportedCash = 12.153d
$reportedPPE = 296.955d
$receivables = 66.533d
$inventory = 21.532d + 3.270d
$otherCurrent = 4.137d
$tradeAndTaxPayables = 78.642d + 7.044d
$investments = 44.293d
$otherLongAssets = 22.044d
$financingDebt = 4.523d + 29.727d + 0.109d
$deferredTax = 39.320d
$otherLongClaims = 9.111d + 0.567d - 0.109d + 29.463d
$carryingMinority = 6.731d
$q4WC = 0.6d
$q4ReportedInterestProxy = 0.183d
$declaredDividend = 1.07d * 4.079222444d
$predateBuybacks = (20d - 15.110d) * 2d / 3d
# Nov. 23 tender results; interest dates and 30/360 from the note and offer documents.
$tenderNotes = @'
Series,Principal,PricePer1000,Coupon,CouponMonth,CouponDay
Pioneer2030,0.128679,896.86,0.019,8,15
Pioneer2031,0.097790,892.94,0.02150,7,15
Exxon2030,0.705413,957.85,0.03482,9,19
Exxon2040,0.832675,872.59,0.04227,9,19
'@ | ConvertFrom-Csv
$settlementMonth = 11
$settlementDay = 24
$stretch = 5
$distressYear = 5

if ((0.1d + 0.2d) -ne 0.3d -or ((1d + 0.1d) * (1d + 0.1d)) -ne 1.21d) {
    throw 'Decimal check failed.'
}

$ttm = @{}
foreach ($item in $history) { $ttm[$item.Line] = [decimal]$item.FY25 + [decimal]$item.YTD26 - [decimal]$item.YTD25 }
$ttm.EBIT = $ttm.Pretax + $ttm.Interest - $ttm.AffiliateIncome - $ttm.OtherIncome
$ttm.OtherInvestment = $ttm.Advances - $ttm.Collections - $ttm.NCICapital
$ttm.RawOwnerCash = $ttm.CommonIncome + $ttm.DDA - $ttm.CashPPE - $ttm.WCUse - $ttm.OtherInvestment + $ttm.Borrowing
$ttm.PureCapexRatio = ($ttm.CashPPE - $ttm.CashInterestCapitalized) / $ttm.CashPPE
$ttm.ExcludingIdentified = $ttm.CommonIncome - $ttm.IdentifiedItems
$ttm.ExcludingIdentifiedAndTiming = $ttm.ExcludingIdentified - (-3.941d + 0.336d)
$sepNWC = $receivables + $inventory + $otherCurrent - $tradeAndTaxPayables
$sepOtherNet = $investments + $otherLongAssets - $otherLongClaims - $deferredTax
$sepCapital = $cashFloor + $sepNWC + $reportedPPE + $sepOtherNet
if ($sepCapital -ne ($financingDebt + 272.520d - ($reportedCash - $cashFloor))) { throw 'Opening capital does not reconcile.' }
$leverage = $financingDebt / $sepCapital
Write-Output ('TTM ' + ($ttm | ConvertTo-Json -Compress))

[decimal]$tenderPrincipal = 0d
[decimal]$tenderCleanCash = 0d
[decimal]$tenderCoupon = 0d
[decimal]$tenderOverlap = 0d
[decimal]$tenderAvoided = 0d
foreach ($note in $tenderNotes) {
    $principal = [decimal]$note.Principal
    $coupon = [decimal]$note.Coupon
    $accrualDays = 30*($settlementMonth-[int]$note.CouponMonth) + $settlementDay-[int]$note.CouponDay
    $overlapDays = 30*($settlementMonth-9) + $settlementDay-30
    $tenderPrincipal += $principal
    $tenderCleanCash += $principal*[decimal]$note.PricePer1000/1000d
    $tenderCoupon += $principal*$coupon*[decimal]$accrualDays/360d
    $tenderOverlap += $principal*$coupon*[decimal]$overlapDays/360d
    $tenderAvoided += $principal*$coupon*[decimal](30-$settlementDay)/360d*(1d-$taxShield)
}
$tenderCash = $tenderCleanCash + $tenderCoupon
$netCashBridgeReduction = $tenderCash - $tenderOverlap - $tenderAvoided
Write-Output ('TENDER ' + (@{Principal=$tenderPrincipal; Clean=$tenderCleanCash; Accrued=$tenderCoupon; SettlementCash=$tenderCash
    DoubleCountCredit=$tenderOverlap; LateNovemberAfterTaxInterestSaved=$tenderAvoided; BridgeCashReduction=$netCashBridgeReduction} | ConvertTo-Json -Compress))

function Build-FiscalInputs($scenario) {
    $inflation = 1d
    foreach ($record in $calendarInputs) {
        $n = @{}
        foreach ($property in $record.PSObject.Properties) { $n[$property.Name] = [decimal]$property.Value }
        $n.Capture = 0d
        $n.Settlements = 0d
        $year = [int]$n.Year
        $inflation *= 1.02d
        if ($year -gt 2027) {
            foreach ($change in $overlays) {
                if ($change.ID -ne $scenario.ID) { continue }
                $middle = [decimal]$change.FY2031
                $end = [decimal]$change.FY2036
                $delta = $middle * ([decimal]($year-2027) / 4d)
                if ($year -gt 2031) { $delta = $middle + ($end - $middle) * ([decimal]($year-2031) / 5d) }
                $n[$change.Field] += $delta
            }
        }
        $f = 1d
        $days = 365d + [decimal][datetime]::IsLeapYear($year)
        if ($year -eq 2026) { $days = 92d; $f = 0.25d }
        $oilSalesIndex = 0.78d * $n.Oil / $baseOil + 0.22d * $n.Gas / $baseGas
        $energySalesIndex = 0.30d + 0.70d * $n.Brent / $baseBrent
        $renewal = 0d
        if ($year -gt 2031) { $renewal = [decimal]($year-2031) / 5d }
        $ccsFee = 59d + 9d*$renewal
        $ccsCost = 28d + 2d*$renewal
        $uSales = $baseSales.U * $n.U * $days / ($baseVolume.U * 365d) * $oilSalesIndex
        $eSales = $baseSales.E * $n.E * $days / ($baseVolume.E * 365d) * $energySalesIndex
        $cSales = $baseSales.C * $n.C * $f / $baseVolume.C * $n.ChemPx
        $sSales = $baseSales.S * $n.S * $f / $baseVolume.S * $n.SpecPx
        $oSales = $baseSales.Other * $f + $n.Capture*$ccsFee / 1000d
        $uUnit = 28d*$inflation + 0.47d*($n.Oil-$baseOil*$inflation) + 1.70d*($n.Gas-$baseGas*$inflation) + $n.Uplift
        $gross = ($days*($n.U*$uUnit + $n.E*$n.EGross) + $f*($n.C*$n.CGross + $n.S*$n.SGross) +
            $n.Capture*($ccsFee-$ccsCost)) / 1000d
        [pscustomobject]@{
            Sales=$uSales+$eSales+$cSales+$sSales+$oSales
            Upstream=$uSales; Energy=$eSales; Chemical=$cSales; Specialty=$sSales; Corporate=$oSales
            Gross=$gross; EBIT=$gross-$n.SGA-$n.RD-$n.SBC-$n.OtherOp-$n.DDA
            DDA=$n.DDA; Capex=$n.Capex; NWCpct=$n.WC; Other=$n.Other
            Affiliates=$n.JV; Settlements=$n.Settlements; Tax=$n.Tax
        }
    }
}

$firstFiscal = @(Build-FiscalInputs $scenarios[0])[0]
$q4OperatingAfterTax = $firstFiscal.EBIT * (1d - $firstFiscal.Tax)
$q4Income = $q4OperatingAfterTax*(1d-$minorityShare) + $firstFiscal.Affiliates - $q4ReportedInterestProxy*(1d-$taxShield)
$q4BeforeBorrowing = $q4Income + $firstFiscal.DDA - $firstFiscal.Capex - $q4WC - $firstFiscal.Other
# The pre-valuation bridge uses expensed interest only, so reported capex including capitalized cash interest remains appropriate.
$novCash = $reportedCash + $q4BeforeBorrowing * 2d/3d - $predateBuybacks
$novPPE = $reportedPPE + ($firstFiscal.Capex - $firstFiscal.DDA) * 2d/3d
$novNWC = $sepNWC + $q4WC * 2d/3d
$novOtherNet = $sepOtherNet + $firstFiscal.Other * 2d/3d
$cashAddback = $novCash - $cashFloor - $declaredDividend
Write-Output ('OPEN ' + (@{Rate=$headlineRate; Shares=$commonShares; L=$leverage; Q4Sales=$firstFiscal.Sales; Q4EBIT=$firstFiscal.EBIT; Q4NI=$q4Income; NovemberCash=$novCash; Excess=$cashAddback; Q4CashCapex=$firstFiscal.Capex+$firstFiscal.Other; CashRate=$ttm.PureCapexRatio} | ConvertTo-Json -Compress))

function Rebuild-Value($scenario, [decimal]$discountRate, [decimal]$netDebtShare, [bool]$freeze,
    [bool]$correctCapex, [bool]$correctDecemberTax, [bool]$correctTender) {
    $bridgeDebt = $financingDebt
    $bridgeCash = $novCash
    if ($correctTender) {
        $bridgeDebt -= $tenderPrincipal
        $bridgeCash -= $netCashBridgeReduction
    }
    $availableCash = $bridgeCash-$cashFloor-$declaredDividend
    if ($scenario.ID -eq 'F') {
        $assetRecoveries = $bridgeCash + $receivables*0.75d + $inventory*0.60d + $novPPE*0.33d +
            $investments*0.40d + ($otherCurrent+$otherLongAssets)*0.10d
        $claims = $bridgeDebt + $tradeAndTaxPayables + $otherLongClaims + $deferredTax*0.5d +
            $carryingMinority + $declaredDividend + 35d + 8d
        $df = 1d
        for ($i = 0; $i -lt $distressYear; $i++) { $df /= 1d+$discountRate }
        $unfloored = ($assetRecoveries-$claims)*$df/$commonShares
        return [pscustomobject]@{
            Value=[math]::Max(0d,[decimal]$unfloored); Raw=$unfloored
            AssetRecoveries=$assetRecoveries; Claims=$claims; Residual=$assetRecoveries-$claims
            OpeningDebt=$bridgeDebt; NovemberCash=$bridgeCash
        }
    }

    $fiscal = @(Build-FiscalInputs $scenario)
    $g = [decimal]$scenario.G
    $R = $discountRate
    $targetReturn = $headlineRate
    if ($scenario.MoatReturn) { $R = [decimal]$scenario.MoatReturn; $targetReturn = $R }
    $currentNWC = $novNWC
    $fixedAssets = $novPPE
    $otherAssetsLessLiabilities = $novOtherNet
    $openingDebt = $bridgeDebt
    $bookEquity = $cashFloor+$currentNWC+$fixedAssets+$otherAssetsLessLiabilities-$openingDebt
    $df = 1d
    $presentInterim = 0d
    $previousSales = 0d
    $checkResidual = 0d
    $rows = for ($i = 1; $i -le 10; $i++) {
        $old = $fiscal[$i-1]
        $new = $fiscal[$i]
        $december = (1d / 12d)
        if ($i -eq 1) { $december = 1d / 3d }
        $newYear = 11d / 12d
        $sales = $old.Sales*$december + $new.Sales*$newYear
        $depreciation = $old.DDA*$december + $new.DDA*$newYear
        $grossCapex = $old.Capex*$december + $new.Capex*$newYear
        $capex = $grossCapex
        if ($correctCapex) { $capex *= $ttm.PureCapexRatio }
        $ebit = $old.EBIT*$december + $new.EBIT*$newYear
        $affiliateIncome = $old.Affiliates*$december + $new.Affiliates*$newYear
        $otherInvestment = $old.Other*$december + $new.Other*$newYear
        $wcRatio = $new.NWCpct
        if ($i -eq $stretch) {
            $held = @{EBIT=$ebit/$sales; DDA=$depreciation/$sales; K=$capex/$sales; WC=$wcRatio}
        }
        if ($freeze -and $i -gt $stretch) {
            $ebit = $held.EBIT*$sales
            $depreciation = $held.DDA*$sales
            $capex = $held.K*$sales
            $wcRatio = $held.WC
        }
        $opexTax = $ebit*$new.Tax
        if ($correctDecemberTax -and $i -eq 1) {
            $opexTax = $old.EBIT*$december*$old.Tax + $new.EBIT*$newYear*$new.Tax
        }
        $nopat = ($ebit-$opexTax)*(1d-$minorityShare) + $affiliateIncome
        $interest = $openingDebt*$debtCost
        $netIncome = $nopat-$interest*(1d-$taxShield)
        $endingNWC = $wcRatio*$sales
        $wcSpend = $endingNWC-$currentNWC
        $reinvestment = $capex-$depreciation+$wcSpend+$otherInvestment
        if ($i -gt $stretch -and -not $freeze) {
            $phase = [decimal]($i-$stretch) / [decimal](10-$stretch)
            $reinvestment = (1d-$phase)*$reinvestment + $phase*$nopat*$g/$targetReturn
            $capex = $reinvestment + $depreciation - $wcSpend - $otherInvestment
        }
        $netBorrowing = $reinvestment*$netDebtShare
        $ownerCash = $netIncome - $reinvestment + $netBorrowing
        $df /= 1d+$discountRate
        $presentInterim += $ownerCash*$df

        # E cash settlements transfer an equal amount out of liabilities and out of
        # the assets portion of other spending, so the net operating move is still Other.
        $fixedAssets += $capex-$depreciation
        $otherAssetsLessLiabilities += $otherInvestment
        $currentNWC = $endingNWC
        $openingDebt += $netBorrowing
        $bookEquity += $netIncome-$ownerCash
        $gap = [math]::Abs([decimal]($cashFloor+$currentNWC+$fixedAssets+$otherAssetsLessLiabilities-$openingDebt-$bookEquity))
        if ($gap -gt $checkResidual) { $checkResidual = $gap }
        if ($gap -gt 0.00000001d) { throw "Unbalanced $($scenario.ID) period $i." }

        $salesGrowth = $null
        if ($previousSales -gt 0d) { $salesGrowth = $sales/$previousSales - 1d }
        $previousSales = $sales
        [pscustomobject]@{
            Period=$i; Sales=$sales; SalesGrowth=$salesGrowth; EBIT=$ebit; OperatingTax=$opexTax
            NOPAT=$nopat; NI=$netIncome; DDA=$depreciation; Capex=$capex; WCSpend=$wcSpend; Other=$otherInvestment
            NetInvestment=$reinvestment; Borrowing=$netBorrowing; OwnerCash=$ownerCash; PV=$ownerCash*$df
            Debt=$openingDebt; Equity=$bookEquity; PPE=$fixedAssets; NWC=$currentNWC; OtherNet=$otherAssetsLessLiabilities
            DebtInterest=$interest
        }
    }
    $last = $rows[9]
    $p11Nopat = $last.NOPAT*(1d+$g)
    $p11NI = $p11Nopat - $last.Debt*$debtCost*(1d-$taxShield)
    $p11Investment = $p11Nopat*$g/$R
    if ($freeze) {
        $p11Investment = ($held.K-$held.DDA)*$last.Sales*(1d+$g) + $last.NWC*$g + $last.Other*(1d+$g)
    }
    $p11Borrowing = $p11Investment*$netDebtShare
    $p11Owner = $p11NI - $p11Investment + $p11Borrowing
    $terminal = $p11Owner/($discountRate-$g)
    $terminalPV = $terminal*$df
    $raw = ($presentInterim+$terminalPV+$availableCash)/$commonShares
    [pscustomobject]@{
        Value=[math]::Max(0d,[decimal]$raw); Raw=$raw; InterimPV=$presentInterim; TerminalPV=$terminalPV; TV=$terminal
        P11NOPAT=$p11Nopat; P11NI=$p11NI; P11NetInvestment=$p11Investment; P11Borrow=$p11Borrowing; P11Owner=$p11Owner
        ActualReturn=$R; ReinvestmentShare=$p11Investment/$p11Nopat
        P1=$rows[0]; P5=$rows[4]; P10=$last; Years=$rows; FrozenAtP5=$held; MaxBalanceGap=$checkResidual
        Excess=$availableCash; NovemberCash=$bridgeCash; OpeningDebt=$bridgeDebt
    }
}

$summary = foreach ($scenario in $scenarios) {
    $old = Rebuild-Value $scenario $headlineRate $leverage $false $false $false $false
    $capexFix = Rebuild-Value $scenario $headlineRate $leverage $false $true $false $false
    $taxFix = Rebuild-Value $scenario $headlineRate $leverage $false $true $true $false
    $fullFix = Rebuild-Value $scenario $headlineRate $leverage $false $true $true $true
    $minus = Rebuild-Value $scenario ($headlineRate-0.01d) $leverage $false $true $true $true
    $plus = Rebuild-Value $scenario ($headlineRate+0.01d) $leverage $false $true $true $true
    $zeroBorrow = Rebuild-Value $scenario $headlineRate 0d $false $true $true $true
    $noFade = Rebuild-Value $scenario $headlineRate $leverage $true $true $true $true
    Write-Host ($scenario.ID + ' REBUILT ' + ($old | Select-Object -Property * -ExcludeProperty Years | ConvertTo-Json -Depth 4 -Compress))
    Write-Host ($scenario.ID + ' CORRECTED ' + ($fullFix | Select-Object -Property * -ExcludeProperty Years | ConvertTo-Json -Depth 4 -Compress))
    if ($scenario.ID -ne 'F') {
        # Compare only after the independent reconstruction is complete.
        $inspectionPath = Join-Path $PSScriptRoot ("03-model-{0}-annual.csv" -f $scenario.ID)
        if (Test-Path -LiteralPath $inspectionPath) {
            $inspection = @(Import-Csv -LiteralPath $inspectionPath)
            if ($inspection.Count -ne 10) { throw 'Expected ten model periods.' }
            $fields = @{Sales='Sales'; EBIT='EBIT'; NI='NI'; DDA='DDA'; Capex='Capex'; WCMove='WCSpend';
                Other='Other'; Borrow='Borrowing'; Owner='OwnerCash'; PV='PV'; Debt='Debt'; Equity='Equity';
                WC='NWC'; PPE='PPE'; OtherNet='OtherNet'}
            for ($i = 0; $i -lt $inspection.Count; $i++) {
                $reference = $inspection[$i]
                $independent = $old.Years[$i]
                foreach ($field in $fields.Keys) {
                    $check = [decimal]$reference.$field - [decimal]$independent.($fields[$field])
                    if ([math]::Abs($check) -gt 0.00000001d) { throw "Difference $($scenario.ID) $i $field" }
                }
                $assets = [decimal]$reference.Cash + [decimal]$reference.OpCA + [decimal]$reference.PPE + [decimal]$reference.OtherAssets
                $liabilitiesAndEquity = [decimal]$reference.OpCL + [decimal]$reference.OtherLiabs + [decimal]$reference.Debt + [decimal]$reference.Equity
                if ([math]::Abs($assets-$liabilitiesAndEquity) -gt 0.00000001d) { throw 'Gross model balance failed.' }
            }
        }
        $originalFade = Rebuild-Value $scenario $headlineRate $leverage $true $false $false
        $incrementalMargin = ($old.P10.EBIT - 33.538d)/($old.P10.Sales - $baseSales.U - $baseSales.E - $baseSales.C - $baseSales.S - $baseSales.Other)
        Write-Host ($scenario.ID + ' TEST ' + (@{OldFrozen=$originalFade.Value; OldRatios=$originalFade.FrozenAtP5;
            RevisedRatios=$noFade.FrozenAtP5; IncrementalMargin=$incrementalMargin} | ConvertTo-Json -Compress))
        $fullFix.Years | Export-Csv -NoTypeInformation -LiteralPath (Join-Path $PSScriptRoot ("04-refute-{0}-annual.csv" -f $scenario.ID))
    }
    [pscustomobject]@{
        ID=$scenario.ID; Probability=[decimal]$scenario.Probability; Original=$old.Value; R1=$capexFix.Value; R2=$taxFix.Value; R3=$fullFix.Value
        Minus=$minus.Value; Plus=$plus.Value; NoBorrow=$zeroBorrow.Value; NoFade=$noFade.Value; Unfloored=$fullFix.Raw
    }
}
[decimal]$sumProbability = 0d
[decimal]$weightedOld = 0d
[decimal]$weightedR1 = 0d
[decimal]$weightedR2 = 0d
[decimal]$weightedR3 = 0d
foreach ($item in $summary) {
    $sumProbability += $item.Probability
    $weightedOld += $item.Probability*$item.Original
    $weightedR1 += $item.Probability*$item.R1
    $weightedR2 += $item.Probability*$item.R2
    $weightedR3 += $item.Probability*$item.R3
}
if ($sumProbability -ne 1d) { throw 'Probability sum failed.' }
Write-Output ('SUMMARY ' + ($summary | ConvertTo-Json -Compress))
Write-Output ('WEIGHTED ' + (@{Original=$weightedOld; AfterR1=$weightedR1; AfterR2=$weightedR2; Corrected=$weightedR3
    R1Change=$weightedR1-$weightedOld; R2Change=$weightedR2-$weightedR1; R3Change=$weightedR3-$weightedR2;
    Probability=$sumProbability} | ConvertTo-Json -Compress))
