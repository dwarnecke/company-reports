param([switch]$Export)
$ErrorActionPreference = 'Stop'

# Amounts are USD millions. Stages 0–4 reproduce the model and add findings F1–F4.
$asOf = [datetime]::new(2026,12,16)
$treasury = [decimal]'.0484'
$premium = [decimal]'.0462'
$r = $treasury + $premium
$g = [decimal]'.025'
$shares = [decimal]'181.5'
$eur = [decimal]'1.0704'
$sepEur = [decimal]'1.1355'
$guideEur = [decimal]'1.12'
$taxRate = [decimal]'.34'
$refi = [decimal]'.053'
$opCash = [decimal]200
$agencyCash = [decimal]141
$commonLotto = [decimal]'.615'
$commonScratch = [decimal]'.64'
$currentLottoFee = [decimal]2230 * $eur
$currentScratchFee = [decimal]800 * $eur
$extensionFee = [decimal]188 * $eur
$renewalLottoFee = [decimal]2550
$newScratchEuro = [decimal]1360
$currentLottoStart = [datetime]::new(2025,12,1)
$currentScratchStart = [datetime]::new(2019,10,1)
$extensionStart = [datetime]::new(2028,10,1)
$scratchRenew = [datetime]::new(2030,1,1)
$lottoRenew = [datetime]::new(2034,12,1)
$texasEnd = [datetime]::new(2029,9,1)
$stub = 15 / [decimal]92
$calendarStub = 15 / [decimal]365
$concessionTax = [decimal]'.296'
$prob = [ordered]@{A=[decimal]'.45';B=[decimal]'.15';C=[decimal]'.20';D=[decimal]'.10';E=[decimal]'.05';F=[decimal]'.05'}
$names = @{A='Core Renewals';B='Platform Expansion';C='Scratch Displacement';D='Lotto Displacement';E='Financial Restructuring';F='Texas Sunset'}
$italyTrend = [decimal[]]@(.03,.03,.028,.03,.03,.03,.028,.027,.026,.025)
$managedTrend = [decimal[]]@(.042,.038,.035,.033,.032,.031,.029,.029,.027,.025)
$onlineTrend = [decimal[]]@(.135,.125,.110,.105,.095,.085,.072,.061,.054,.046)
$productTrend = [decimal[]]@(.050,.050,.030,.036,.038,.035,.032,.030,.028,.026)
$digitalMix = [decimal[]]@(0,0,0,.004,.008,.013,.019,.024,.027,.028)
$newFM = [decimal[]]@(0,25,75,150,225,295,350,395,430,450)
$newOnline = [decimal[]]@(0,15,55,100,145,215,285,360,430,470)
$capexPlan = [decimal[]]@(445,412,335,294,280,275,280,288,296,305)
$ordinaryDAPlan = [decimal[]]@(245,265,270,270,265,260,257,260,267,274)
$localRightsFee = [decimal[]]@(0,0,35,25,20,0,20,0,0,0)
$localRightsDA = [decimal[]]@(14,14,14,14,15,15,15,16,16,17)
$transitionOverhead = [decimal[]]@(23,19,17,14,12,8,5,4,3,2)
$lossRelief = [decimal[]]@(6,5,4,3,2,1,0,0,0,0)

function Get-ProratedFee([decimal]$price,[datetime]$termStart,[datetime]$termEnd,[datetime]$first,[datetime]$last) {
    if ($first -lt $termStart) { $first = $termStart }
    if ($last -ge $termEnd) { $last = $termEnd.AddDays(-1) }
    if ($last -lt $first) { return [decimal]0 }
    return $price * (($last - $first).Days + 1) / ($termEnd - $termStart).Days
}

