$ErrorActionPreference = 'Stop'

# Review-stage independent check of the Refute corrections.
# USD millions except per-share data. The Refute file supplies only its stated
# driver arrays and constants; this script uses a separately coded forecast and
# a 500-year explicit terminal roll-forward rather than its closed-form formula.
. "$PSScriptRoot\04-refute-independent-recompute.ps1" | Out-Null

[decimal]$decimalTest = ([decimal]7 / [decimal]4) + ([decimal]9 / [decimal]4)
if ($decimalTest -ne [decimal]4) { throw 'Decimal arithmetic sanity check failed.' }

function Get-ReviewForecast {
    param([pscustomobject]$Spec, [decimal]$DiscountRate)

    [decimal]$americas = $openingAmericas
    [decimal]$apac = $openingApac
    [decimal]$emea = $openingEmea
    [decimal]$nwc = $openingNwc
    [decimal]$debt = $openingDebt
    [decimal]$discountFactor = 1
    [decimal]$pvExplicit = 0
    $rows = @()

    for ($i=0; $i -lt 10; $i++) {
        $americas = $americas * (1 + $Spec.AmericasGrowth[$i])
        $apac = $apac * (1 + $Spec.ApacGrowth[$i])
        $emea = $emea * (1 + $Spec.EmeaGrowth[$i])
        [decimal]$revenue = $americas + $apac + $emea
        [decimal]$operatingProfit = $revenue * $Spec.OperatingMargin[$i]
        [decimal]$interest = $debt * $Spec.InterestRate[$i]
        [decimal]$pretax = $operatingProfit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $Spec.TaxRate[$i] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $revenue * $Spec.DaRatio[$i]
        [decimal]$capex = $revenue * $Spec.CapexRatio[$i]
        [decimal]$endingNwc = $revenue * $Spec.NwcRatio[$i]
        [decimal]$wcInvestment = $endingNwc - $nwc
        [decimal]$other = $revenue * $Spec.OtherRatio[$i]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        $debt = $debt + $netBorrowing
        $nwc = $endingNwc
        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$pv = $ownerCash / $discountFactor
        $pvExplicit = $pvExplicit + $pv
        $rows += [pscustomobject]@{
            Period=$i+1; Revenue=$revenue; OperatingProfit=$operatingProfit
            NetIncome=$netIncome; DA=$da; Capex=$capex; EndingNwc=$endingNwc
            WcInvestment=$wcInvestment; Other=$other; NetInvestment=$netInvestment
            NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingDebt=$debt; PV=$pv
        }
    }

    # Explicitly roll P11-P510. This independently checks the closed-form
    # terminal continuation used by Refute and leaves a sub-cent tail.
    [decimal]$terminalPv = 0
    [decimal]$lastTerminalPv = 0
    [decimal]$priorTerminalPv = 0
    [decimal]$year11OwnerCash = 0
    [decimal]$terminalRevenue = $rows[-1].Revenue
    [decimal]$terminalNwc = $rows[-1].EndingNwc
    [decimal]$terminalDebt = $rows[-1].EndingDebt
    [decimal]$g = $Spec.TerminalGrowth
    for ($j=1; $j -le 500; $j++) {
        $terminalRevenue = $terminalRevenue * (1 + $g)
        [decimal]$operatingProfit = $terminalRevenue * $Spec.OperatingMargin[9]
        [decimal]$interest = $terminalDebt * $Spec.InterestRate[9]
        [decimal]$pretax = $operatingProfit - $interest
        [decimal]$tax = 0
        if ($pretax -gt 0) { $tax = $pretax * $Spec.TaxRate[9] }
        [decimal]$netIncome = $pretax - $tax
        [decimal]$da = $terminalRevenue * $Spec.DaRatio[9]
        [decimal]$capex = $terminalRevenue * $Spec.CapexRatio[9]
        [decimal]$endingNwc = $terminalRevenue * $Spec.NwcRatio[9]
        [decimal]$wcInvestment = $endingNwc - $terminalNwc
        [decimal]$other = $terminalRevenue * $Spec.OtherRatio[9]
        [decimal]$netInvestment = $capex - $da + $wcInvestment + $other
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $wcInvestment - $other + $netBorrowing
        if ($j -eq 1) { $year11OwnerCash = $ownerCash }
        $terminalDebt = $terminalDebt + $netBorrowing
        $terminalNwc = $endingNwc
        $discountFactor = $discountFactor * (1 + $DiscountRate)
        [decimal]$terminalYearPv = $ownerCash / $discountFactor
        $terminalPv = $terminalPv + $terminalYearPv
        if ($j -eq 499) { $priorTerminalPv = $terminalYearPv }
        if ($j -eq 500) { $lastTerminalPv = $terminalYearPv }
    }
    [decimal]$tailRatio = $lastTerminalPv / $priorTerminalPv
    [decimal]$tailBound = [decimal][math]::Abs([double]($lastTerminalPv * $tailRatio / (1-$tailRatio)))
    [decimal]$bruteEquity = $pvExplicit + $terminalPv + $excessAssets
    [decimal]$brutePerShare = $bruteEquity / $shares

    # Reproduce the pre-Refute one-stage Gordon result for the rate and R2
    # effect checks, using the independently generated P11 cash flow.
    [decimal]$p10DiscountFactor = 1
    1..10 | ForEach-Object { $p10DiscountFactor = $p10DiscountFactor * (1 + $DiscountRate) }
    [decimal]$gordonTerminal = $year11OwnerCash / ($DiscountRate-$g)
    [decimal]$gordonEquity = $pvExplicit + $gordonTerminal/$p10DiscountFactor + $excessAssets
    [decimal]$gordonPerShare = $gordonEquity/$shares

    [pscustomobject]@{
        Id=$Spec.Id; Name=$Spec.Name; Probability=$Spec.Probability; Rows=$rows
        PvExplicit=$pvExplicit; TerminalPv=$terminalPv; TailBound=$tailBound
        BruteEquity=$bruteEquity; BrutePerShare=$brutePerShare
        GordonPerShare=$gordonPerShare; Year11OwnerCash=$year11OwnerCash
    }
}

