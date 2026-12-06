$ErrorActionPreference = 'Stop'

# Input ledger transcribed from the cited filing and the forecast's stated driver inputs.
$yield = [decimal]0.0508
$erp = [decimal]0.0462
$rate = $yield + $erp
$shares = ([decimal]380350154 + 3695727) / 1000000
$growth = [decimal]0.0325
$incrementalReturn = [decimal]0.125
$annualTax = [decimal]0.23
$taxFloor = [decimal]40
$taxShield = [decimal]59
$annualMinority = [decimal]23
$stub = [decimal]27 / 92
$nextFiscalWeight = 1 - [decimal]0.29 * $stub
$q4 = [ordered]@{
    GMV=43600; Fees=661; Consumer=106; Membership=43; Ads=50; LoanInterest=157; LiquidityInterest=26
    SaleGain=14; Processing=282; Credit=203; Funding=143; RunningCosts=319; DA=22; SBC=39
    Capex=11; Tax=18; Noncommon=6
}
$filing = @{
    Cash=3536; Securities=2796; AmortizedLoans=8244; FvociLoans=1393; FvtplLoans=364
    FinancingAssets=518; TradeAssets=522; Equipment=24; Intangible=323; Goodwill=659; Other=560
    Accruals=484; Merchant=1007; OtherLiability=393; BankDebt=1728; Deposits=12733
    Minority=231; Parent=2363; Assets=18939
}
$phase = @(0,.14,.29,.43,.57,.71,.86,1,1,1)
$creditCycle = @(0,0,.0025,.0017,.0004,.00045,.00055,.00055,.00055,.00055)
$fundCycle = @(0,0,.006,.003,0,0,0,0,0,0)
$capitalCycle = @(0,0,.044,.026,0,0,0,0,0,0)
$cases = @(
    @{
        ID='K1'; Name='Checkout Franchise'; Probability=[decimal]0.50; Size5=7000; Size10=10500
        Users=@(129,137,139,145,151,156,160,163,166,168); Frequency=@(12.1,13.3,14.3,14.8,15.25,16.5,17.5,18.2,18.8,19.3)
        Ticket=@(105,106,107,108,109,109,109,109,109,109); US=.32; USFair=.46; ExFair=.12; Full=.14
        FairHold=.45; LaterHold=.56; Price=.0003; Attach=.068; Overhead=1; Rewards=.0001; SBC=.032
        Capex=.019; DA=.017; TaxMix=1; ExtraCapital=0
    },
    @{
        ID='K2'; Name='Everyday Network'; Probability=[decimal]0.25; Size5=9000; Size10=17500
        Users=@(129,143,154,165,172,179,187,195,200,204); Frequency=@(12.1,13.6,15.5,17,18,21.2,24,27.4,29.7,30.45)
        Ticket=@(105,104,103,101,99,98,97,96,95,95); US=.36; USFair=.40; ExFair=.11; Full=.31
        FairHold=.42; LaterHold=.54; Price=-.0003; Attach=.119; Overhead=1.02; Rewards=.00045; SBC=.034
        Capex=.022; DA=.019; TaxMix=1.02; ExtraCapital=.005
    },
    @{
        ID='K3'; Name='Gatekeeper Squeeze'; Probability=[decimal]0.20; Size5=4200; Size10=4800
        Users=@(129,132,127,129,131,132,133,134,135,136); Frequency=@(12.1,12.5,12.7,12.9,13,13.3,13.65,14,14.4,14.7)
        Ticket=@(105,106,106,106,106,106,106,106,106,106); US=.24; USFair=.34; ExFair=.075; Full=.15
        FairHold=.45; LaterHold=.58; Price=-.0039; Attach=.043; Overhead=.86; Rewards=.0001; SBC=.035
        Capex=.0155; DA=.015; TaxMix=1; ExtraCapital=.005
    }
)
$defaultProbability = [decimal]0.05
$RSUClaims = [decimal]1.994972
$optionCounts = @(3.6809575,3.530696,24.452652,27.132727,10.223454)
$optionStrikes = @(24.2,32.5,52.7,60.6,84)
$courtCash = [decimal]2100 * ([decimal]0.45 * [decimal]0.60 + [decimal]0.20) * [decimal]0.45 * [decimal]0.78

function Line([decimal]$base, [decimal]$end, [decimal]$weight) {
    $base * (1 - $weight) + $end * $weight
}

