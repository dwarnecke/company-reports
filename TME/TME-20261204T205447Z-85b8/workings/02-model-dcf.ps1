[CmdletBinding()]
param([switch]$SaveSchedules)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot '02-model-inputs.ps1')

function Get-Factor([decimal]$Rate, [int]$Year) {
    [decimal]$factor = 1
    for ($step = 0; $step -lt $Year; $step++) { $factor *= 1 + $Rate }
    $factor
}
if (([decimal]121 / (Get-Factor ([decimal]0.10) 2)) -ne 100) { throw 'Decimal discount check failed.' }

function Get-Knots($Case, [int]$Year) {
    $row = @{}
    foreach ($key in $Case.Keys) {
        $series = $Case[$key]
        if ($series -isnot [array]) { continue }
        if ($series.Count -eq 10) {
            $row[$key] = [decimal]$series[$Year - 2027]
            continue
        }
        $right = 1
        while ($Year -gt $KnotYears[$right]) { $right++ }
        $left = $right - 1
        [decimal]$position = [decimal]($Year - $KnotYears[$left]) / ($KnotYears[$right] - $KnotYears[$left])
        if ($Year -eq 2035) { $position = [decimal]0.64 }
        $row[$key] = [decimal]$series[$left] + $position * ([decimal]$series[$right] - [decimal]$series[$left])
    }
    $row
}

function Get-FiscalYear($Case, [int]$Year, $Tweaks) {
    $x = Get-Knots $Case $Year
    [decimal]$ramp = [decimal]($Year - 2026) / 10
    [decimal]$payers = $x.Payers * (1 + ($Tweaks.Payer - 1) * $ramp)
    [decimal]$price = $x.Standard * (1 - $x.LightMix - $x.PremiumMix) + $x.LightMix * $x.Light + $x.PremiumMix * $x.Premium
    $price *= 1 + ($Tweaks.Price - 1) * $ramp
    [decimal]$music = $payers * $price * 12
    [decimal]$ad = $x.FreeMusic * $x.Impressions * $x.Fill * $x.ECPM / 1000 * (1 + ($Tweaks.Ad - 1) * $ramp)
    [decimal]$events = $x.Shows * $x.Seats * $x.Ticket / 1000 * (1 + ($Tweaks.Fan - 1) * $ramp)
    [decimal]$merchandise = $x.MerchOrders * $x.MerchPrice * (1 + ($Tweaks.Fan - 1) * $ramp)
    [decimal]$licensing = $x.LicenseTransactions * $x.LicenseYield
    [decimal]$audio = ($x.AudioActive * ($x.AudioConversion * $x.AudioPrice * 12 + $x.AudioAdImpressions * $x.AudioAdFill * $x.AudioAdYield / 1000) + $x.AudioLicense) * (1 + ($Tweaks.Audio - 1) * $ramp)
    [decimal]$gifts = $x.SocialUsers * $x.SocialConversion * $x.GiftYield * 12
    [decimal]$social = $gifts + $x.SocialOther
    [decimal]$sales = $music + $ad + $events + $merchandise + $licensing + $audio + $social
    [decimal]$minimumRoyalties = 377 * (1 + [decimal]0.015 * ($Year - 2027))
    [decimal]$musicRoyalties = $music * ($x.MusicRoyalty + $Tweaks.Royalty * $ramp)
    if ($musicRoyalties -lt $minimumRoyalties) { $musicRoyalties = $minimumRoyalties }
    [decimal]$musicDelivery = $music * [decimal]0.037 + ($payers + $x.FreeMusic) * [decimal]0.36
    [decimal]$adCost = $ad * [decimal]0.34
    [decimal]$eventCost = $events * [decimal]0.815
    [decimal]$merchCost = $merchandise * [decimal]0.735
    [decimal]$licenseCost = $licensing * [decimal]0.445
    [decimal]$audioCost = $audio * ($x.AudioRights + [decimal]0.111)
    [decimal]$socialCost = $gifts * $x.SocialPayout + $social * [decimal]0.095 + $x.SocialOther * [decimal]0.29
    [decimal]$marketing = $sales * $x.Marketing
    [decimal]$research = $x.Research * (1 + ($Tweaks.Overhead - 1) * $ramp)
    [decimal]$admin = $x.Admin * (1 + ($Tweaks.Overhead - 1) * $ramp)
    [decimal]$sbc = $sales * ($x.Sbc + $Tweaks.Sbc * $ramp)
    [decimal]$da = $sales * $x.Da * (1 + ($Tweaks.DA - 1) * $ramp)
    [decimal]$ebit = $sales - $musicRoyalties - $musicDelivery - $adCost - $eventCost - $merchCost - $licenseCost - $audioCost - $socialCost - $marketing - $research - $admin - $sbc - $da
    @{
        Revenue=$sales; Music=$music; Ad=$ad; Events=$events; Merchandise=$merchandise; Licensing=$licensing; Audio=$audio; Social=$social
        Royalties=$musicRoyalties; Delivery=$musicDelivery; AdCost=$adCost; EventCost=$eventCost; MerchCost=$merchCost; LicenseCost=$licenseCost
        AudioCost=$audioCost; SocialCost=$socialCost; Marketing=$marketing; Research=$research; Admin=$admin; Sbc=$sbc; Da=$da; EBIT=$ebit
        Capex=$sales * $x.Capex * (1 + ($Tweaks.Capital - 1) * $ramp); Other=$sales * $x.Other * (1 + ($Tweaks.Capital - 1) * $ramp)
        Ar=$x.Ar; Prepay=$x.Prepay + $Tweaks.Working * $ramp; Inventory=$x.Inventory; Payable=$x.Payable; Deferred=$x.Deferred; Accrual=$x.Accrual
        Tax=$x.Tax + $Tweaks.Tax * $ramp; LocalRate=$x.LocalRate + $Tweaks.Refi * $ramp
        Payers=$payers; Price=$price; FreeMusic=$x.FreeMusic; PremiumMix=$x.PremiumMix
    }
}

