[CmdletBinding()]
param([switch]$Save)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

# Independent model uses stated assumptions and re-entered filed inputs.
$Sep = @{
    Asset=122357; Equity=80581; Nci=2839; Notes=10034; ShortBank=5855; LongBank=5878
    Cash=22633; CurrentDeposits=12719; LongDeposits=16140; Listed=18608; Associates=2759
    OtherInvestments=1074; AR=3659; Inventory=96; Prepay=4132; AP=7098; Deferred=4844
    Payables=4232; CurrentPut=218; LongPut=230; Fixed=1645; Land=2236; Intangible=5550; Goodwill=29773
    NineMonthSales=25769; NineMonthCommon=6716; QuarterSales=8941
}
$Historic = @{
    Sales25=32902; Sales24=28401; Sales23=27752; SalesNine25=24261
    EBIT25=13364; EBITNine25=10524; EBITNine26=8402; QuarterlyEbit=2720
    InterestQ3=256; OtherGainQ3=173; Interest25=1054; OtherGain25=2632; InterestNine25=796
    OtherGainNine25=2665; InterestNine26=731; OtherGainNine26=391
    Net25=11353; NetNine25=9067; NetNine26=6909; Common25=11056; CommonNine25=8853
    AnnualBasic=3067255442; SepNineBasic=3063014206; DecIssued=3147809000; DecTrust=48550176
    JuneIssued=3301604303; DeferredAcquisitionShares=2203466; JuneTrust=42074118; H1Buyback=43479650; Q3Buyback=34700000
    SepBasic=3138478643; SepDiluted=3159867702
}
$Contracts = @(
    @{Face=[decimal]500; Existing=[decimal]0.02; Due=[datetime]'2030-09-03'}
    @{Face=[decimal]500; Existing=[decimal]0.0505; Due=[datetime]'2031-09-10'}
    @{Face=[decimal]500; Existing=[decimal]0.0565; Due=[datetime]'2036-09-10'}
)
$IndustrySizes = @{
    A=@([decimal]6813,[decimal]8128); B=@([decimal]7946.4,[decimal]11416.4); C=@([decimal]4068.6,[decimal]3212)
}
[decimal]$RiskFree = 0.0508
[decimal]$Premium = 0.0462
[decimal]$MinoritySalesShare = 0.0075
[decimal]$MaturityShare = 0.025
[decimal]$Tolerance = 0.0000001
[decimal]$SalesBase = [decimal]$Sep.NineMonthSales / $CnyPerUsd
[decimal]$Rate = $RiskFree + $Premium

function Sum-Decimal($Amounts) {
    [decimal]$total = 0
    foreach ($item in $Amounts) { $total += [decimal]$item }
    $total
}
function Assert-Near([decimal]$A, [decimal]$B, [string]$Label) {
    if ([math]::Abs($A - $B) -gt $Tolerance) { throw "$Label does not reconcile: $A and $B" }
}
function PV-Amount([decimal]$Cash, [decimal]$AnnualRate, [int]$Period) {
    for ($n = 1; $n -le $Period; $n++) { $Cash /= 1 + $AnnualRate }
    $Cash
}
Assert-Near (PV-Amount 121 0.10 2) 100 'Known two-year calculation'