function MaxD([decimal]$a, [decimal]$b) { if ($a -ge $b) { $a } else { $b } }
function MinD([decimal]$a, [decimal]$b) { if ($a -le $b) { $a } else { $b } }

function Discount([decimal]$required, [int]$n) {
    $factor = [decimal]1
    for ($i = 0; $i -lt $n; $i++) { $factor = $factor / (1 + $required) }
    $factor
}

if ([Math]::Abs([decimal]((Discount .10 2) * 121 - 100)) -gt [decimal]1e-23) {
    throw 'Known discount calculation failed.'
}

# Expand the reported statement, then bridge independent account balances through day 65.
$q4Sales = [decimal]0
foreach ($lineItem in @('Fees','Consumer','Membership','Ads','LoanInterest','LiquidityInterest','SaleGain')) {
    $q4Sales += [decimal]$q4[$lineItem]
}
$q4EBIT = $q4Sales - $q4.Processing - $q4.Credit - $q4.Funding - $q4.RunningCosts - $q4.DA - $q4.SBC
$q4Common = $q4EBIT - $q4.Tax - $q4.Noncommon
$liquidReported = $filing.Cash + $filing.Securities
$loansReported = $filing.AmortizedLoans + $filing.FvociLoans + $filing.FvtplLoans
$plantReported = $filing.Equipment + $filing.Intangible
$reportedAssets = $liquidReported + $loansReported + $filing.FinancingAssets + $filing.TradeAssets +
    $plantReported + $filing.Goodwill + $filing.Other
if ($reportedAssets -ne $filing.Assets) { throw 'Reported balance-sheet asset ledger failed.' }
if ($filing.Assets - $filing.BankDebt - $filing.Deposits - $filing.Accruals - $filing.Merchant -
    $filing.OtherLiability - $filing.Minority -ne $filing.Parent) { throw 'Reported common equity failed.' }
$elapsed = 1 - $stub
$opening = @{
    Liquid=$liquidReported + 150 * $elapsed; Loans=$loansReported + 800 * $elapsed
    Financial=$filing.FinancingAssets + 50 * $elapsed; Trade=$filing.TradeAssets + 100 * $elapsed
    Plant=$plantReported + ($q4.Capex - $q4.DA) * $elapsed; Other=[decimal]$filing.Other
    Wholesale=$filing.BankDebt + 100 * $elapsed; Accrued=$filing.Accruals + 40 * $elapsed
    Merchant=$filing.Merchant + 180 * $elapsed; OtherDebt=[decimal]$filing.OtherLiability
    Equity=$filing.Parent + $q4Common * $elapsed
}
$opening.Assets=$opening.Liquid+$opening.Loans+$opening.Financial+$opening.Trade+$opening.Plant+$opening.Other+$filing.Goodwill
$opening.OperatingLiabilities=$opening.Accrued+$opening.Merchant+$opening.OtherDebt
$opening.Deposit=$opening.Assets-$opening.Wholesale-$opening.OperatingLiabilities-$filing.Minority-$opening.Equity
$opening.WC=$opening.Trade+$opening.Other-$opening.OperatingLiabilities
$opening.Bank=$opening.Liquid+$opening.Loans+$opening.Financial-$opening.Wholesale-$opening.Deposit

function Price-Claims([decimal]$totalValue) {
    if ($totalValue -le 0) { return $totalValue / $shares }
    # Piecewise-linear solve. Visit strikes in increasing order and include them only if in the money.
    $denominator = $shares + $RSUClaims
    $numerator = $totalValue
    for ($i = 0; $i -lt $optionStrikes.Count; $i++) {
        if ($numerator / $denominator -le [decimal]$optionStrikes[$i]) { break }
        $numerator += [decimal]$optionCounts[$i] * [decimal]$optionStrikes[$i]
        $denominator += [decimal]$optionCounts[$i]
    }
    $numerator / $denominator
}