function Get-Opening([int]$stage) {
    $change = $eur / $sepEur - 1
    $cash = [decimal]538 + (750 - (-1101 + 1675) - (450 - 313)) * (1 - $stub) - 42 - 15 + 366 * $change
    $sepExcess = [decimal]538 - $opCash - 34 + 53 + 12 - 10
    $excess = $cash - $opCash - 34 + 53 + 12 - 10
    if ($stage -ge 1) {
        $sepExcess -= $agencyCash
        $excess -= $agencyCash
    }
    $bankDebt = [decimal]1500 + 2921 * $eur / $sepEur
    $debt = $bankDebt + 75
    $bookDebt = [decimal](4385 + 75)
    $rights = 2298 * $commonLotto + 202 * $commonScratch + 32 * [decimal]'.80' - (1 - $stub) * (70 * $commonLotto + 25 * $commonScratch + 3 * [decimal]'.80')
    if ($stage -ge 2) {
        $rights = $commonLotto * (Get-ProratedFee $currentLottoFee $currentLottoStart $lottoRenew $asOf.AddDays(1) $lottoRenew) +
            $commonScratch * (Get-ProratedFee $currentScratchFee $currentScratchStart $extensionStart $asOf.AddDays(1) $extensionStart) +
            (32 - 3 * (1 - $stub)) * [decimal]'.80'
    }
    $wc = [decimal](468 + 124 - 661)
    $fixed = [decimal]895
    $equity = 1942 - 1133 - $sepExcess - ($bankDebt - 4421) - 36
    $otherNetAssets = $equity + $debt - ($wc + $fixed + $rights + $opCash)
    [pscustomobject]@{ Cash=$cash; Excess=$excess; L=$bookDebt / ($bookDebt + 1942 - $sepExcess);
        Debt=$debt; WC=$wc; Fixed=$fixed; Rights=$rights; Equity=$equity; OtherNetAssets=$otherNetAssets }
}