# Independently recompute the baseline lines touched in Refute.
$reviewTtm = @(
    [pscustomobject]@{Line='Revenue'; Value=[decimal]10229.9+[decimal]10236.6-[decimal]7349.9},
    [pscustomobject]@{Line='Net income'; Value=[decimal]1332.8+[decimal]1652.4-[decimal]887.2},
    [pscustomobject]@{Line='D&A'; Value=[decimal]308.6+[decimal]331.4-[decimal]220.3},
    [pscustomobject]@{Line='Capex'; Value=[decimal]226.4+[decimal]430.3-[decimal]131.4},
    [pscustomobject]@{Line='Working-capital investment'; Value=[decimal]-339.3+[decimal]-540.5-[decimal]166.7},
    [pscustomobject]@{Line='Net borrowing'; Value=[decimal]-20.9+[decimal]12.0-([decimal]-15.7)}
)
[decimal]$reviewOwnerCash =
    ($reviewTtm | Where-Object Line -eq 'Net income').Value +
    ($reviewTtm | Where-Object Line -eq 'D&A').Value -
    ($reviewTtm | Where-Object Line -eq 'Capex').Value -
    ($reviewTtm | Where-Object Line -eq 'Working-capital investment').Value +
    ($reviewTtm | Where-Object Line -eq 'Net borrowing').Value
[decimal]$reviewOwnerCashAfterOther = $reviewOwnerCash-[decimal]1267.2-[decimal]29.0

$oldRateReview = @()
$newRateReview = @()
foreach ($spec in $specs) {
    $oldRateReview += Get-ReviewForecast $spec $originalR
    $newRateReview += Get-ReviewForecast $spec $r
}

