[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

# Adient Form 10-K, Q1 earnings release, and Q4 presentation and call.
# USD millions, except individual share counts and per-share values.
$filed = @{
    Sales=15168; Cost=14210; SGA=555; Restructuring=108; AffiliateIncome=80
    Finance=206; PensionIncome=11; Taxes=115; MinorityIncome=82
    D=286; A=47; Capex=311; SBC=34; OCF=533; MinorityDividends=92
    WorkingCapitalCash=@(-140,-4,180,47)
    Cash=886; DebtCurrent=14; DebtLong=2338; DebtPrincipal=2383
    ParentEquity=1634; NCI=293; RedeemableNCI=88; NoteRedemption=25; RedemptionPremium=1
    Basic=74790776; RSU=2356719; PSU=1715552
    QuarterSales=3644; HistoricalQuarterCash=@(80,65,76,109,64,42)
}
$cashTarget = [decimal]750
$fy26RestructuringCash = [decimal]105
$discountInputs = [decimal[]]@(0.0493,0.0441)

# Changchun Faway announcement 2026-048 and November 30 CFETS central parity.
$deal = @{
    BuyerTotalCny=[decimal]317706319.90; SellerCny=[decimal]158853159.95
    IncomeValueCny=[decimal]318700000; OldStake=[decimal]0.50; NewStake=[decimal]0.49
    CnyPerUSD=[decimal]6.7080
}

# Printed stage values and weights to be checked against the independent rerun.
$printed = @{
    Model=[decimal[]]@(36.50,59.95,8.56,24.63,0.00)
    AfterR1=[decimal[]]@(36.50,58.89,8.56,24.63,0.00)
    Refute=[decimal[]]@(36.48,58.87,8.55,24.61,0.00)
    AfterC1=[decimal[]]@(31.38,53.14,4.27,19.61,0.00)
    Compare=[decimal[]]@(31.38,53.14,4.27,19.61,0.00)
}
$priorWeights = [decimal[]]@(0.45,0.20,0.20,0.10,0.05)
$priorEffects = [decimal[]]@(-0.2130,-0.0151,-4.7951,-0.000016)
$earlierWeighted = [decimal]27.57
$comparisonTolerance = [decimal]0.000001
$sumTolerance = [decimal]0.000000001
$sensitivityExpected = @(
    [decimal[]]@(35.58,28.06,27.17,35.08),
    [decimal[]]@(61.71,46.52,44.54,54.00),
    [decimal[]]@(4.54,4.03,2.87,0.00),
    [decimal[]]@(22.14,17.57,15.79,19.92)
)

function Get-DiscountFactor([decimal]$Rate,[int]$Year) {
    $factor = [decimal]1
    for ($t=1; $t -le $Year; $t++) { $factor *= 1+$Rate }
    return $factor
}

function Assert-Near([decimal]$Actual,[decimal]$Expected,[string]$Label) {
    if ([math]::Abs($Actual-$Expected) -gt $comparisonTolerance) {
        throw "$Label differs. Read $Actual and expected $Expected."
    }
}

function Round-Cents([decimal]$Value) {
    return [math]::Round($Value,2,[MidpointRounding]::AwayFromZero)
}

$arithmeticCheck = [decimal]121/(Get-DiscountFactor ([decimal]0.10) 2)
if ($arithmeticCheck -ne 100 -or $arithmeticCheck.GetType() -ne [decimal]) {
    throw 'Decimal arithmetic check failed.'
}

# Reuse Model's original driver arrays and forecasting implementation, independent
# of Refute's rebuild and Compare's bridge. Only the adopted input changes enter here.
$null = . (Join-Path $PSScriptRoot '03-model-adient-dcf.ps1')
$baseRate = $discountInputs[0]+$discountInputs[1]
Assert-Near $r $baseRate 'Discount rate'
$shares = ([decimal]$filed.Basic+$filed.RSU+$filed.PSU)/1000000
Assert-Near $dilutedShares $shares 'Share count'
Assert-Near $fy26Total $filed.Sales 'Reported sales'
Assert-Near $debtCarrying ($filed.DebtCurrent+$filed.DebtLong) 'Carrying debt'
Assert-Near $openingDebt ($filed.DebtPrincipal-$filed.NoteRedemption) 'Opening principal'

$coreEBIT = $filed.Sales-$filed.Cost-$filed.SGA-$filed.Restructuring
$filedEBIT = $coreEBIT+$filed.AffiliateIncome
$commonNI = $filedEBIT-$filed.Finance+$filed.PensionIncome-$filed.Taxes-$filed.MinorityIncome
$wcInvestment = [decimal]0
foreach ($movement in $filed.WorkingCapitalCash) { $wcInvestment -= $movement }
"FY26 sales=$($filed.Sales); core EBIT=$coreEBIT; filed EBIT=$filedEBIT; common NI=$commonNI; WC investment=$wcInvestment; D&A=$($filed.D+$filed.A); capex=$($filed.Capex); SBC=$($filed.SBC); CFO less capex=$($filed.OCF-$filed.Capex); after minority dividends=$($filed.OCF-$filed.Capex-$filed.MinorityDividends)"

$cashHistory = $filed.HistoricalQuarterCash
$elapsed = ([decimal]($cashHistory[0]-$cashHistory[1]-$cashHistory[2])+
    ($cashHistory[3]-$cashHistory[4]-$cashHistory[5]))/3
Assert-Near $elapsed $stubCash 'Elapsed cash proxy'
$originalCashAddition = $filed.Cash-$minimumCash-$trappedCash-$filed.NoteRedemption-$filed.RedemptionPremium+$elapsed
Assert-Near $excess $originalCashAddition 'Original excess assets'
$stub = [decimal]2*$filed.QuarterSales/(3*$filed.Sales)
$originalRestructuringCash = $firstRestructuring+$balance.Reserve-$scenarios[0].Reserve[0]
$reserveAdvance = ($fy26RestructuringCash-$originalRestructuringCash)*(1-$stub)
$extraCashReserve = $cashTarget-$minimumCash-$trappedCash
$newCashAddition = $filed.Cash-$cashTarget-$filed.NoteRedemption-$filed.RedemptionPremium+$elapsed
$netSwapCny = $deal.SellerCny-$deal.NewStake*$deal.BuyerTotalCny-
    ($deal.OldStake-$deal.NewStake)*$deal.IncomeValueCny
$faaCash = $netSwapCny/$deal.CnyPerUSD/1000000
"Date=$valuationDate; decimal check=$arithmeticCheck; rate=$baseRate; diluted shares=$shares; FY27 fiscal sales=$fy27Total; stub=$stub"
"Original restructuring cash=$originalRestructuringCash; P1 cash moved=$reserveAdvance; new P1 reserve=$($scenarios[0].Reserve[0]-$reserveAdvance)"
"Operating cash change=$extraCashReserve; original excess=$originalCashAddition; revised excess=$newCashAddition; FAA CNY=$netSwapCny; FAA USDm=$faaCash"

function Test-CashPath([object]$Forecast,[decimal]$Rate,[decimal]$NetAdjustment,[switch]$NoBorrow) {
    $debtAtStart = $openingDebt
    $annualPV = [decimal]0
    $expectedFunding = $leverageShare
    if ($NoBorrow) { $expectedFunding = [decimal]0 }
    $expectedYear = 0
    foreach ($p in $Forecast.Periods) {
        $expectedYear++
        if ($p.P -ne $expectedYear -or $p.Ends -ne $valuationDate.AddYears($expectedYear).ToString('yyyy-MM-dd')) {
            throw "Dates do not match for $($Forecast.Id)."
        }
        $coupon = $firstInterest
        if ($p.P -gt 4) {
            $coupon = ($scenarios | Where-Object Id -eq $Forecast.Id).Refi
        }
        Assert-Near $p.Int ($debtAtStart*$coupon) 'Interest on opening debt'
        $investment = $p.Capex-$p.DA+$p.WCMove+$p.Other
        $borrowing = $investment*$expectedFunding
        $netIncome = $p.EBIT+$p.JVNI-$p.Int-$p.Tax-$p.NCINI
        $owner = $netIncome-$investment+$borrowing
        Assert-Near $owner $p.Owner 'Annual owner cash'
        Assert-Near ($p.NOA-$p.Debt-$p.NCIEquity-$p.Equity) 0 'Balance sheet'
        Assert-Near ($debtAtStart+$borrowing) $p.Debt 'Closing debt'
        $annualPV += $owner/(Get-DiscountFactor $Rate $p.P)
        $debtAtStart = $p.Debt
    }
    if ($expectedYear -ne 10) { throw 'A going concern does not have ten years.' }
    Assert-Near $annualPV $Forecast.PVAnnual 'Explicit-period present value'
    $terminalInvestment = $Forecast.P11NOPAT*$Forecast.G/$Forecast.R
    Assert-Near $terminalInvestment $Forecast.P11Invest 'Economic terminal reinvestment'
    Assert-Near ($Forecast.P11Capex-$Forecast.P11DA+$Forecast.P11WC+$Forecast.P11Other) $terminalInvestment 'Terminal investment components'
    $terminalOwner = $Forecast.P11NI-(1-$expectedFunding)*$terminalInvestment
    Assert-Near $terminalOwner $Forecast.P11Owner 'Terminal owner cash'
    $terminalPV = $terminalOwner/($Rate-$Forecast.G)/(Get-DiscountFactor $Rate 10)
    Assert-Near $terminalPV $Forecast.PVTV 'Terminal present value'
    $transactionPV = $NetAdjustment/(Get-DiscountFactor $Rate 1)
    $rawValue = ($annualPV+$terminalPV+$Forecast.Excess+$transactionPV)/$shares
    [pscustomobject]@{
        Value=[decimal][math]::Max([decimal]0,$rawValue); Raw=$rawValue; AnnualPV=$annualPV
        TerminalPV=$terminalPV; TerminalCash=$terminalOwner; Investment=$terminalInvestment
    }
}

function Run-OperatingCases([decimal]$Rate,[decimal]$P1Adjustment,[switch]$NoBorrow,[switch]$HoldRatios) {
    foreach ($scenario in $scenarios) {
        $forecast = Invoke-Forecast $scenario $Rate -NoBorrow:$NoBorrow -HoldRatios:$HoldRatios
        $result = Test-CashPath $forecast $Rate $P1Adjustment -NoBorrow:$NoBorrow
        [pscustomobject]@{
            Id=$scenario.Id; Name=$scenario.Name; P=$scenario.Probability
            Value=$result.Value; Raw=$result.Raw; AnnualPV=$result.AnnualPV; TerminalPV=$result.TerminalPV
            TerminalCash=$result.TerminalCash; TerminalInvestment=$result.Investment
            P1ResCash=$forecast.Periods[0].ResCash
        }
    }
}

$originalCases = @(Run-OperatingCases $baseRate 0)
$scenarios[1].MoatReturn = [decimal]0
$gatedCases = @(Run-OperatingCases $baseRate 0)
foreach ($scenario in $scenarios) { $scenario.Reserve[0] -= $reserveAdvance }
$refuteCases = @(Run-OperatingCases $baseRate 0)

$balance.OtherLong += $extraCashReserve
$balance.NOA += $extraCashReserve
$openCapital = $debtCarrying+$filed.ParentEquity+$filed.NCI+$filed.RedeemableNCI-
    ($filed.Cash-($cashTarget-$trappedCash))
$leverageShare = $debtCarrying/$openCapital
$openingParentCapital = $openCapital-$openingDebt-$minorityCapital
$excess = $newCashAddition
Assert-Near $balance.NOA $openCapital 'Revised opening balance'
"Revised capital=$openCapital; debt share=$leverageShare; opening face debt=$openingDebt"

$cashCases = @(Run-OperatingCases $baseRate 0)
$compareCases = @(Run-OperatingCases $baseRate $faaCash)
$recoveryCheck = Get-Recovery $baseRate
$recoveryRaw = ($recoveryCheck.Assets-$recoveryCheck.Claims)/
    (Get-DiscountFactor $baseRate $distress.Year)/$shares
Assert-Near $recoveryRaw $recoveryCheck.RawPerShare 'Recovery valuation'
$recoveryRow = [pscustomobject]@{
    Id=$distress.Id; Name=$distress.Name; P=$distress.Probability; Value=$recoveryCheck.PerShare
}
"E realizations=$($recoveryCheck.Assets); claims=$($recoveryCheck.Claims); raw value=$recoveryRaw"

$stages = [ordered]@{
    Model=$originalCases+$recoveryRow; AfterR1=$gatedCases+$recoveryRow; Refute=$refuteCases+$recoveryRow
    AfterC1=$cashCases+$recoveryRow; Compare=$compareCases+$recoveryRow
}
$weights = [ordered]@{}
foreach ($label in $stages.Keys) {
    $weightedUnrounded = [decimal]0
    $weightedPrinted = [decimal]0
    foreach ($i in 0..4) {
        $outcome = $stages[$label][$i]
        $weightedUnrounded += $outcome.P*$outcome.Value
        $weightedPrinted += $outcome.P*(Round-Cents $outcome.Value)
        Assert-Near (Round-Cents $outcome.Value) $printed[$label][$i] "$label $($outcome.Id) printed value"
    }
    $weights[$label] = $weightedUnrounded
    "$label unrounded=$weightedUnrounded; printed inputs weighted=$weightedPrinted; reported from printed inputs=$(Round-Cents $weightedPrinted)"
}

foreach ($i in 1..4) {
    $staging = @($stages.Keys)
    $effect = $weights[$staging[$i]]-$weights[$staging[$i-1]]
    $decimals = 4
    if ($i -eq 4) { $decimals = 6 }
    Assert-Near ([math]::Round($effect,$decimals)) $priorEffects[$i-1] 'Signed earlier effect'
    "$($staging[$i]) incremental effect=$effect"
}

$minusRate = $baseRate-[decimal]0.01
$plusRate = $baseRate+[decimal]0.01
$lower = @(Run-OperatingCases $minusRate $faaCash)
$upper = @(Run-OperatingCases $plusRate $faaCash)
$noDebt = @(Run-OperatingCases $baseRate $faaCash -NoBorrow)
$preFade = @(Run-OperatingCases $baseRate $faaCash -HoldRatios)
foreach ($i in 0..3) {
    $item = $compareCases[$i]
    $checks = @($lower[$i].Value,$upper[$i].Value,$noDebt[$i].Value,$preFade[$i].Value)
    foreach ($j in 0..3) {
        Assert-Near (Round-Cents $checks[$j]) $sensitivityExpected[$i][$j] 'Published sensitivity'
    }
    "$($item.Id) Refute=$($refuteCases[$i].Value); Compare=$($item.Value); PV annual=$($item.AnnualPV); PV terminal=$($item.TerminalPV); P11 owner=$($item.TerminalCash); P11 net investment=$($item.TerminalInvestment); P1 restructuring cash=$($item.P1ResCash)"
}

$invariant = [System.Globalization.CultureInfo]::InvariantCulture
$probabilitySum = [decimal]0
$weightedFromPrinted = [decimal]0
$jsonObjects = foreach ($i in 0..4) {
    $line = $stages.Compare[$i]
    if ($line.Id -ne [char]([int][char]'A'+$i) -or [string]::IsNullOrWhiteSpace($line.Name) -or
        $line.P -ne $priorWeights[$i] -or $line.P % [decimal]0.05 -ne 0 -or $line.Value -lt 0) {
        throw "Missing or invalid outcome row at index $i."
    }
    $probabilitySum += $line.P
    $value = Round-Cents $line.Value
    $weightedFromPrinted += $line.P*$value
    $nameJson = ConvertTo-Json $line.Name -Compress
    '  {"name": '+$nameJson+', "probability": '+$line.P.ToString('0.00',$invariant)+
        ', "fair_value": '+$value.ToString('0.00',$invariant)+'}'
}
if ([math]::Abs($probabilitySum-1) -gt $sumTolerance) { throw 'Invalid sum of probabilities.' }
$json = "[`n"+($jsonObjects -join ",`n")+"`n]"
$decoded = @(ConvertFrom-Json $json)
if ($decoded.Count -eq 1 -and $decoded[0] -is [array]) { $decoded = $decoded[0] }
if ($decoded.Count -ne 5) { throw 'JSON does not contain five outcomes.' }
foreach ($i in 0..4) {
    $item = $decoded[$i]
    $model = $stages.Compare[$i]
    if (($item.PSObject.Properties.Name -join ',') -ne 'name,probability,fair_value' -or
        $item.name -cne $model.Name -or [decimal]$item.probability -ne $model.P -or
        [decimal]$item.fair_value -ne (Round-Cents $model.Value)) {
        throw "JSON does not match the table at row $i."
    }
}
$finalWeighted = Round-Cents $weightedFromPrinted
"Published-basis weighted value=$finalWeighted; V1 effect=$($finalWeighted-$earlierWeighted); probability check=$probabilitySum"
$json