function Get-Outcome([string]$id,[int]$stage,[decimal]$discount,[string]$sensitivity='Base') {
    if ($id -eq 'E') {
        $estate = [decimal]365 / ($discount - [decimal]'.01')
        $netEstate = $estate + 180 - 4750 - 175
        $factor = [decimal]1
        for ($k=0; $k -lt 3; $k++) { $factor *= 1 + $discount }
        $raw = $netEstate / $factor / $shares
        return [pscustomobject]@{ ID=$id; Value=[Math]::Max([decimal]0,$raw); Raw=$raw; NetEstate=$netEstate; Rows=@() }
    }

    $open = Get-Opening $stage
    $debt = $open.Debt
    $wc = $open.WC
    $fixed = $open.Fixed
    $rights = $open.Rights
    $equity = $open.Equity
    $italyIndex = [decimal]1
    $managedIndex = [decimal]1
    $onlineIndex = [decimal]1
    $productIndex = [decimal]1
    $denominator = [decimal]1
    $present = [decimal]0
    $rows = [System.Collections.Generic.List[object]]::new()
    $scratchRenewalFee = [decimal]1050
    if ($stage -ge 3) { $scratchRenewalFee = $newScratchEuro * $eur }
    for ($i=0; $i -lt 10; $i++) {
        $p = $i + 1
        $end = $asOf.AddYears($p)
        $begin = $asOf.AddYears($i).AddDays(1)
        $periodDays = ($end - $begin).Days + 1
        $italyIndex *= 1 + $italyTrend[$i]
        $managedIndex *= 1 + $managedTrend[$i]
        $onlineIndex *= 1 + $onlineTrend[$i]
        $productIndex *= 1 + $productTrend[$i]
        $italyCycle = [decimal]1
        $managedCycle = [decimal]1
        $onlineCycle = [decimal]1
        switch ($p) {
            3 { $italyCycle = [decimal]'.915' / (1 + $italyTrend[$i]); $managedCycle = [decimal]'.94' / (1 + $managedTrend[$i]); $onlineCycle = [decimal]'.965' }
            4 { $italyCycle = [decimal]'.94'; $managedCycle = [decimal]'.96'; $onlineCycle = [decimal]'.986' }
            5 { $italyCycle = [decimal]'.98'; $managedCycle = [decimal]'.985' }
        }
        $lotto = 534 * $italyIndex * $italyCycle
        $scratch = 575 * $italyIndex * $italyCycle
        $italyOnline = 65 * $onlineIndex * $onlineCycle
        $managed = 1326 * $managedIndex * $managedCycle * (1 - [decimal]'.001' * $p)
        $digital = 85 * $onlineIndex * $onlineCycle * (1 + $digitalMix[$i])
        $product = 182 * $productIndex * $managedCycle
        $additionalFees = [decimal]0
        if ($id -eq 'B') {
            $additionalOnline = $newOnline[$i] * $onlineCycle
            $additionalManaged = $newFM[$i] * $managedCycle
            $managed += $additionalManaged
            $digital += [decimal]'.84' * $additionalOnline
            $italyOnline += [decimal]'.16' * $additionalOnline
            $additionalFees = $additionalOnline + $additionalManaged
        }

        $ordinaryDA = $ordinaryDAPlan[$i] + [decimal]'.075' * $additionalFees
        $capex = $capexPlan[$i] + [decimal]'.105' * $additionalFees
        $otherAmort = $localRightsDA[$i]
        $lottoAmort = [decimal]279
        $scratchAmort = [decimal]100
        $lottoPayment = [decimal]0
        $scratchPayment = [decimal]0
        $windDown = [decimal]0
        $scratchSupply = [decimal]0
        $lottoSupply = [decimal]0
        if ($p -eq 1) { $scratchPayment = $extensionFee }
        if ($p -eq 2) { $scratchAmort = 100 * (288 / [decimal]365) + $extensionFee * (77 / [decimal]457) }
        if ($p -eq 3) { $scratchAmort = $extensionFee * [decimal]'.8' }
        if ($p -ge 4) {
            if ($id -eq 'C') {
                $lostScratch = [decimal]1
                if ($stage -ge 2 -and $p -eq 4) { $lostScratch = (($end - $scratchRenew).Days + 1) / [decimal]$periodDays }
                $scratchSupply = $scratch * $lostScratch * [decimal]'.025'
                $scratch = $scratch * (1 - $lostScratch) + $scratchSupply
                $italyOnline *= 1 - [decimal]'.15' * $lostScratch
                $scratchAmort = 0
                $capex -= 39 * $lostScratch
                $ordinaryDA -= 29 * $lostScratch
                if ($p -le 5) { $windDown += (6 - $p) * 13 }
            } else {
                $scratchAmort = $scratchRenewalFee / 9
                if ($p -eq 4) { $scratchPayment = $scratchRenewalFee }
            }
            if ($p -eq 4) { $scratchAmort = $scratchAmort * (1 - $calendarStub) + $extensionFee * 15 / 457 }
        }
        if ($p -ge 8) {
            $newLottoShare = [decimal]1
            if ($p -eq 8) { $newLottoShare = 16 / [decimal]365 }
            if ($id -eq 'D') {
                $lottoSupply = $lotto * $newLottoShare * [decimal]'.03'
                $lotto = $lotto * (1 - $newLottoShare) + $lottoSupply
                $italyOnline *= 1 - [decimal]'.12' * $newLottoShare
                $lottoAmort *= 1 - $newLottoShare
                if ($p -le 9) { $windDown += 19 }
                if ($p -ge 9 -or $stage -ge 2) {
                    $capex -= 28 * $newLottoShare
                    $ordinaryDA -= 24 * $newLottoShare
                }
            } else {
                $firstLotto = [decimal]'.55'
                if ($stage -ge 4) { $firstLotto = 800 / [decimal]2230 }
                $lottoAmort = $lottoAmort * (1 - $newLottoShare) + $renewalLottoFee * $newLottoShare / 9
                if ($p -eq 8) { $lottoPayment = $renewalLottoFee * $firstLotto }
                if ($p -eq 9) { $lottoPayment = $renewalLottoFee * (1 - $firstLotto) }
            }
        }
        if ($id -eq 'F' -and $p -ge 3) {
            $lostTexas = [decimal]1
            if ($p -eq 3) { $lostTexas = (($end - $texasEnd).Days + 1) / [decimal]$periodDays }
            $managed -= 150 * (1 + [decimal]'.027' * $i) * $lostTexas
            $product -= 8 * $lostTexas
            $costTiming = [decimal]1
            if ($stage -ge 2) { $costTiming = $lostTexas }
            $capex -= 15 * $costTiming
            $ordinaryDA -= 12 * $costTiming
            if ($p -le 4) { $windDown += 12 }
        }

        if ($stage -ge 2) {
            $lottoAmort = Get-ProratedFee $currentLottoFee $currentLottoStart $lottoRenew $begin $end
            if ($id -ne 'D') { $lottoAmort += Get-ProratedFee $renewalLottoFee $lottoRenew $lottoRenew.AddYears(9) $begin $end }
            $scratchAmort = (Get-ProratedFee $currentScratchFee $currentScratchStart $extensionStart $begin $end) +
                (Get-ProratedFee $extensionFee $extensionStart $scratchRenew $begin $end)
            if ($id -ne 'C') { $scratchAmort += Get-ProratedFee $scratchRenewalFee $scratchRenew $scratchRenew.AddYears(9) $begin $end }
        }
        if ($stage -ge 4 -and $id -ne 'C') {
            # Recent Italian national award precedent, 800/2,230 prepaid by launch.
            $prepayment = 800 / [decimal]2230
            if ($p -eq 3) { $scratchPayment = $scratchRenewalFee * $prepayment }
            if ($p -eq 4) { $scratchPayment = $scratchRenewalFee * (1 - $prepayment) }
        }

        $gross = $lotto + $scratch + $italyOnline + $managed + $digital + $product
        $lottoCost = $lotto * [decimal]'.20'
        $scratchCost = $scratch * [decimal]'.285'
        if ($stage -ge 2) {
            $lottoCost += $lottoSupply * [decimal]'.52'
            $scratchCost += $scratchSupply * [decimal]'.435'
        } else {
            if ($id -eq 'D' -and $p -ge 9) { $lottoCost = $lotto * [decimal]'.72' }
            if ($id -eq 'C' -and $p -ge 4) { $scratchCost = $scratch * [decimal]'.72' }
        }
        $direct = $lottoCost + $scratchCost + $italyOnline * [decimal]'.55' +
            $managed * ([decimal]'.555' - [decimal]'.0005' * $p) + $digital * ([decimal]'.47' - [decimal]'.007' * $p) + $product * [decimal]'.79'
        $overhead = [decimal]429 + ($gross - 2843) * [decimal]'.06946' + $p * 7 + $transitionOverhead[$i] + $windDown +
            $gross * [decimal]'.006' * [Math]::Max(0,$p - 6) / 4
        if ($id -eq 'C' -and $p -ge 5) { $overhead -= 26 }
        if ($id -eq 'D' -and $p -ge 9) { $overhead -= 18 }
        $sbc = $gross * [decimal]'.0095'
        if ($p -eq 1) {
            $qItalyScale = [decimal]1
            if ($stage -ge 2) { $qItalyScale = $eur / $guideEur }
            $operatingWeight = 1 - $calendarStub
            $qLotto = 535 * [decimal]'.258'
            $qScratch = 650 * [decimal]'.258'
            $qItalyOnline = 65 * [decimal]'.258'
            $qDigital = 85 * [decimal]'.274'
            $qFM = 667 + 98 - $qLotto - $qScratch - $qItalyOnline - $qDigital - 59
            $lotto = $lotto * $operatingWeight + $qLotto * $stub * $qItalyScale
            $scratch = $scratch * $operatingWeight + $qScratch * $stub * $qItalyScale
            $italyOnline = $italyOnline * $operatingWeight + $qItalyOnline * $stub * $qItalyScale
            $managed = $managed * $operatingWeight + $qFM * $stub
            $digital = $digital * $operatingWeight + $qDigital * $stub
            $product = $product * $operatingWeight + 59 * $stub
            $gross = $lotto + $scratch + $italyOnline + $managed + $digital + $product
            $ordinaryDA = $ordinaryDA * $operatingWeight + 60 * $stub
            $capex = $capex * $operatingWeight + (450 - 313) * $stub
            if ($stage -lt 2) {
                $lottoAmort = $lottoAmort * $operatingWeight + 70 * $stub
                $scratchAmort = $scratchAmort * $operatingWeight + 25 * $stub
            }
            $otherAmort = $otherAmort * $operatingWeight + 3 * $stub
            $direct = $direct * $operatingWeight + 348 * $stub
            $overhead = $overhead * $operatingWeight + 128 * $stub
            $sbc = $sbc * $operatingWeight + 7 * $stub
        }

        $feeDA = $lottoAmort + $scratchAmort + $otherAmort
        $sales = $gross - $feeDA
        $ebit = $sales - $direct - $overhead - $sbc - $ordinaryDA
        $closingWC = $open.WC + ($gross - 2843) * [decimal]'.045' + 3 * [Math]::Max(0,5 - $p)
        if ($sensitivity -eq 'Freeze') {
            if ($p -eq 6) { $anchor = @(($ebit / $sales),($capex / $sales),($ordinaryDA / $sales),($closingWC / $sales)) }
            if ($p -gt 6) {
                $ebit = $anchor[0] * $sales
                $capex = $anchor[1] * $sales
                $ordinaryDA = $anchor[2] * $sales
                $closingWC = $anchor[3] * $sales
                $direct = $sales - $overhead - $sbc - $ordinaryDA - $ebit
            }
        }
        $minority = ((183 / [decimal]249 * $lotto - $lottoAmort) * (1 - $commonLotto) +
            ([decimal]'.525' * $scratch - $scratchAmort) * (1 - $commonScratch)) * (1 - $concessionTax) + [decimal]'.008' * $managed
        $interest = $debt * ($refi - [decimal]'.002' * [Math]::Max(0,3 - $p))
        $cashTax = [Math]::Max([decimal]0,($ebit - $interest) * $taxRate - $lossRelief[$i])
        $ni = $ebit - $interest - $cashTax - $minority
        $commonDA = $ordinaryDA * (1 - [decimal]'.27' * ($lotto + $scratch) / 1200 * [decimal]'.37')
        $commonCapex = $capex * (1 - [decimal]'.23' * ($lotto + $scratch) / 1200 * [decimal]'.37')
        $commonRightsDA = $lottoAmort * $commonLotto + $scratchAmort * $commonScratch + $otherAmort * [decimal]'.80'
        $paidRights = $lottoPayment * $commonLotto + $scratchPayment * $commonScratch + $localRightsFee[$i] * [decimal]'.80'
        $wcInvestment = $closingWC - $wc
        $reinvestment = $commonCapex - $commonDA - $commonRightsDA + $wcInvestment + $paidRights
        $capacity = ($ebit + $ordinaryDA + $feeDA + $sbc) * [decimal]'3.75' + $opCash - $debt
        $netDebt = [Math]::Max(-$debt,[Math]::Min($reinvestment * $open.L,$capacity))
        if ($sensitivity -eq 'OldNoBorrow') { $netDebt = 0 }
        if ($sensitivity -eq 'NoBorrow') { $netDebt = [Math]::Min([decimal]0,$netDebt) }
        $ownerCash = $ni - $reinvestment + $netDebt
        $denominator *= 1 + $discount
        $present += $ownerCash / $denominator

        $rights += $paidRights - $commonRightsDA
        $fixed += $commonCapex - $commonDA
        $wc = $closingWC
        $equity += $ni - $ownerCash
        $debt += $netDebt
        $netAssets = $rights + $fixed + $wc + $opCash + $open.OtherNetAssets
        $outOfBalance = $netAssets - $debt - $equity
        if ([Math]::Abs($outOfBalance) -gt [decimal]'.000001') { throw "Balance mismatch in $id P$p" }
        if ($rights -lt 0) { throw "Negative rights assets in $id P$p" }
        $rows.Add([pscustomobject]@{ P=$p; Revenue=$sales; GrossFees=$gross; Lotto=$lotto; Scratch=$scratch; ItalyOnline=$italyOnline; FM=$managed;
            Digital=$digital; Products=$product; DirectCost=$direct; Overhead=$overhead; SBC=$sbc; GroupDA=$ordinaryDA; LicenceAmort=$feeDA;
            EBIT=$ebit; Margin=$ebit/$sales; Interest=$interest; CashTax=$cashTax; Minority=$minority; CommonNI=$ni; GroupCapex=$capex;
            CommonDA=($commonDA+$commonRightsDA); CommonCapex=$commonCapex; WCInvestment=$wcInvestment; LicenceCash=$paidRights;
            NetBorrowing=$netDebt; OwnerCash=$ownerCash; PresentOwnerCash=$ownerCash/$denominator; ClosingWorkingCapital=$wc;
            OpeningPPEAndSoftware=($fixed-$commonCapex+$commonDA); ClosingPPEAndSoftware=$fixed; ClosingRights=$rights;
            NetOperatingAssets=$netAssets; Debt=$debt; Equity=$equity; BalanceCheck=$outOfBalance })
    }
    $last = $rows[9]
    $terminalRevenue = $last.Revenue * (1 + $g)
    $terminalEbit = $last.EBIT * (1 + $g)
    $terminalMinority = $last.Minority * (1 + $g)
    $nopat = $terminalEbit * (1 - $taxRate) - $terminalMinority
    $terminalNI = $nopat - $debt * $refi * (1 - $taxRate)
    $terminalReinvest = $g / $discount * $nopat
    $terminalNetBorrow = $terminalReinvest * $open.L
    if ($sensitivity -in @('OldNoBorrow','NoBorrow')) { $terminalNetBorrow = 0 }
    $terminalCash = $terminalNI - $terminalReinvest + $terminalNetBorrow
    $tv = $terminalCash / ($discount - $g)
    $raw = ($present + $tv / $denominator + $open.Excess) / $shares
    [pscustomobject]@{ ID=$id; Value=[Math]::Max([decimal]0,$raw); Raw=$raw; Rows=$rows.ToArray();
        ExplicitPV=$present; TerminalPV=$tv/$denominator; TerminalValue=$tv; TerminalRevenue=$terminalRevenue; TerminalEBIT=$terminalEbit;
        TerminalNetIncome=$terminalNI; NOPAT=$nopat; TerminalReinvestment=$terminalReinvest; TerminalCash=$terminalCash }
}