# Independent O5 check.
[decimal]$reviewO5Revenue = 12000
[decimal]$reviewO5NetIncome = $reviewO5Revenue*(-0.02)-$openingDebt*0.08
[decimal]$reviewO5Da = $reviewO5Revenue*0.04
[decimal]$reviewO5Capex = $reviewO5Revenue*0.02
[decimal]$reviewO5Wc = $reviewO5Revenue*0.15-$openingNwc
[decimal]$reviewO5Other = $reviewO5Revenue*0.015
[decimal]$reviewO5OwnerCash = $reviewO5NetIncome+$reviewO5Da-$reviewO5Capex-$reviewO5Wc-$reviewO5Other
[decimal]$reviewO5Unfloored = $excessAssets+$reviewO5OwnerCash/(1+$r)
[decimal]$reviewO5Value = 0
if ($reviewO5Unfloored -gt 0) { $reviewO5Value=$reviewO5Unfloored/$shares }

# Final table and weighted value checks.
$descriptions = @{
    O1='Commercial 800VDC, liquid cooling, converged infrastructure and UIG produce documented system pull-through, share gains and rising service attachment while owner-cash margins remain high.'
    O2='Backlog converts and data-center demand grows, but open architectures and strong rivals keep growth, margins and owner-cash returns below the architecture-leader path.'
    O3='Data-center demand remains healthy, but Vertiv-specific capacity, project, product-qualification, quality or acquisition failures impair conversion, margins and owner cash.'
    O4='A broad AI and data-center buildout reversal causes cancellations, customer-advance refunds, excess inventory and capacity, and an extended owner-cash impairment without restructuring.'
    O5='A compound operating and financing shock prevents Vertiv from meeting or refinancing obligations and leaves common equity with zero recovery in the representative restructuring path.'
}
$finalOutcomes = @()
foreach ($forecast in $newRateReview) {
    [decimal]$roundedValue = [math]::Round($forecast.BrutePerShare,2,[MidpointRounding]::AwayFromZero)
    $finalOutcomes += [pscustomobject]@{
        id=$forecast.Id; name=$forecast.Name; description=$descriptions[$forecast.Id]
        probability=$forecast.Probability; fair_value=$roundedValue
    }
}
$finalOutcomes += [pscustomobject]@{
    id='O5'; name='Financial distress'; description=$descriptions['O5']
    probability=[decimal]0.02; fair_value=[decimal]0.00
}
[decimal]$probabilityCheck = ($finalOutcomes | ForEach-Object probability | Measure-Object -Sum).Sum
[decimal]$weightedUnrounded = 0
foreach ($forecast in $newRateReview) { $weightedUnrounded += $forecast.Probability*$forecast.BrutePerShare }
$weightedUnrounded += [decimal]0.02*$reviewO5Value
[decimal]$weightedFromDisplayed = 0
foreach ($outcome in $finalOutcomes) { $weightedFromDisplayed += $outcome.probability*$outcome.fair_value }

if ([math]::Abs([double]($probabilityCheck-1)) -gt 1e-9) { throw 'Probability total failed.' }
if (($finalOutcomes.id | Sort-Object -Unique).Count -ne $finalOutcomes.Count) { throw 'Outcome IDs are not unique.' }
if ([math]::Round($weightedUnrounded,2,[MidpointRounding]::AwayFromZero) -ne [decimal]137.14) { throw 'Weighted value does not round to 137.14.' }