[decimal]$grossCash = (Sum-Decimal @($Sep.Cash,$Sep.CurrentDeposits,$Sep.LongDeposits)) / $CnyPerUsd
[decimal]$debtAtValuation = (Sum-Decimal @($Sep.Notes,$Sep.ShortBank,$Sep.LongBank)) / $CnyPerUsd
[decimal]$puts = [decimal]($Sep.CurrentPut + $Sep.LongPut) / $CnyPerUsd
[decimal]$bookNci = [decimal]$Sep.Nci / $CnyPerUsd
[decimal]$portfolio = [decimal]($Sep.Listed + $Sep.Associates + $Sep.OtherInvestments) / $CnyPerUsd
[decimal]$operatingCapital = ($Sep.Equity / $CnyPerUsd) + $debtAtValuation - $grossCash - $portfolio + $puts + $MinimumCash
[decimal]$leverage = $debtAtValuation / $operatingCapital
[decimal]$openingWorkingAssets = $MinimumCash + [decimal]($Sep.AR + $Sep.Inventory + $Sep.Prepay) / $CnyPerUsd
[decimal]$openingWorkingLiab = [decimal]($Sep.AP + $Sep.Deferred + $Sep.Payables - $Sep.CurrentPut) / $CnyPerUsd
[decimal]$openingProductive = [decimal]($Sep.Fixed + $Sep.Land + $Sep.Intangible + $Sep.Goodwill) / $CnyPerUsd
[decimal]$legacyOpAssets = [decimal]$Sep.Asset / $CnyPerUsd - $grossCash - $portfolio - $openingWorkingAssets + $MinimumCash - $openingProductive
[decimal]$legacyOpLiab = [decimal]($Sep.Asset - $Sep.Equity) / $CnyPerUsd - $debtAtValuation - $puts - $openingWorkingLiab
Assert-Near ($openingWorkingAssets - $openingWorkingLiab + $openingProductive + $legacyOpAssets - $legacyOpLiab) $operatingCapital 'Filed operating capital'

[decimal]$fourthBasic = ([decimal]$Historic.AnnualBasic * 365 - [decimal]$Historic.SepNineBasic * 273) / 92
[decimal]$treasuryShareProxy = $Historic.DecIssued - $Historic.DecTrust - $fourthBasic
[decimal]$pointWithDilution = ([decimal]$Historic.JuneIssued - $Historic.JuneTrust - $treasuryShareProxy - 2 * (Sum-Decimal @($Historic.H1Buyback,$Historic.Q3Buyback)) + $Historic.SepDiluted - $Historic.SepBasic) / 2000000
Assert-Near ([decimal]::Round($pointWithDilution,6)) $Shares 'Point-in-time ADS proxy'

$revenueLines = @('Music','Ad','Events','Merchandise','Licensing','Audio','Social')
[decimal]$q4Sales = Sum-Decimal ($revenueLines | ForEach-Object { $FourthQuarter26[$_] })
[decimal]$q4Core = $q4Sales * $FourthQuarter26.CoreMargin
[decimal]$faceTotal = Sum-Decimal ($Contracts | ForEach-Object { $_.Face })
[decimal]$couponAtValuation = Sum-Decimal ($Contracts | ForEach-Object { $_.Existing * $_.Face })
[decimal]$interestFullFirstYear = $couponAtValuation + ($debtAtValuation - $faceTotal) * $MaturityShare
[decimal]$q4Common = ($q4Core - $interestFullFirstYear / 4) * (1 - $FourthQuarter26.Tax) - $FourthQuarter26.Minority
[decimal]$q4TangibleChange = $FourthQuarter26.Capex + $FourthQuarter26.Other - $FourthQuarter26.Da
$q4Start = [datetime]'2026-09-30'
$q4Finish = [datetime]'2026-12-31'
[decimal]$q4Elapsed = [decimal]($ValuationDate - $q4Start).Days / ($q4Finish - $q4Start).Days
[decimal]$q4Stub = 1 - $q4Elapsed
[decimal]$cashGenerated = ($q4Common - $q4TangibleChange - $FourthQuarter26.Working) * $q4Elapsed
[decimal]$openingFixed = $openingProductive + $q4TangibleChange * $q4Elapsed
[decimal]$availableCash = ($grossCash + $cashGenerated - $HistoricalPayoutPreDate - $MinimumCash - $UnavailableCash) * (1 - $CashWithholding)
[decimal]$excess = $availableCash + [decimal]$Sep.Listed / $CnyPerUsd * $ListedAvailability + [decimal]($Sep.Associates + $Sep.OtherInvestments) / $CnyPerUsd * $OtherInvestmentAvailability - $puts
[decimal]$fy26Sales = $SalesBase + $q4Sales