[decimal]$r = $TreasuryYield + $EquityRiskPremium
[decimal]$filedDebt = [decimal]$Filed.Debt / $CnyPerUsd
[decimal]$filedCash = [decimal]$Filed.Cash / $CnyPerUsd
[decimal]$filedListed = [decimal]$Filed.Listed / $CnyPerUsd
[decimal]$filedOther = [decimal]($Filed.EquityMethod + $Filed.OtherInvestments) / $CnyPerUsd
[decimal]$startOperatingCurrent = [decimal]($Filed.TradeReceivable + $Filed.Inventory + $Filed.CurrentPrepaid) / $CnyPerUsd
[decimal]$startOperatingLiabilities = [decimal]($Filed.TradePayable + $Filed.DeferredRevenue + $Filed.CurrentOtherPayable - $Filed.CurrentPut) / $CnyPerUsd
[decimal]$startFixed = [decimal]($Filed.Ppe + $Filed.Land + $Filed.Intangibles + $Filed.Goodwill) / $CnyPerUsd
[decimal]$otherOperatingAssets = [decimal]($Filed.Assets - $Filed.Cash - $Filed.Listed - $Filed.EquityMethod - $Filed.OtherInvestments) / $CnyPerUsd - $startOperatingCurrent - $startFixed
[decimal]$otherOperatingLiabilities = [decimal]($Filed.Assets - $Filed.Equity - $Filed.Debt) / $CnyPerUsd - $OtherClaims - $startOperatingLiabilities
[decimal]$investedCapital = $MinimumCash + $startOperatingCurrent + $startFixed + $otherOperatingAssets - $startOperatingLiabilities - $otherOperatingLiabilities
[decimal]$debtShare = $filedDebt / $investedCapital
[decimal]$q4Revenue = 0
foreach ($key in @('Music','Ad','Events','Merchandise','Licensing','Audio','Social')) { $q4Revenue += $FourthQuarter26[$key] }
[decimal]$q4Ebit = $q4Revenue * $FourthQuarter26.CoreMargin
[decimal]$q4Interest = ([decimal]63.5 + ($filedDebt - 1500) * [decimal]0.025) / 4
[decimal]$q4Common = ($q4Ebit - $q4Interest) * (1 - $FourthQuarter26.Tax) - $FourthQuarter26.Minority
[decimal]$q4NetInvestment = $FourthQuarter26.Capex - $FourthQuarter26.Da + $FourthQuarter26.Working + $FourthQuarter26.Other
[decimal]$fiscal26Estimate = $PriorNineMonthRevenue + $q4Revenue
[decimal]$q4Days = ([datetime]'2026-12-31' - [datetime]'2026-09-30').Days
[decimal]$elapsedQ4 = ($ValuationDate - [datetime]'2026-09-30').Days / $q4Days
[decimal]$futureQ4 = 1 - $elapsedQ4
[decimal]$preDateCashGeneration = ($q4Common - $q4NetInvestment) * $elapsedQ4
[decimal]$openingOperatingFixed = $startFixed + $q4NetInvestment * $elapsedQ4