function Run-Path($case, [decimal]$discountRate, [int]$correction = 2, [bool]$freeze = $false) {
    $rows = [Collections.Generic.List[object]]::new()
    $prev = $opening
    $priorGmv = [decimal]150000
    $budgetShield = $taxShield
    $fixedInflation = [decimal]1
    $pv = [decimal]0
    for ($year = 1; $year -le 10; $year++) {
        $i = $year - 1
        $p = [decimal]$phase[$i]
        $grossVolume = [decimal]$case.Users[$i] * [decimal]$case.Frequency[$i] * [decimal]$case.Ticket[$i]
        if ($year -eq 3) { $grossVolume = [decimal]0.72 * $grossVolume + [decimal]0.2436 * $priorGmv }
        if ($year -eq 4) { $grossVolume *= [decimal]0.985 }
        $usa = $grossVolume * (Line .237 $case.US $p)
        $nonUsa = $grossVolume - $usa
        $usFair = $usa * (Line .425 $case.USFair $p)
        $otherFair = $nonUsa * (Line .066 $case.ExFair $p)
        if ($year -eq 3) { $usFair *= [decimal]0.92; $otherFair *= [decimal]0.92 }
        $fullRate = Line .105 $case.Full $p
        $usFull = $usa * $fullRate
        $otherFull = $nonUsa * $fullRate
        $usLater = $usa - $usFair - $usFull
        $otherLater = $nonUsa - $otherFair - $otherFull
        $fair = $usFair + $otherFair
        $later = $usLater + $otherLater
        $fee = $usLater * [decimal]0.032 + $otherLater * [decimal]0.0153 + $usFair * [decimal]0.017 +
            $otherFair * [decimal]0.0125 + $usFull * [decimal]0.010 + $otherFull * [decimal]0.0065 +
            $grossVolume * [decimal]$case.Price * $p
        $fairHold = Line .41 $case.FairHold $p
        $laterHold = Line .60 $case.LaterHold $p
        $avgFair = $fair * $fairHold * 155 / 365
        $avgLater = $later * $laterHold * 30 / 365
        $loanStock = [decimal]1.08 * ($avgFair + $avgLater)
        $basisLiquidity = [decimal]0.435 * $loanStock + [decimal]0.0132 * $grossVolume
        $laborP = [decimal]$creditCycle[$i]
        $spreadP = [decimal]$fundCycle[$i]
        $originGain = $fair * (1 - $fairHold) * ((Line .013 .024 $p) - $spreadP / 2)
        $fullSales = $fee + $grossVolume * [decimal]0.0038 + $case.Users[$i] * (Line .022 $case.Attach $p) * 62 +
            $avgFair * [decimal]0.164 + $avgLater * [decimal]0.02 +
            ($prev.Liquid + $basisLiquidity) * [decimal]0.0135 + $originGain
        $revenue = $fullSales
        $volume = $grossVolume
        if ($year -eq 1) {
            $revenue = $fullSales * $nextFiscalWeight + $q4Sales * $stub
            $volume = $grossVolume * $nextFiscalWeight + $q4.GMV * $stub
        }
        $capRatio = Line .012 $case.Capex $p
        $daRatio = Line .0185 $case.DA $p
        if ($freeze -and $year -gt 7) {
            $capRatio = $rows[6].Capex / $rows[6].Revenue
            $daRatio = $rows[6].DA / $rows[6].Revenue
        }
        $capex = $fullSales * $capRatio
        $da = $fullSales * $daRatio
        if ($year -eq 1) {
            $capex = $capex * $nextFiscalWeight + $q4.Capex * $stub
            $da = $da * $nextFiscalWeight + $q4.DA * $stub
        }
        $liquid = [decimal]0.435 * $loanStock + [decimal]0.0132 * $volume
        $financial = [decimal]0.00335 * $volume
        $trade = [decimal]0.125 * $revenue
        $plant = $prev.Plant + $capex - $da
        $other = 25 + [decimal]0.127 * $revenue
        $accrued = [decimal]0.115 * $revenue
        $merchant = (Line .245 .17 $p) * $revenue
        $otherDebt = [decimal]0.095 * $revenue
        if ($freeze -and $year -gt 7) {
            $merchant = $trade + $other - $accrued - $otherDebt - $rows[6].WC / $rows[6].Revenue * $revenue
        }
        $rwa = (Line .79 .72 $p) * $loanStock + [decimal]0.09 * $revenue
        $cet = $rwa * ([decimal]0.165 + [decimal]$case.ExtraCapital * $p + [decimal]$capitalCycle[$i])
        $equity = $filing.Goodwill + $cet + $plant + 30 * (1 - $p)
        $wholesale = [decimal]0.172 * $loanStock
        $assets = $liquid + $loanStock + $financial + $trade + $plant + $filing.Goodwill + $other
        $opLiabilities = $accrued + $merchant + $otherDebt
        $deposit = $assets - ($wholesale + $opLiabilities + $equity + $filing.Minority)
        $wc = $trade + $other - $opLiabilities
        $netBank = $liquid + $loanStock + $financial - $wholesale - $deposit
        $deltaWC = $wc - $prev.WC
        $deltaBank = $netBank - $prev.Bank
        $reinvestment = $capex - $da + $deltaWC + $deltaBank
        if ([Math]::Abs([decimal]($assets - $deposit - $wholesale - $opLiabilities - $equity - $filing.Minority)) -gt [decimal]1e-9) {
            throw "Balance error: $($case.ID) P$year"
        }
        if ([Math]::Abs([decimal]($reinvestment - $equity + $prev.Equity)) -gt [decimal]1e-9) {
            throw "Capital roll error: $($case.ID) P$year"
        }

        $processing = $usa * (Line .0145 .0101 $p) + $nonUsa * (Line .00460 .00485 $p) + $grossVolume * [decimal]$case.Rewards * $p
        $credit = $later * [decimal]0.0037 + $usFair * [decimal]0.022 + $otherFair * [decimal]0.012 +
            ($usFull + $otherFull) * [decimal]0.00045 + $laborP * $grossVolume
        $funding = ($prev.Deposit + $deposit) / 2 * ((Line .024 .0255 $p) + $spreadP / 3) +
            ($prev.Wholesale + $wholesale) / 2 * ([decimal]0.049 + $spreadP) +
            $later * (1 - $laterHold) * [decimal]0.0042 + $grossVolume * ([decimal]0.00030 + $spreadP * [decimal]0.033)
        $overhead = (628 * $fixedInflation + [decimal]0.00418 * $grossVolume) * (Line 1 ([decimal]1.05 * [decimal]$case.Overhead) $p)
        $sbc = $fullSales * (Line .038 $case.SBC $p)
        $fiveCosts = $processing + $credit + $funding + $overhead + $sbc
        if ($year -eq 1) {
            $fiveCosts = $fiveCosts * $nextFiscalWeight +
                ($q4.Processing + $q4.Credit + $q4.Funding + $q4.RunningCosts + $q4.SBC) * $stub
        }
        $operating = $revenue - $fiveCosts - $da
        if ($freeze -and $year -gt 7) { $operating = $revenue * $rows[6].Margin }
        $fiscalRevenue = $revenue
        $fiscalOperating = $operating
        $fy27Sales = $null
        $fy27Tax = $null
        $cashNoncommon = $annualMinority
        $isolatedStubTax = [decimal]0
        $taxTimeWeight = [decimal]1
        if ($year -eq 1 -and $correction -ge 2) {
            $fiscalRevenue = ($revenue - $q4Sales * $stub) / $nextFiscalWeight
            $fiscalOperating = ($operating - $q4EBIT * $stub) / $nextFiscalWeight
            $fy27Sales = $fiscalRevenue
            $isolatedStubTax = $q4.Tax * $stub
            $taxTimeWeight = $nextFiscalWeight
            $cashNoncommon = $annualMinority * $nextFiscalWeight + $q4.Noncommon * $stub
        }
        $floorPart = $taxFloor * $fiscalRevenue / 4120 * $taxTimeWeight
        $grossTax = MaxD $floorPart ($fiscalOperating * $annualTax * [decimal]$case.TaxMix * $taxTimeWeight)
        $removableTax = $grossTax - $floorPart
        if ($correction -eq 0) {
            # Reproduce the original forecast's Int32 Math.Max overload and half-excess policy.
            $illustratedShield = [decimal][Math]::Max(0, [int]($removableTax / 2))
        } else {
            $illustratedShield = MinD $removableTax ($grossTax * [decimal]0.35)
        }
        $used = MinD $budgetShield (MaxD 0 $illustratedShield)
        $budgetShield -= $used
        $tax = $grossTax - $used + $isolatedStubTax
        if ($year -eq 1 -and $correction -ge 2) {
            $fy27Tax = ($tax - $isolatedStubTax) / $nextFiscalWeight
        }
        $income = $operating - $tax - $cashNoncommon
        $owner = $income - $reinvestment
        $df = Discount $discountRate $year
        $pv += $owner * $df
        $rows.Add([pscustomobject]@{
            ID=$case.ID; Period=$year; GMV=$volume; Revenue=$revenue; Operating=$operating; Margin=$operating/$revenue
            CashTax=$tax; Shield=$used; NoncommonPayout=$cashNoncommon; NetIncome=$income
            Capex=$capex; DA=$da; DeltaWC=$deltaWC; DeltaBank=$deltaBank; Investment=$reinvestment
            FCFE=$owner; Discount=$df; PV=$owner*$df; Assets=$assets; Deposits=$deposit
            Liabilities=$opLiabilities+$deposit+$wholesale; Noncommon=$filing.Minority; Common=$equity
            CET1=$cet; RWA=$rwa; WC=$wc; FY27Revenue=$fy27Sales; FY27TaxAfterShieldEquivalent=$fy27Tax
        })
        $prev = @{Liquid=$liquid; Loans=$loanStock; Deposit=$deposit; Wholesale=$wholesale; WC=$wc; Bank=$netBank; Plant=$plant; Equity=$equity}
        $priorGmv = $volume
        $fixedInflation *= [decimal]1.03
    }
    $last = $rows[9]
    $terminalRev = $last.Revenue * (1 + $growth)
    $terminalOperating = $last.Operating * (1 + $growth)
    $terminalTax = MaxD ($taxFloor * $terminalRev / 4120) ($terminalOperating * $annualTax * [decimal]$case.TaxMix)
    $nopat = $terminalOperating - $terminalTax
    $terminalNet = $nopat - $annualMinority * (1 + $growth)
    $terminalInvest = $nopat * ($growth / $incrementalReturn)
    $terminalOwner = $terminalNet - $terminalInvest
    $terminalValue = $terminalOwner / ($discountRate - $growth)
    $terminalPresent = $terminalValue * (Discount $discountRate 10)
    $claimPresent = $courtCash * (Discount $discountRate 4)
    $perShare = Price-Claims ($terminalPresent + $pv + $claimPresent)
    [pscustomobject]@{
        ID=$case.ID; Name=$case.Name; Probability=$case.Probability; Unfloored=$perShare; Value=(MaxD $perShare 0)
        PV=$pv; TV=$terminalValue; PVTV=$terminalPresent; NOPAT=$nopat; TerminalInvestment=$terminalInvest
        TerminalOwner=$terminalOwner; P5Gap=$rows[4].Revenue/$case.Size5-1; P10Gap=$last.Revenue/$case.Size10-1
        Rows=$rows
    }
}