function Interpolate-Calendar($Series, [int]$FiscalYear) {
    if ($Series.Count -eq 10) { return [decimal]$Series[$FiscalYear - 2027] }
    if ($FiscalYear -le 2031) {
        $left = 0; [decimal]$fraction = [decimal]($FiscalYear - 2027) / 4
    } elseif ($FiscalYear -le 2034) {
        $left = 1; [decimal]$fraction = [decimal]($FiscalYear - 2031) / 3
    } else {
        $left = 2; [decimal]$fraction = 1
        if ($FiscalYear -eq 2035) { $fraction = 0.64 }
    }
    [decimal]$Series[$left] * (1 - $fraction) + [decimal]$Series[$left + 1] * $fraction
}

function Build-CalendarOperating($Assumptions, [int]$FiscalYear) {
    $d = @{}
    foreach ($key in $Assumptions.Keys) {
        if ($Assumptions[$key] -is [array]) { $d[$key] = Interpolate-Calendar $Assumptions[$key] $FiscalYear }
    }
    [decimal]$price = $d.Standard + ($d.Premium - $d.Standard) * $d.PremiumMix + ($d.Light - $d.Standard) * $d.LightMix
    [decimal]$music = $price * 12 * $d.Payers
    [decimal]$yieldFactor = 1 - (1 - $AdYieldMultiplier) * [decimal]($FiscalYear - 2026) / 10
    [decimal]$ad = $yieldFactor * $d.ECPM * $d.Fill * $d.Impressions / 1000 * $d.FreeMusic
    [decimal]$show = $d.Ticket * $d.Seats / 1000 * $d.Shows
    [decimal]$merch = $d.MerchPrice * $d.MerchOrders
    [decimal]$license = $d.LicenseYield * $d.LicenseTransactions
    [decimal]$audioSubscription = $d.AudioActive * $d.AudioConversion * $d.AudioPrice * 12
    [decimal]$audioAdvertising = $d.AudioActive * $d.AudioAdImpressions * $d.AudioAdFill * $d.AudioAdYield / 1000
    [decimal]$audio = $audioSubscription + $audioAdvertising + $d.AudioLicense
    [decimal]$gift = $d.SocialConversion * $d.SocialUsers * $d.GiftYield * 12
    [decimal]$social = $gift + $d.SocialOther
    [decimal]$sales = Sum-Decimal @($music,$ad,$show,$merch,$license,$audio,$social)
    [decimal]$floor = 377 + [decimal]0.015 * 377 * ($FiscalYear - 2027)
    [decimal]$royalty = [math]::Max($floor,($music * $d.MusicRoyalty))
    [decimal]$musicVariable = $royalty + [decimal]0.037 * $music + [decimal]0.36 * ($d.Payers + $d.FreeMusic)
    [decimal]$commercialVariable = [decimal]0.34 * $ad + [decimal]0.815 * $show + [decimal]0.735 * $merch + [decimal]0.445 * $license
    [decimal]$otherVariable = $audio * ($d.AudioRights + [decimal]0.111) + $gift * $d.SocialPayout + $social * [decimal]0.095 + $d.SocialOther * [decimal]0.29
    [decimal]$direct = $musicVariable + $commercialVariable + $otherVariable
    [decimal]$sbc = $sales * $d.Sbc
    [decimal]$cashOverhead = $sales * $d.Marketing + $d.Research + $d.Admin
    [decimal]$da = $sales * $d.Da
    @{
        Revenue=$sales; Music=$music; Ad=$ad; Events=$show; Merchandise=$merch; Licensing=$license; Audio=$audio; Social=$social
        Royalties=$royalty; Direct=$direct; Overhead=$cashOverhead; SBC=$sbc; Da=$da; EBIT=$sales - $direct - $cashOverhead - $sbc - $da
        Capex=$sales * $d.Capex; Other=$sales * $d.Other; Tax=$d.Tax; Local=$d.LocalRate
        WorkAssets=$MinimumCash * $sales / $fy26Sales + $sales * ($d.Ar + $d.Prepay + $d.Inventory)
        WorkLiab=$sales * ($d.Payable + $d.Deferred + $d.Accrual)
    }
}