function Get-Interest([decimal]$Debt, [decimal]$LocalRate, [decimal]$RefiSpread, [int]$OpeningYear) {
    [decimal]$interest = 0
    [decimal]$noteShare = 1
    if ($Debt -lt 1500) { $noteShare = $Debt / 1500 }
    foreach ($note in $Notes) {
        [decimal]$coupon = $note.Coupon
        if ($OpeningYear -ge $note.Maturity) { $coupon = $TreasuryYield + $RefiSpread }
        $interest += $note.Face * $noteShare * $coupon
    }
    $interest + ($Debt - 1500 * $noteShare) * $LocalRate
}

function Get-GoingConcern($Case, [string]$Id, [decimal]$Rate, [bool]$WithoutBorrowing, [bool]$Freeze, $Tweaks) {
    [decimal]$g = $Tweaks.G
    [decimal]$returnOnNewCapital = $Rate
    [decimal]$excess = ($filedCash + $preDateCashGeneration - $Tweaks.Buybacks - $MinimumCash - $Tweaks.Access) * (1 - $CashWithholding) + $filedListed * $Tweaks.Listed + $filedOther * $Tweaks.OtherAssets - $OtherClaims
    [decimal]$debt = $filedDebt
    [decimal]$nonCashCapital = $openingOperatingFixed
    [decimal]$prevWorking = $MinimumCash + $startOperatingCurrent - $startOperatingLiabilities
    [decimal]$commonEquity = $openingOperatingFixed + $prevWorking + $otherOperatingAssets - $otherOperatingLiabilities - $debt - $MinorityBook
    [decimal]$prevRevenue = $fiscal26Estimate
    [decimal]$pv = 0
    $rows = [System.Collections.Generic.List[object]]::new()
    $costLines = @('Royalties','Delivery','AdCost','EventCost','MerchCost','LicenseCost','AudioCost','SocialCost','Marketing','Research','Admin','Sbc')
    $lines = @('Revenue','Music','Ad','Events','Merchandise','Licensing','Audio','Social','EBIT','Da','Capex','Other') + $costLines
    $priorFiscal = @{
        Revenue=$q4Revenue; Music=$FourthQuarter26.Music; Ad=$FourthQuarter26.Ad; Events=$FourthQuarter26.Events
        Merchandise=$FourthQuarter26.Merchandise; Licensing=$FourthQuarter26.Licensing; Audio=$FourthQuarter26.Audio
        Social=$FourthQuarter26.Social; EBIT=$q4Ebit; Da=$FourthQuarter26.Da; Capex=$FourthQuarter26.Capex; Other=$FourthQuarter26.Other
    }
    [decimal]$quarterAdmin = $q4Revenue - $q4Ebit - $FourthQuarter26.Da
    foreach ($cost in $costLines) {
        if ($cost -eq 'Admin') { continue }
        $priorFiscal[$cost] = $FourthQuarter26[$cost]
        $quarterAdmin -= $FourthQuarter26[$cost]
    }
    $priorFiscal.Admin = $quarterAdmin
    for ($year = 1; $year -le 10; $year++) {
        $date = $ValuationDate.AddYears($year)
        $fiscal = Get-FiscalYear $Case $date.Year $Tweaks
        $lastDec = [datetime]::new($date.Year - 1,12,31)
        $thisDec = [datetime]::new($date.Year,12,31)
        [decimal]$currentWeight = [decimal]($date - $lastDec).Days / ($thisDec - $lastDec).Days
        $priorYearStart = [datetime]::new($date.Year - 2,12,31)
        $priorCutoff = $date.AddYears(-1)
        [decimal]$priorWeight = [decimal]($lastDec - $priorCutoff).Days / ($lastDec - $priorYearStart).Days
        if ($year -eq 1) { $priorWeight = $futureQ4 }
        $flow = @{}
        foreach ($line in $lines) { $flow[$line] = $priorFiscal[$line] * $priorWeight + $fiscal[$line] * $currentWeight }
        [decimal]$revenue = $flow.Revenue
        [decimal]$runRate = $fiscal.Revenue
        [decimal]$opCash = $MinimumCash * $runRate / $fiscal26Estimate
        [decimal]$currentAssets = $opCash + $runRate * ($fiscal.Ar + $fiscal.Prepay + $fiscal.Inventory)
        [decimal]$currentLiabilities = $runRate * ($fiscal.Payable + $fiscal.Deferred + $fiscal.Accrual)
        if ($Freeze -and $year -gt $Case.PreFade) {
            $preFade = $rows[$Case.PreFade - 1]
            $flow.EBIT = $revenue * $preFade.EBIT / $preFade.Revenue
            $flow.Da = $revenue * $preFade.DA / $preFade.Revenue
            $flow.Capex = $revenue * $preFade.Capex / $preFade.Revenue
            $currentAssets = $revenue * $preFade.WorkAssets / $preFade.Revenue
            $currentLiabilities = $revenue * $preFade.WorkLiabs / $preFade.Revenue
        }
        [decimal]$working = $currentAssets - $currentLiabilities
        [decimal]$workingInvestment = $working - $prevWorking
        [decimal]$openingLocal = $fiscal.LocalRate
        if ($year -eq 1) { $openingLocal = [decimal]0.025 }
        [decimal]$interest = Get-Interest $debt $openingLocal ($Case.RefiSpread + $Tweaks.Refi) ($date.Year - 1)
        [decimal]$pretax = $flow.EBIT - $interest
        [decimal]$tax = $pretax * $fiscal.Tax
        if ($tax -lt 0) { $tax = 0 }
        [decimal]$minority = $revenue * $Tweaks.Minority
        [decimal]$netIncome = $pretax - $tax - $minority
        [decimal]$netInvestment = $flow.Capex - $flow.Da + $workingInvestment + $flow.Other
        [decimal]$borrowing = $Tweaks.DebtShare * $netInvestment
        if ($WithoutBorrowing) { $borrowing = 0 }
        [decimal]$ownerCash = $netIncome - $netInvestment + $borrowing
        [decimal]$pvCash = $ownerCash / (Get-Factor $Rate $year)
        $pv += $pvCash
        $debt += $borrowing
        $nonCashCapital += $flow.Capex + $flow.Other - $flow.Da
        $commonEquity += $netIncome - $ownerCash
        [decimal]$assetTotal = $currentAssets + $nonCashCapital + $otherOperatingAssets
        [decimal]$fundingTotal = $currentLiabilities + $otherOperatingLiabilities + $debt + $commonEquity + $MinorityBook
        if ([math]::Abs($assetTotal - $fundingTotal) -gt [decimal]0.0000001) { throw "Balance sheet failed for $Id P$year." }
        $rows.Add([pscustomobject][ordered]@{
            ID=$Id; Period=$year; End=$date.ToString('yyyy-MM-dd'); Revenue=$revenue; Growth=$revenue / $prevRevenue - 1
            Music=$flow.Music; Ad=$flow.Ad; Events=$flow.Events; Merch=$flow.Merchandise; Licensing=$flow.Licensing; Audio=$flow.Audio; Social=$flow.Social
            MusicPayers=$fiscal.Payers; MusicARPPU=$fiscal.Price; PremiumMix=$fiscal.PremiumMix; FreeMusic=$fiscal.FreeMusic
            Royalties=$flow.Royalties; Delivery=$flow.Delivery; AdsCost=$flow.AdCost; EventCost=$flow.EventCost; MerchCost=$flow.MerchCost
            LicensingCost=$flow.LicenseCost; AudioCost=$flow.AudioCost; SocialCost=$flow.SocialCost
            Marketing=$flow.Marketing; Research=$flow.Research; Admin=$flow.Admin; SBC=$flow.Sbc
            EBIT=$flow.EBIT; EBITMargin=$flow.EBIT / $revenue; Interest=$interest; TaxRate=$fiscal.Tax; Tax=$tax; Minority=$minority; CommonNI=$netIncome
            DA=$flow.Da; Capex=$flow.Capex; WorkingInvestment=$workingInvestment; OtherInvestment=$flow.Other
            NetInvestment=$netInvestment; Borrowing=$borrowing; OwnerCash=$ownerCash; PV=$pvCash
            WorkAssets=$currentAssets; WorkLiabs=$currentLiabilities; Working=$working; OpCash=$opCash
            ProductiveAssets=$nonCashCapital; OtherOpAssets=$otherOperatingAssets; OtherOpLiabs=$otherOperatingLiabilities
            Assets=$assetTotal; Debt=$debt; CommonEquity=$commonEquity; BookMinority=$MinorityBook; TotalFunding=$fundingTotal
        })
        $prevRevenue = $revenue
        $prevWorking = $working
        $priorFiscal = $fiscal
    }
    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * (1 + $g)
    [decimal]$terminalEbit = $last.EBIT * (1 + $g)
    [decimal]$terminalNopat = $terminalEbit * (1 - $last.TaxRate)
    [decimal]$terminalInterest = Get-Interest $debt $fiscal.LocalRate ($Case.RefiSpread + $Tweaks.Refi) 2036
    [decimal]$terminalIncome = ($terminalEbit - $terminalInterest) * (1 - $last.TaxRate) - $terminalRevenue * $Tweaks.Minority
    [decimal]$terminalNetInvestment = $g / $returnOnNewCapital * $terminalNopat
    [decimal]$terminalBorrowing = $Tweaks.DebtShare * $terminalNetInvestment
    if ($WithoutBorrowing) { $terminalBorrowing = 0 }
    [decimal]$terminalCash = $terminalIncome - $terminalNetInvestment + $terminalBorrowing
    [decimal]$terminal = $terminalCash / ($Rate - $g)
    [decimal]$terminalPv = $terminal / (Get-Factor $Rate 10)
    [decimal]$unfloored = ($pv + $terminalPv + $excess) / $Tweaks.Shares
    [pscustomobject]@{
        ID=$Id; Name=$Case.Name; Probability=$Case.Probability; Rows=$rows; R=$returnOnNewCapital; G=$g; ReinvestmentRate=$g / $returnOnNewCapital
        Excess=$excess; PV=$pv; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit; TerminalNOPAT=$terminalNopat
        TerminalInterest=$terminalInterest; TerminalNI=$terminalIncome; TerminalNetInvestment=$terminalNetInvestment
        TerminalBorrowing=$terminalBorrowing; TerminalCash=$terminalCash; TerminalValue=$terminal; TerminalPV=$terminalPv
        Unfloored=$unfloored; Value=[math]::Max([decimal]0,$unfloored)
    }
}