function Default-Path([decimal]$r) {
    $loss = [decimal]0.04 * $liquidReported + [decimal]0.13 * $loansReported + $filing.Goodwill + $filing.Intangible +
        [decimal]0.20 * ($filing.FinancingAssets + $filing.TradeAssets + $filing.Other) + 260
    $estate = $filing.Parent + 150 - $loss
    $raw = $estate * (Discount $r 3) / $shares
    [pscustomobject]@{ID='K4'; Name='Funding Restructuring'; Probability=$defaultProbability; Unfloored=$raw; Value=(MaxD 0 $raw); Estate=$estate}
}

function Series([int]$revision) {
    foreach ($case in $cases) { Run-Path $case $rate $revision }
    Default-Path $rate
}

function Present-Cents([decimal]$amount) { [decimal]::Round($amount, 2, [MidpointRounding]::AwayFromZero) }
function Weighted($series, [bool]$cents) {
    $total = [decimal]0
    foreach ($entry in $series) {
        if ($cents) { $total += $entry.Probability * (Present-Cents $entry.Value) }
        else { $total += $entry.Probability * $entry.Value }
    }
    $total
}

$original = @(Series 0)
$shieldOnly = @(Series 1)
$corrected = @(Series 2)
$modelBase = @(36.90,49.25,3.24,0.00)
foreach ($i in 0..3) {
    if ((Present-Cents $original[$i].Value) -ne [decimal]$modelBase[$i]) {
        $original | Select-Object ID,Value,Unfloored,PV,PVTV,NOPAT,P5Gap,P10Gap | Format-List
        $original[0].Rows | Select-Object Period,Revenue,Operating,CashTax,Investment,Discount | Format-Table
        throw "Original DCF failed reproduction on $($original[$i].ID): $($original[$i].Value)"
    }
}
$priorResults = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-final-results.txt')
$priorRows = @($priorResults[2..6] | ConvertFrom-Csv)
foreach ($i in 0..3) {
    if ([Math]::Abs([decimal]($original[$i].Unfloored - [decimal]$priorRows[$i].Raw)) -gt [decimal]1e-7) {
        throw "Original unrounded DCF failed reproduction on $($original[$i].ID): $($original[$i].Unfloored)"
    }
}
$probability = [decimal]0
foreach ($row in $corrected) {
    $probability += $row.Probability
    if ($row.Probability -ge [decimal]0.10 -and $row.Probability % [decimal]0.05 -ne 0) { throw 'Probability increment error.' }
}
if ([Math]::Abs($probability - 1) -gt [decimal]1e-9) { throw 'Probability total error.' }