function Loan-Cost([decimal]$Principal, [decimal]$LocalRate, [decimal]$Spread, [datetime]$From, [datetime]$To, [bool]$Prorate) {
    [decimal]$faceAllocated = [math]::Min($faceTotal,$Principal)
    [decimal]$noteScale = $faceAllocated / $faceTotal
    [decimal]$localCost = ($Principal - $faceAllocated) * $LocalRate
    [decimal]$replacement = $RiskFree + $Spread
    [decimal]$daysInPeriod = ($To - $From).Days
    [decimal]$usdCost = 0
    foreach ($bond in $Contracts) {
        [decimal]$newFraction = 0
        if ($From -ge $bond.Due) { $newFraction = 1 }
        elseif ($Prorate -and $To -gt $bond.Due) { $newFraction = [decimal]($To - $bond.Due).Days / $daysInPeriod }
        $usdCost += $noteScale * $bond.Face * ($bond.Existing + $newFraction * ($replacement - $bond.Existing))
    }
    $usdCost + $localCost
}

function Run-Operating($Case, [string]$ID, [decimal]$Discount, [bool]$ZeroBorrow, [bool]$Freeze, [bool]$Prorate, [bool]$UseStubMinority) {
    $calendar = @{}
    foreach ($year in 2027..2036) { $calendar[$year] = Build-CalendarOperating $Case $year }
    $initial = @{
        Revenue=$q4Sales; EBIT=$q4Core; Da=$FourthQuarter26.Da; Capex=$FourthQuarter26.Capex; Other=$FourthQuarter26.Other
    }
    foreach ($segment in $revenueLines) { $initial[$segment] = $FourthQuarter26[$segment] }
    $calendar[2026] = $initial
    [decimal]$debt = $debtAtValuation
    [decimal]$fixed = $openingFixed
    [decimal]$working = $openingWorkingAssets - $openingWorkingLiab
    [decimal]$bookCommon = $working + $fixed + $legacyOpAssets - $legacyOpLiab - $debt - $bookNci
    [decimal]$pvSum = 0
    $periods = New-Object 'System.Collections.Generic.List[object]'
    foreach ($index in 1..10) {
        $end = $ValuationDate.AddYears($index)
        $start = $end.AddYears(-1)
        $yf = $end.Year
        $priorDec = [datetime]::new($yf - 1,12,31)
        $currentDec = [datetime]::new($yf,12,31)
        $previousOpeningDec = [datetime]::new($yf - 2,12,31)
        [decimal]$f0 = [decimal]($priorDec - $start).Days / ($priorDec - $previousOpeningDec).Days
        if ($index -eq 1) { $f0 = $q4Stub }
        [decimal]$f1 = [decimal]($end - $priorDec).Days / ($currentDec - $priorDec).Days
        $old = $calendar[($yf - 1)]
        $next = $calendar[$yf]
        $flow = @{}
        foreach ($key in ($revenueLines + @('Revenue','EBIT','Da','Capex','Other'))) { $flow[$key] = $f0 * $old[$key] + $f1 * $next[$key] }
        Assert-Near (Sum-Decimal ($revenueLines | ForEach-Object { $flow[$_] })) $flow.Revenue "$ID P$index segment revenue"
        [decimal]$wa = $next.WorkAssets
        [decimal]$wl = $next.WorkLiab
        if ($Freeze -and $index -gt $Case.PreFade) {
            $held = $periods[$Case.PreFade - 1]
            [decimal]$scale = $flow.Revenue / $held.Revenue
            $flow.EBIT = $held.EBIT * $scale
            $flow.Da = $held.DA * $scale
            $flow.Capex = $held.Capex * $scale
            $wa = $held.WorkAssets * $scale
            $wl = $held.WorkLiab * $scale
        }
        [decimal]$newWorking = $wa - $wl
        [decimal]$wci = $newWorking - $working
        [decimal]$bankRate = $next.Local
        if ($index -eq 1) { $bankRate = $MaturityShare }
        [decimal]$interest = Loan-Cost $debt $bankRate $Case.RefiSpread $start $end $Prorate
        [decimal]$taxable = $flow.EBIT - $interest
        [decimal]$tax = [math]::Max([decimal]0,$taxable * $next.Tax)
        [decimal]$minority = $flow.Revenue * $MinoritySalesShare
        if ($UseStubMinority -and $index -eq 1) {
            $minority = $FourthQuarter26.Minority * $q4Stub + $next.Revenue * $f1 * $MinoritySalesShare
        }
        [decimal]$income = $taxable - $tax - $minority
        [decimal]$reinvestment = $flow.Capex - $flow.Da + $wci + $flow.Other
        [decimal]$loan = 0
        if (-not $ZeroBorrow) { $loan = $reinvestment * $leverage }
        [decimal]$equityCF = $income + $flow.Da - $flow.Capex - $wci - $flow.Other + $loan
        [decimal]$pv = PV-Amount $equityCF $Discount $index
        $pvSum += $pv
        $debt += $loan
        $fixed += $flow.Capex + $flow.Other - $flow.Da
        $bookCommon += $income - $equityCF
        $working = $newWorking
        [decimal]$assets = $wa + $fixed + $legacyOpAssets
        [decimal]$funding = $wl + $legacyOpLiab + $debt + $bookNci + $bookCommon
        Assert-Near $assets $funding "$ID P$index balance sheet"
        $periods.Add([pscustomobject]@{
            ID=$ID; P=$index; End=$end.ToString('yyyy-MM-dd'); Revenue=$flow.Revenue; EBIT=$flow.EBIT; Margin=$flow.EBIT / $flow.Revenue
            Interest=$interest; Tax=$tax; Minority=$minority; CommonNI=$income; DA=$flow.Da; Capex=$flow.Capex
            WCI=$wci; Other=$flow.Other; NetInvestment=$reinvestment; NetBorrowing=$loan; OwnerCash=$equityCF; PV=$pv
            WorkAssets=$wa; WorkLiab=$wl; Fixed=$fixed; Debt=$debt; CommonBook=$bookCommon; Assets=$assets; Funding=$funding
        })
    }
    $last = $periods[9]
    $target = $calendar[2036]
    [decimal]$terminalSales = $last.Revenue * (1 + $StableGrowth)
    [decimal]$terminalEbit = $terminalSales * $last.Margin
    [decimal]$terminalInterest = Loan-Cost $debt $target.Local $Case.RefiSpread ($ValuationDate.AddYears(10)) ($ValuationDate.AddYears(11)) $Prorate
    [decimal]$terminalNopat = $terminalEbit * (1 - $target.Tax)
    [decimal]$terminalNI = ($terminalEbit - $terminalInterest) * (1 - $target.Tax) - $terminalSales * $MinoritySalesShare
    [decimal]$terminalInvestment = $StableGrowth * $terminalNopat / $Discount
    Assert-Near ($terminalInvestment * $Discount) ($StableGrowth * $terminalNopat) "$ID terminal marginal reinvestment"
    [decimal]$terminalDebt = 0
    if (-not $ZeroBorrow) { $terminalDebt = $terminalInvestment * $leverage }
    [decimal]$terminalCash = $terminalNI + $terminalDebt - $terminalInvestment
    [decimal]$terminalValue = $terminalCash / ($Discount - $StableGrowth)
    [decimal]$pvt = PV-Amount $terminalValue $Discount 10
    [decimal]$raw = ($pvSum + $pvt + $excess) / $Shares
    [pscustomobject]@{
        ID=$ID; Name=$Case.Name; Probability=$Case.Probability; End=$last.End; Rows=$periods
        ExplicitPV=$pvSum; TerminalSales=$terminalSales; NOPAT=$terminalNopat; TerminalIncome=$terminalNI; TerminalInvest=$terminalInvestment
        TerminalDebt=$terminalDebt; TerminalCF=$terminalCash; TV=$terminalValue; TerminalPV=$pvt
        R=$Discount; Value=[math]::Max([decimal]0,$raw); Raw=$raw
    }
}