function Get-Value([decimal]$Rate, [bool]$WithoutBorrowing, [bool]$Freeze, $Tweaks) {
    $cases = foreach ($id in @('A','B','C')) {
        Get-GoingConcern $Scenario[$id] $id $Rate $WithoutBorrowing $Freeze $Tweaks
    }
    foreach ($recovery in $Recoveries) {
        [decimal]$residual = [decimal]$recovery.Cash + [decimal]$recovery.Securities + [decimal]$recovery.Other - [decimal]$recovery.Senior - [decimal]$recovery.OtherClaims - [decimal]$recovery.Costs
        if ($recovery.Id -eq 'D' -and $null -ne $Tweaks.RecoveryD) { $residual = $Tweaks.RecoveryD }
        $raw = $residual / (Get-Factor $Rate $recovery.Year) / $Tweaks.Shares
        $cases += [pscustomobject]@{ ID=$recovery.Id; Name=$recovery.Name; Probability=$recovery.Probability; Year=$recovery.Year; Residual=$residual; Unfloored=$raw; Value=[math]::Max([decimal]0,$raw) }
    }
    [decimal]$total = 0
    [decimal]$weight = 0
    foreach ($case in $cases) {
        $total += $case.Probability * $case.Value
        $weight += $case.Probability
    }
    if ($weight -ne 1) { throw 'Scenario probability check failed.' }
    [pscustomobject]@{ Cases=$cases; Weighted=$total }
}