# Exact JSON text intended for the final response. Parse it and compare every
# numeric and identifying field with the independently recomputed table.
$jsonText = @'
[
  {"id":"O1","name":"Architecture leader","description":"Commercial 800VDC, liquid cooling, converged infrastructure and UIG produce documented system pull-through, share gains and rising service attachment while owner-cash margins remain high.","probability":0.30,"fair_value":248.84},
  {"id":"O2","name":"Balanced scaling","description":"Backlog converts and data-center demand grows, but open architectures and strong rivals keep growth, margins and owner-cash returns below the architecture-leader path.","probability":0.42,"fair_value":119.98},
  {"id":"O3","name":"Execution overload","description":"Data-center demand remains healthy, but Vertiv-specific capacity, project, product-qualification, quality or acquisition failures impair conversion, margins and owner cash.","probability":0.14,"fair_value":60.82},
  {"id":"O4","name":"Buildout reversal","description":"A broad AI and data-center buildout reversal causes cancellations, customer-advance refunds, excess inventory and capacity, and an extended owner-cash impairment without restructuring.","probability":0.12,"fair_value":29.86},
  {"id":"O5","name":"Financial distress","description":"A compound operating and financing shock prevents Vertiv from meeting or refinancing obligations and leaves common equity with zero recovery in the representative restructuring path.","probability":0.02,"fair_value":0.00}
]
'@
$parsed = $jsonText | ConvertFrom-Json
if ($parsed.Count -ne $finalOutcomes.Count) { throw 'JSON count mismatch.' }
if (($parsed.id | Sort-Object -Unique).Count -ne $parsed.Count) { throw 'JSON IDs are not unique.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    if ($parsed[$i].id -ne $finalOutcomes[$i].id -or $parsed[$i].name -ne $finalOutcomes[$i].name) { throw 'JSON identity mismatch.' }
    if ([decimal]$parsed[$i].probability -ne $finalOutcomes[$i].probability) { throw 'JSON probability mismatch.' }
    if ([decimal]$parsed[$i].fair_value -ne $finalOutcomes[$i].fair_value) { throw 'JSON value mismatch.' }
    if (-not ($parsed[$i].probability -is [ValueType]) -or -not ($parsed[$i].fair_value -is [ValueType])) { throw 'JSON numeric field parsed as nonnumeric.' }
}

Write-Output ('Review date={0}; decimal test={1:N6}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz'),$decimalTest)
Write-Output ('TTM revenue={0:N1}; net income={1:N1}; D&A={2:N1}; capex={3:N1}; WC investment={4:N1}; net borrowing={5:N1}' -f `
    $reviewTtm[0].Value,$reviewTtm[1].Value,$reviewTtm[2].Value,$reviewTtm[3].Value,$reviewTtm[4].Value,$reviewTtm[5].Value)
Write-Output ('TTM owner cash raw={0:N1}; after identified other reinvestment={1:N1}' -f $reviewOwnerCash,$reviewOwnerCashAfterOther)
Write-Output ('Probability total={0:N12}; weighted unrounded={1:N9}; weighted from displayed values={2:N6}' -f $probabilityCheck,$weightedUnrounded,$weightedFromDisplayed)
for ($i=0; $i -lt $newRateReview.Count; $i++) {
    $old=$oldRateReview[$i]; $new=$newRateReview[$i]; $prior=$forecasts[$i]
    Write-Output ('{0}: old Gordon={1:N9}; new Gordon={2:N9}; brute final={3:N9}; prior Refute={4:N9}; difference={5:N12}; tail bound={6:E3}' -f `
        $new.Id,$old.GordonPerShare,$new.GordonPerShare,$new.BrutePerShare,$prior.CorrectedPerShare,($new.BrutePerShare-$prior.CorrectedPerShare),($new.TailBound/$shares))
    Write-Output ('    R1 rate effect={0:N9}; R2 terminal effect={1:N9}' -f `
        ($new.GordonPerShare-$old.GordonPerShare),($new.BrutePerShare-$new.GordonPerShare))
}
Write-Output ('O5 owner cash={0:N3}; unfloored equity={1:N3}; final={2:N2}' -f $reviewO5OwnerCash,$reviewO5Unfloored,$reviewO5Value)
Write-Output ('JSON parsed={0}; unique IDs={1}; numeric fields and table match=1' -f $parsed.Count,(($parsed.id | Sort-Object -Unique).Count))
Write-Output $jsonText