if (([decimal]'1.10' * [decimal]'1.10') -ne [decimal]'1.21') { throw 'Decimal arithmetic failed' }
$sum = [decimal]0
foreach ($weight in $prob.Values) {
    if ($weight -ge [decimal]'.10' -and ($weight % [decimal]'.05') -ne 0) { throw 'Probability step failed' }
    if ($weight -ne [decimal]::Round($weight,2)) { throw 'Probability precision failed' }
    $sum += $weight
}
if ([Math]::Abs($sum - 1) -gt [decimal]'.000000001') { throw 'Probability sum failed' }

$results = @{}
$changes = foreach ($stage in 0..4) {
    $weighted = [decimal]0
    foreach ($id in $prob.Keys) {
        $case = Get-Outcome $id $stage $r
        $results["$stage$id"] = $case
        $weighted += $case.Value * $prob[$id]
        if ($stage -eq 0) { continue }
        $before = $results["$($stage-1)$id"].Value
        if ([Math]::Abs($case.Value - $before) -gt [decimal]'.0000000001') {
            [pscustomobject]@{ Finding="F$stage"; ID=$id; Probability=$prob[$id]; Before=$before; After=$case.Value; WeightedEffect=($case.Value-$before)*$prob[$id] }
        }
    }
    Write-Host ('Stage {0}, weighted {1:F6}' -f $stage,$weighted)
}
$final = foreach ($id in $prob.Keys) {
    $case = $results["4$id"]
    $baseline = $results["0$id"]
    $display = [decimal]::Round($case.Value,2,[MidpointRounding]::AwayFromZero)
    if ($Export -and $id -ne 'E') { $case.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-$id-schedule.csv") -NoTypeInformation }
    [pscustomobject]@{ ID=$id; Name=$names[$id]; Probability=$prob[$id]; BaseIndependent=$baseline.Value; FairValue=$display; Unrounded=$case.Value;
        Unfloored=$case.Raw; Minus=(Get-Outcome $id 4 ($r-[decimal]'.01')).Value; Plus=(Get-Outcome $id 4 ($r+[decimal]'.01')).Value;
        NoBorrow=(Get-Outcome $id 4 $r 'NoBorrow').Value; Freeze=(Get-Outcome $id 4 $r 'Freeze').Value;
        TerminalNI=$case.TerminalNetIncome; NOPAT=$case.NOPAT; TerminalReinvestment=$case.TerminalReinvestment; TerminalCash=$case.TerminalCash;
        ExplicitPV=$case.ExplicitPV; TerminalPV=$case.TerminalPV; TV=$case.TerminalValue }
}
$weightedFromPrint = [decimal]0
foreach ($row in $final) { $weightedFromPrint += $row.Probability * $row.FairValue }
'Rate {0:P2}; share count {1}' -f $r,$shares
Get-Opening 4 | Format-List
$final | Format-Table ID,Probability,@{n='BaseIndependent';e={'{0:F5}' -f $_.BaseIndependent}},FairValue,@{n='Minus';e={'{0:F2}' -f $_.Minus}},@{n='Plus';e={'{0:F2}' -f $_.Plus}},@{n='NoBorrow';e={'{0:F2}' -f $_.NoBorrow}},@{n='Freeze';e={'{0:F2}' -f $_.Freeze}} -AutoSize
'Weighted from printed values {0:F6} -> {0:F2}' -f $weightedFromPrint
if ($Export) {
    $changes | Export-Csv (Join-Path $PSScriptRoot '03-refute-change-log.csv') -NoTypeInformation
    $final | Export-Csv (Join-Path $PSScriptRoot '03-refute-values.csv') -NoTypeInformation
    $json = foreach ($row in $final) {
        $name = ConvertTo-Json $row.Name -Compress
        $fields = '"name": {0}, "probability": {1}, "fair_value": {2:F2}' -f $name,$row.Probability,$row.FairValue
        '  {' + $fields + '}'
    }
    $json = "[`n" + ($json -join ",`n") + "`n]"
    $parsed = ConvertFrom-Json $json
    if ($parsed.Count -ne $final.Count) { throw 'JSON count mismatch' }
    for ($j=0; $j -lt $parsed.Count; $j++) {
        if ($parsed[$j].name -ne $final[$j].Name -or [decimal]$parsed[$j].probability -ne $final[$j].Probability -or
            [decimal]$parsed[$j].fair_value -ne $final[$j].FairValue -or $parsed[$j].PSObject.Properties.Name.Count -ne 3) { throw 'JSON row mismatch' }
    }
    $parsedWeighted = [decimal]0
    foreach ($row in $parsed) { $parsedWeighted += [decimal]$row.probability * [decimal]$row.fair_value }
    if ($parsedWeighted -ne $weightedFromPrint) { throw 'JSON weighted value mismatch' }
    $json | Set-Content (Join-Path $PSScriptRoot '03-refute-outcomes.json') -Encoding UTF8
}