$baseTweaks = @{
    Payer=[decimal]1; Price=[decimal]1; Royalty=[decimal]0; Access=$UnavailableCash; Fan=[decimal]1; G=$StableGrowth; Listed=$ListedAvailability
    Tax=[decimal]0; Capital=[decimal]1; Ad=$AdYieldMultiplier; Audio=[decimal]1; Overhead=[decimal]1; Working=[decimal]0; Refi=[decimal]0
    Sbc=[decimal]0; DA=[decimal]1; DebtShare=$debtShare; Shares=$Shares; Buybacks=$HistoricalPayoutPreDate
    OtherAssets=$OtherInvestmentAvailability; Minority=[decimal]0.0075
}
$base = Get-Value $r $false $false $baseTweaks
$lowerRate = Get-Value ($r - [decimal]0.01) $false $false $baseTweaks
$higherRate = Get-Value ($r + [decimal]0.01) $false $false $baseTweaks
$unleveredIncrement = Get-Value $r $true $false $baseTweaks
$frozen = Get-Value $r $false $true $baseTweaks
$rangeResults = foreach ($range in $Ranges) {
    $low = $baseTweaks.Clone()
    $high = $baseTweaks.Clone()
    $low[$range.Key] = $range.Low
    $high[$range.Key] = $range.High
    $lowValue = (Get-Value $r $false $false $low).Weighted
    $highValue = (Get-Value $r $false $false $high).Weighted
    [pscustomobject]@{ Key=$range.Key; Low=$range.Low; High=$range.High; AtLow=$lowValue; AtHigh=$highValue; Spread=[math]::Abs($lowValue - $highValue) }
}