$summary = for ($i = 0; $i -lt 4; $i++) {
    $base = $original[$i]
    $final = $corrected[$i]
    [pscustomobject]@{
        ID=$base.ID; Probability=$base.Probability; Original=$base.Value; OriginalRaw=$base.Unfloored
        ShieldOnly=$shieldOnly[$i].Value; Corrected=$final.Value; CorrectedRaw=$final.Unfloored
        PV=$final.PV; PVT=$final.PVTV; NOPAT=$final.NOPAT; Investment=$final.TerminalInvestment
        FCFE11=$final.TerminalOwner; TV=$final.TV; P5Gap=$final.P5Gap; P10Gap=$final.P10Gap
    }
}
$summary | Export-Csv (Join-Path $PSScriptRoot '03-refute-workings.csv') -NoTypeInformation
$summary | Select-Object ID,Probability,Original,ShieldOnly,Corrected,CorrectedRaw | Format-Table
"Opening equity $($opening.Equity), assets $($opening.Assets), Q4 bridge EBIT $q4EBIT; r=$rate"
"Original unrounded weighted $(Weighted $original $false), shield-only $(Weighted $shieldOnly $false), final $(Weighted $corrected $false)"
"Published weighted value $(Present-Cents (Weighted $corrected $true))"

$sensitivities = foreach ($case in $cases) {
    $minus = Run-Path $case ($rate - [decimal]0.01)
    $plus = Run-Path $case ($rate + [decimal]0.01)
    $withoutBorrowing = Run-Path $case $rate
    $beforeFade = Run-Path $case $rate 0 $true
    $held = Run-Path $case $rate 2 $true
    [pscustomobject]@{
        ID=$case.ID; Minus100=$minus.Value; Plus100=$plus.Value; NoNewDebt=$withoutBorrowing.Value
        OriginalPreFade=$beforeFade.Value; FinalPreFade=$held.Value
    }
}
$sensitivities | Export-Csv (Join-Path $PSScriptRoot '03-refute-sensitivities.csv') -NoTypeInformation
foreach ($outcome in $corrected[0..2]) {
    $outcome.Rows | Export-Csv (Join-Path $PSScriptRoot "03-refute-$($outcome.ID)-schedule.csv") -NoTypeInformation
}