function Run-Matrix([decimal]$Discount, [bool]$ZeroBorrow, [bool]$Freeze, [bool]$Prorate, [bool]$StubMinority) {
    foreach ($id in @('A','B','C')) { Run-Operating $Scenario[$id] $id $Discount $ZeroBorrow $Freeze $Prorate $StubMinority }
    foreach ($case in $Recoveries) {
        [decimal]$residual = (Sum-Decimal @($case.Cash,$case.Securities,$case.Other)) - (Sum-Decimal @($case.Senior,$case.OtherClaims,$case.Costs))
        [decimal]$raw = (PV-Amount $residual $Discount $case.Year) / $Shares
        [pscustomobject]@{ID=$case.Id; Name=$case.Name; Probability=$case.Probability; Value=[math]::Max([decimal]0,$raw); Raw=$raw; Residual=$residual; Year=$case.Year}
    }
}

function Get-Weight($Items, [bool]$RoundInputs) {
    [decimal]$total = 0
    foreach ($item in $Items) {
        [decimal]$v = $item.Value
        if ($RoundInputs) { $v = [decimal]::Round($v,2,[MidpointRounding]::AwayFromZero) }
        $total += $item.Probability * $v
    }
    if ($RoundInputs) { return [decimal]::Round($total,2,[MidpointRounding]::AwayFromZero) }
    $total
}