'r={0:P2} g={1:P2} diluted ADS millions={2:F6} filed IC={3:F3} L={4:P5} Q4 revenue={5:F2} FY26 estimate={6:F2} pre-date generation={7:F2} pre-date buybacks={8:F2}' -f $r,$StableGrowth,$Shares,$investedCapital,$debtShare,$q4Revenue,$fiscal26Estimate,$preDateCashGeneration,$HistoricalPayoutPreDate
'ID | Base | Unfloored | r-100 bps | r+100 bps | No borrowing | Ratios frozen'
for ($index = 0; $index -lt $base.Cases.Count; $index++) {
    $case = $base.Cases[$index]
    '{0} | {1:F4} | {2:F4} | {3:F4} | {4:F4} | {5:F4} | {6:F4}' -f $case.ID,$case.Value,$case.Unfloored,$lowerRate.Cases[$index].Value,$higherRate.Cases[$index].Value,$unleveredIncrement.Cases[$index].Value,$frozen.Cases[$index].Value
    if ($case.Rows) {
        '  P5 {0:F2} P10 {1:F2}, P10 growth {2:P2}, P10 EBIT {3:P2}, explicit PV {4:F2}, TV PV {5:F2}, excess {6:F2}, P11 sales {7:F2}, EBIT {8:F2}, NOPAT {9:F2}, interest {10:F2}, NI {11:F2}, NInv {12:F2}, borrow {13:F2}, OFCF {14:F2}, TV {15:F2}, P10 NInv {16:F2}' -f $case.Rows[4].Revenue,$case.Rows[9].Revenue,$case.Rows[9].Growth,$case.Rows[9].EBITMargin,$case.PV,$case.TerminalPV,$case.Excess,$case.TerminalRevenue,$case.TerminalEBIT,$case.TerminalNOPAT,$case.TerminalInterest,$case.TerminalNI,$case.TerminalNetInvestment,$case.TerminalBorrowing,$case.TerminalCash,$case.TerminalValue,$case.Rows[9].NetInvestment
    }
}
'Weighted {0:F5}; rate down {1:F5}; rate up {2:F5}; no borrowing {3:F5}; ratios frozen {4:F5}' -f $base.Weighted,$lowerRate.Weighted,$higherRate.Weighted,$unleveredIncrement.Weighted,$frozen.Weighted
$rangeResults | Sort-Object Spread -Descending | ForEach-Object { '{0} | {1} | {2} | {3:F4} | {4:F4} | {5:F4}' -f $_.Key,$_.Low,$_.High,$_.AtLow,$_.AtHigh,$_.Spread }
if ($SaveSchedules) {
    $base.Cases | Where-Object { $_.Rows } | ForEach-Object { $_.Rows } | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-schedules.csv') -NoTypeInformation
    $rangeResults | Sort-Object Spread -Descending | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '02-model-ranges.csv') -NoTypeInformation
}