$cashChanges = foreach ($i in 0..2) {
    foreach ($period in 0..9) {
        $before = $original[$i].Rows[$period]
        $after = $corrected[$i].Rows[$period]
        if ([Math]::Abs([decimal]($before.FCFE - $after.FCFE)) -gt [decimal]1e-9) {
            [pscustomobject]@{
                ID=$after.ID; Period=$after.Period; TaxBefore=$before.CashTax; Tax=$after.CashTax
                OldShield=$before.Shield; Shield=$after.Shield; NetIncome=$after.NetIncome
                Noncommon=$after.NoncommonPayout; Reinvestment=$after.Investment
                OldFCFE=$before.FCFE; FCFE=$after.FCFE; DF=$after.Discount; PV=$after.PV
            }
        }
    }
}
$cashChanges | Export-Csv (Join-Path $PSScriptRoot '03-refute-changed-schedule.csv') -NoTypeInformation
$finalTable = foreach ($row in $corrected) {
    [ordered]@{name=$row.Name; probability=$row.Probability; fair_value=(Present-Cents $row.Value)}
}
$serialized = ConvertTo-Json -InputObject @($finalTable)
$parsed = $serialized | ConvertFrom-Json
if ($parsed.Count -ne 4) { throw 'Incorrect outcome count.' }
for ($i = 0; $i -lt $parsed.Count; $i++) {
    if (($parsed[$i].PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $parsed[$i].name -cne $finalTable[$i].name -or
        [decimal]$parsed[$i].probability -ne $finalTable[$i].probability -or
        [decimal]$parsed[$i].fair_value -ne $finalTable[$i].fair_value) { throw 'JSON round-trip check failed.' }
}
$serialized | Set-Content (Join-Path $PSScriptRoot '03-refute-outcome-check.json') -Encoding UTF8