$original = @(Run-Matrix $Rate $false $false $false $false)
$afterMaturity = @(Run-Matrix $Rate $false $false $true $false)
$afterMinority = @(Run-Matrix $Rate $false $false $true $true)
[decimal]$Shares = [decimal]::Round($pointWithDilution + [decimal]$Historic.DeferredAcquisitionShares / 2000000, 6)
$final = @(Run-Matrix $Rate $false $false $true $true)
$low = @(Run-Matrix ($Rate - [decimal]0.01) $false $false $true $true)
$high = @(Run-Matrix ($Rate + [decimal]0.01) $false $false $true $true)
$noBorrow = @(Run-Matrix $Rate $true $false $true $true)
$frozen = @(Run-Matrix $Rate $false $true $true $true)

Assert-Near (Sum-Decimal ($final | ForEach-Object { $_.Probability })) 1 'Probability'
foreach ($item in $final) {
    if ($item.Probability -ge [decimal]0.10 -and $item.Probability % [decimal]0.05 -ne 0) { throw 'Large-outcome increment failed' }
    if ($item.Probability % [decimal]0.01 -ne 0) { throw 'Probability precision failed' }
}

'r={0:P2}; ADS={1:F6}m; debt={2:F4}; IC={3:F4}; L={4:P5}; excess={5:F4}; FY26 revenue={6:F4}; Q4 common NI={7:F4}; Q4 earned before date={8:F4}' -f $Rate,$Shares,$debtAtValuation,$operatingCapital,$leverage,$excess,$fy26Sales,$q4Common,$cashGenerated
[decimal]$ttmSales = [decimal]($Historic.Sales25 + $Sep.NineMonthSales - $Historic.SalesNine25) / $CnyPerUsd
[decimal]$ttmNet = [decimal]($Historic.Net25 + $Historic.NetNine26 - $Historic.NetNine25) / $CnyPerUsd
[decimal]$ttmCommon = [decimal]($Historic.Common25 + $Sep.NineMonthCommon - $Historic.CommonNine25) / $CnyPerUsd
[decimal]$ttmEBIT = [decimal]($Historic.EBIT25 + $Historic.EBITNine26 - $Historic.EBITNine25 - ($Historic.Interest25 + $Historic.InterestNine26 - $Historic.InterestNine25) - ($Historic.OtherGain25 + $Historic.OtherGainNine26 - $Historic.OtherGainNine25)) / $CnyPerUsd
'TTM sales={0:F4}; net={1:F4}; common={2:F4}; core EBIT={3:F4}; Q3 core margin={4:P3}' -f $ttmSales,$ttmNet,$ttmCommon,$ttmEBIT,([decimal]($Historic.QuarterlyEbit-$Historic.InterestQ3-$Historic.OtherGainQ3)/$Sep.QuarterSales)

for ($i = 0; $i -lt $final.Count; $i++) {
    $item = $final[$i]
    '{0} original={1:F8}; after F1={2:F8}; after F2={9:F8}; final={3:F8}; unfloored={4:F8}; low r={5:F5}; high r={6:F5}; no borrow={7:F5}; frozen={8:F5}' -f $item.ID,$original[$i].Value,$afterMaturity[$i].Value,$item.Value,$item.Raw,$low[$i].Value,$high[$i].Value,$noBorrow[$i].Value,$frozen[$i].Value,$afterMinority[$i].Value
    if ($item.Rows) {
        $run = $item.Rows
        $target = $IndustrySizes[$item.ID]
        '  P1 rev={0:F3} NI={1:F3}; P2 rev={2:F3} NI={3:F3}; P5 rev={4:F3} delta={5:P2}; P10 rev={6:F3} delta={7:P2}; margin={8:P3}, growth={9:P3}, pvCF={10:F4}; NOPAT={11:F4}; NInv={12:F4}; TV={13:F4}; pvTV={14:F4}; incremental EBIT P1-P10/revenue={15:P2}' -f $run[0].Revenue,$run[0].CommonNI,$run[1].Revenue,$run[1].CommonNI,$run[4].Revenue,($run[4].Revenue/$target[0]-1),$run[9].Revenue,($run[9].Revenue/$target[1]-1),$run[9].Margin,($run[9].Revenue/$run[8].Revenue-1),$item.ExplicitPV,$item.NOPAT,$item.TerminalInvest,$item.TV,$item.TerminalPV,(($run[9].EBIT-$run[0].EBIT)/($run[9].Revenue-$run[0].Revenue))
        foreach ($row in $run | Where-Object { $_.P -in 1,4,5,10 }) {
            $prev = $original[$i].Rows[$row.P-1]
            '  P{0} interest {1:F3} -> {2:F3}; tax {3:F3}; NCI {4:F3} -> {5:F3}; NI {6:F3}; CF {7:F3}; PV {8:F3}; common book {9:F3}' -f $row.P,$prev.Interest,$row.Interest,$row.Tax,$prev.Minority,$row.Minority,$row.CommonNI,$row.OwnerCash,$row.PV,$row.CommonBook
        }
    }
}
'Weighted exact original={0:F8}; after F1={1:F8}; after F2={6:F8}; final={2:F8}; from printed values {3:F2} -> {4:F2} -> {7:F2} -> {5:F2}' -f (Get-Weight $original $false),(Get-Weight $afterMaturity $false),(Get-Weight $final $false),(Get-Weight $original $true),(Get-Weight $afterMaturity $true),(Get-Weight $final $true),(Get-Weight $afterMinority $false),(Get-Weight $afterMinority $true)
if ($Save) {
    $final | Where-Object { $_.Rows } | ForEach-Object { $_.Rows } | Export-Csv (Join-Path $PSScriptRoot '03-refute-schedules.csv') -NoTypeInformation
    $final | Select-Object ID,Name,Probability,Value,Raw | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
}
