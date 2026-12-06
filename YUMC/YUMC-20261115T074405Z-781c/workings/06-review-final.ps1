# Yum China Holdings (YUMC) final review
# Valuation date: 2026-11-15
# Units: USD millions except per-share amounts and ratios

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function D([string]$Value) { [decimal]::Parse($Value, [Globalization.CultureInfo]::InvariantCulture) }
function A([string]$Values) { @($Values.Split(',') | ForEach-Object { D $_.Trim() }) }
function N([decimal]$Value) { '{0:F6}' -f $Value }

# Load the original outcome driver arrays. The review engine below does not call
# the model's valuation function and calculates operating profit directly from
# each final consolidated-margin path.
$null = . (Join-Path $PSScriptRoot '03-model-dcf.ps1')

# Source-derived, date-consistent inputs applied by Refute.
[decimal]$R = (D '0.0515') + (D '0.0441')
[decimal]$Debt0Review = D '1549'
[decimal]$OperatingIc0 = D '5439'
[decimal]$L = $Debt0Review / $OperatingIc0
[decimal]$Tax = D '0.272'
[decimal]$Nci = D '0.052'
[decimal[]]$DebtRates = A '0.018,0.030,0.038,0.038,0.038,0.038,0.038,0.038,0.038,0.038'
[string[]]$PeriodEnds = @('2027-11-15','2028-11-15','2029-11-15','2030-11-15','2031-11-15','2032-11-15','2033-11-15','2034-11-15','2035-11-15','2036-11-15')

# R1: economic shares and estimated post-balance-sheet cash use.
[decimal]$IssuedNov12 = D '337.262762'
[decimal]$PendingCancellationNov12 = D '0.996186'
[decimal]$Dilution = D '1.000000'
[decimal]$FinalShares = $IssuedNov12 - $PendingCancellationNov12 + $Dilution
[decimal]$MandateUsedThroughNov12 = D '10.655474'
[decimal]$MandateUsedAtSep30 = (D '8.151674') - (D '0.080431')
[decimal]$PostBalanceShares = $MandateUsedThroughNov12 - $MandateUsedAtSep30
[decimal]$NineMonthBuybackDollars = D '778'
[decimal]$NineMonthBuybackShares = D '16.6'
[decimal]$EstimatedBuybackCash = $PostBalanceShares * ($NineMonthBuybackDollars / $NineMonthBuybackShares) * (D '1.01')

# R2: mark Sunner to the filing's approximate quoted value.
[decimal]$BookExcessAssets = D '2206'
[decimal]$SunnerCarrying = D '244'
[decimal]$SunnerQuoted = D '141'
[decimal]$FinalExcessAssets = $BookExcessAssets - $EstimatedBuybackCash - ($SunnerCarrying - $SunnerQuoted)

[decimal[]]$W1Margins = A '0.1200,0.1250,0.1290,0.1300,0.1300,0.1317,0.1333,0.1350,0.1366,0.1383'
[decimal[]]$W2Margins = A '0.1180,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200,0.1200'

function Invoke-ReviewOutcome {
    param(
        [pscustomobject]$Outcome,
        [decimal[]]$Margins,
        [decimal]$ShareCount,
        [decimal]$ExcessAssets
    )

    [decimal]$kfc = D '9513'
    [decimal]$ph = D '2453'
    [decimal]$other = D '743'
    [decimal]$debt = $Debt0Review
    [decimal]$ic = $OperatingIc0
    [decimal]$discountFactor = D '1'
    [decimal]$pvFlows = D '0'
    $rows = @()

    for ($i = 0; $i -lt 10; $i++) {
        [decimal]$kfcGrowth = ((D '1') + $Outcome.KfcSss[$i]) * ((D '1') + $Outcome.KfcUnit[$i] * $Outcome.KfcCapture[$i]) - (D '1')
        [decimal]$phGrowth = ((D '1') + $Outcome.PhSss[$i]) * ((D '1') + $Outcome.PhUnit[$i] * $Outcome.PhCapture[$i]) - (D '1')
        $kfc *= (D '1') + $kfcGrowth
        $ph *= (D '1') + $phGrowth
        $other *= (D '1') + $Outcome.OtherGrowth[$i]
        [decimal]$revenue = $kfc + $ph + $other

        if ($i -eq 0) {
            [decimal]$periodOneTarget = $Outcome.P1Q426 * (D '46') / (D '92') + $Outcome.P1NineM27 + $Outcome.P1Q427 * (D '46') / (D '92')
            [decimal]$scale = $periodOneTarget / $revenue
            $kfc *= $scale
            $ph *= $scale
            $other *= $scale
            $revenue = $kfc + $ph + $other
        }

        [decimal]$operatingProfit = $revenue * $Margins[$i]
        [decimal]$openingDebt = $debt
        [decimal]$interest = $openingDebt * $DebtRates[$i]
        [decimal]$pretax = $operatingProfit - $interest
        [decimal]$taxExpense = if ($pretax -gt 0) { $pretax * $Tax } else { D '0' }
        [decimal]$incomeBeforeNci = $pretax - $taxExpense
        [decimal]$nciExpense = if ($incomeBeforeNci -gt 0) { $incomeBeforeNci * $Nci } else { D '0' }
        [decimal]$netIncome = $incomeBeforeNci - $nciExpense
        [decimal]$da = $revenue * $Outcome.DaRatio[$i]
        [decimal]$capex = $revenue * $Outcome.CapexRatio[$i]
        [decimal]$workingCapital = $revenue * $Outcome.WcRatio[$i]
        [decimal]$otherReinvestment = $revenue * $Outcome.OtherReinvestRatio[$i]
        [decimal]$netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing
        $debt += $netBorrowing
        $ic += $netInvestment
        $discountFactor *= (D '1') + $R
        [decimal]$pvOwnerCash = $ownerCash / $discountFactor
        $pvFlows += $pvOwnerCash

        $rows += [pscustomobject]@{
            Period=$i+1; End=$PeriodEnds[$i]; KfcRevenue=$kfc; PhRevenue=$ph; OtherRevenue=$other; Revenue=$revenue
            OpMargin=$Margins[$i]; OperatingProfit=$operatingProfit; Interest=$interest; Tax=$taxExpense; Nci=$nciExpense
            NetIncome=$netIncome; Da=$da; Capex=$capex; WorkingCapital=$workingCapital; OtherReinvestment=$otherReinvestment
            NetInvestment=$netInvestment; NetBorrowing=$netBorrowing; OwnerCash=$ownerCash; EndingDebt=$debt
            EndingInvestedCapital=$ic; DiscountFactor=$discountFactor; PvOwnerCash=$pvOwnerCash
        }
    }

    $last = $rows[9]
    [decimal]$terminalRevenue = $last.Revenue * ((D '1') + $Outcome.TerminalGrowth)
    [decimal]$terminalOperatingProfit = $terminalRevenue * $last.OpMargin
    [decimal]$terminalInterest = $last.EndingDebt * $DebtRates[9]
    [decimal]$terminalPretax = $terminalOperatingProfit - $terminalInterest
    [decimal]$terminalTax = if ($terminalPretax -gt 0) { $terminalPretax * $Tax } else { D '0' }
    [decimal]$terminalIncomeBeforeNci = $terminalPretax - $terminalTax
    [decimal]$terminalNci = if ($terminalIncomeBeforeNci -gt 0) { $terminalIncomeBeforeNci * $Nci } else { D '0' }
    [decimal]$terminalNetIncome = $terminalIncomeBeforeNci - $terminalNci
    [decimal]$terminalDa = $terminalRevenue * ($last.Da / $last.Revenue)
    [decimal]$terminalCapex = $terminalRevenue * ($last.Capex / $last.Revenue)
    [decimal]$terminalWorkingCapital = $terminalRevenue * ($last.WorkingCapital / $last.Revenue)
    [decimal]$terminalOtherReinvestment = $terminalRevenue * ($last.OtherReinvestment / $last.Revenue)
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDa + $terminalWorkingCapital + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNetIncome + $terminalDa - $terminalCapex - $terminalWorkingCapital - $terminalOtherReinvestment + $terminalNetBorrowing
    [decimal]$terminalValue = $terminalOwnerCash / ($R - $Outcome.TerminalGrowth)
    [decimal]$pvTerminal = $terminalValue / $last.DiscountFactor
    [decimal]$equityValue = $pvFlows + $pvTerminal + $ExcessAssets
    [decimal]$perShare = $equityValue / $ShareCount

    [pscustomobject]@{
        Outcome=$Outcome; Rows=$rows; PvFlows=$pvFlows; TerminalRevenue=$terminalRevenue; TerminalOperatingProfit=$terminalOperatingProfit
        TerminalNetIncome=$terminalNetIncome; TerminalDa=$terminalDa; TerminalCapex=$terminalCapex
        TerminalWorkingCapital=$terminalWorkingCapital; TerminalOtherReinvestment=$terminalOtherReinvestment
        TerminalNetInvestment=$terminalNetInvestment; TerminalNetBorrowing=$terminalNetBorrowing
        TerminalOwnerCash=$terminalOwnerCash; TerminalValue=$terminalValue; PvTerminal=$pvTerminal
        EquityValue=$equityValue; PerShare=$perShare
    }
}

$W1 = $Outcomes | Where-Object Id -eq 'W1'
$W2 = $Outcomes | Where-Object Id -eq 'W2'

# Final independent recomputations.
$FinalW1 = Invoke-ReviewOutcome $W1 $W1Margins $FinalShares $FinalExcessAssets
$FinalW2 = Invoke-ReviewOutcome $W2 $W2Margins $FinalShares $FinalExcessAssets

# Sequential change-log audit.
$OriginalW1 = Invoke-ReviewOutcome $W1 $W1.TargetOpMargin (D '337.860') (D '2206')
$OriginalW2 = Invoke-ReviewOutcome $W2 $W2.TargetOpMargin (D '337.860') (D '2206')
$R1W1 = Invoke-ReviewOutcome $W1 $W1.TargetOpMargin $FinalShares ($BookExcessAssets - $EstimatedBuybackCash)
$R1W2 = Invoke-ReviewOutcome $W2 $W2.TargetOpMargin $FinalShares ($BookExcessAssets - $EstimatedBuybackCash)
$R2W1 = Invoke-ReviewOutcome $W1 $W1.TargetOpMargin $FinalShares $FinalExcessAssets
$R2W2 = Invoke-ReviewOutcome $W2 $W2.TargetOpMargin $FinalShares $FinalExcessAssets

$ExpectedFinal = [ordered]@{
    W1 = D '64.752402'
    W2 = D '54.277879'
    W3 = D '44.232821'
    W4 = D '28.707719'
    W5 = D '14.244815'
}
$Probabilities = [ordered]@{ W1=D '0.12'; W2=D '0.38'; W3=D '0.28'; W4=D '0.17'; W5=D '0.05' }
$OriginalExact = [ordered]@{}
foreach ($modelResult in $Results) { $OriginalExact[$modelResult.Base.Outcome.Id] = [decimal]$modelResult.Base.PerShare }
$FinalExact = [ordered]@{ W1=$FinalW1.PerShare; W2=$FinalW2.PerShare }
foreach ($id in @('W3','W4','W5')) {
    [decimal]$afterR1 = ($OriginalExact[$id] * (D '337.860') - $EstimatedBuybackCash) / $FinalShares
    $FinalExact[$id] = $afterR1 - (($SunnerCarrying - $SunnerQuoted) / $FinalShares)
}
[decimal]$ProbabilitySum = D '0'
[decimal]$WeightedExact = D '0'
foreach ($id in $ExpectedFinal.Keys) {
    $ProbabilitySum += $Probabilities[$id]
    $WeightedExact += $Probabilities[$id] * $FinalExact[$id]
}

# Check the displayed two-decimal outcome table separately.
$Rounded = [ordered]@{ W1=D '64.75'; W2=D '54.28'; W3=D '44.23'; W4=D '28.71'; W5=D '14.24' }
[decimal]$WeightedRoundedInputs = D '0'
foreach ($id in $Rounded.Keys) { $WeightedRoundedInputs += $Probabilities[$id] * $Rounded[$id] }

# The runner's required JSON form; parse it and enforce exact keys/order values.
$Json = @'
[
  {"name": "Brand platform", "probability": 0.12, "fair_value": 64.75},
  {"name": "White-space compounding", "probability": 0.38, "fair_value": 54.28},
  {"name": "Value-volume balance", "probability": 0.28, "fair_value": 44.23},
  {"name": "Network saturation", "probability": 0.17, "fair_value": 28.71},
  {"name": "Brand displacement", "probability": 0.05, "fair_value": 14.24}
]
'@
$Parsed = $Json | ConvertFrom-Json
$ExpectedNames = @('Brand platform','White-space compounding','Value-volume balance','Network saturation','Brand displacement')
$JsonPass = $Parsed.Count -eq 5
for ($i = 0; $i -lt $Parsed.Count; $i++) {
    $propertyNames = @($Parsed[$i].PSObject.Properties.Name)
    $JsonPass = $JsonPass -and (($propertyNames -join ',') -eq 'name,probability,fair_value')
    $JsonPass = $JsonPass -and ($Parsed[$i].name -eq $ExpectedNames[$i])
    $JsonPass = $JsonPass -and ([decimal]$Parsed[$i].probability -eq $Probabilities[('W' + ($i + 1))])
    $JsonPass = $JsonPass -and ([decimal]$Parsed[$i].fair_value -eq $Rounded[('W' + ($i + 1))])
}

"INPUT AUDIT"
"r=$(N $R) L=$(N $L) finalShares=$(N $FinalShares) postBalanceShares=$(N $PostBalanceShares) estimatedBuybackCash=$(N $EstimatedBuybackCash) finalExcessAssets=$(N $FinalExcessAssets)"
"W1 recomputed=$(N $FinalW1.PerShare) expected=$(N $ExpectedFinal.W1) delta=$(N ($FinalW1.PerShare-$ExpectedFinal.W1))"
"W2 recomputed=$(N $FinalW2.PerShare) expected=$(N $ExpectedFinal.W2) delta=$(N ($FinalW2.PerShare-$ExpectedFinal.W2))"

"CHANGE AUDIT"
"W1 original=$(N $OriginalW1.PerShare) R1=$(N $R1W1.PerShare) R1effect=$(N ($R1W1.PerShare-$OriginalW1.PerShare)) R2=$(N $R2W1.PerShare) R2effect=$(N ($R2W1.PerShare-$R1W1.PerShare)) final=$(N $FinalW1.PerShare) R3effect=$(N ($FinalW1.PerShare-$R2W1.PerShare))"
"W2 original=$(N $OriginalW2.PerShare) R1=$(N $R1W2.PerShare) R1effect=$(N ($R1W2.PerShare-$OriginalW2.PerShare)) R2=$(N $R2W2.PerShare) R2effect=$(N ($R2W2.PerShare-$R1W2.PerShare)) final=$(N $FinalW2.PerShare) R4effect=$(N ($FinalW2.PerShare-$R2W2.PerShare))"
[decimal]$R1WeightedEffect = D '0'
[decimal]$R2WeightedEffect = D '0'
foreach ($id in $OriginalExact.Keys) {
    [decimal]$afterR1 = ($OriginalExact[$id] * (D '337.860') - $EstimatedBuybackCash) / $FinalShares
    [decimal]$r1Effect = $afterR1 - $OriginalExact[$id]
    [decimal]$afterR2 = $afterR1 - (($SunnerCarrying - $SunnerQuoted) / $FinalShares)
    [decimal]$r2Effect = $afterR2 - $afterR1
    $R1WeightedEffect += $Probabilities[$id] * $r1Effect
    $R2WeightedEffect += $Probabilities[$id] * $r2Effect
    "$id R1effect=$(N $r1Effect) R2effect=$(N $r2Effect) postR2=$(N $afterR2) finalExpected=$(N $ExpectedFinal[$id])"
}
"R1 weightedEffect=$(N $R1WeightedEffect) R2 weightedEffect=$(N $R2WeightedEffect) R3 weightedEffect=$(N ((D '0.12')*($FinalW1.PerShare-$R2W1.PerShare))) R4 weightedEffect=$(N ((D '0.38')*($FinalW2.PerShare-$R2W2.PerShare))) R7 effect=0.000000"

$RefuteText = Get-Content (Join-Path $PSScriptRoot '..\04-refute.md') -Raw
$ChangeLogPass = $true
foreach ($id in @('W1','W2','W3','W4','W5')) {
    $ChangeLogPass = $ChangeLogPass -and $RefuteText.Contains("| R1 | $id |") -and $RefuteText.Contains("| R2 | $id |")
}
$ChangeLogPass = $ChangeLogPass -and $RefuteText.Contains('| R3 | W1 |') -and $RefuteText.Contains('| R4 | W2 |') -and $RefuteText.Contains('| R7 | W1–W5 |')
"changeLogPass=$ChangeLogPass"

foreach ($result in @($FinalW1,$FinalW2)) {
    "SCHEDULE $($result.Outcome.Id)"
    "Period|End|KFC revenue|PH revenue|Other revenue|Revenue|OP margin|OP|Interest|Tax|NCI|NI common|D&A|Capex|WC|Other reinvest|Net borrow|Owner cash|End debt|End IC|DF|PV owner cash"
    foreach ($row in $result.Rows) {
        "$($row.Period)|$($row.End)|$(N $row.KfcRevenue)|$(N $row.PhRevenue)|$(N $row.OtherRevenue)|$(N $row.Revenue)|$(N $row.OpMargin)|$(N $row.OperatingProfit)|$(N $row.Interest)|$(N $row.Tax)|$(N $row.Nci)|$(N $row.NetIncome)|$(N $row.Da)|$(N $row.Capex)|$(N $row.WorkingCapital)|$(N $row.OtherReinvestment)|$(N $row.NetBorrowing)|$(N $row.OwnerCash)|$(N $row.EndingDebt)|$(N $row.EndingInvestedCapital)|$(N $row.DiscountFactor)|$(N $row.PvOwnerCash)"
    }
    "TERMINAL $($result.Outcome.Id) revenue=$(N $result.TerminalRevenue) OP=$(N $result.TerminalOperatingProfit) NI=$(N $result.TerminalNetIncome) DA=$(N $result.TerminalDa) capex=$(N $result.TerminalCapex) WC=$(N $result.TerminalWorkingCapital) other=$(N $result.TerminalOtherReinvestment) netInvestment=$(N $result.TerminalNetInvestment) netBorrow=$(N $result.TerminalNetBorrowing) ownerCash=$(N $result.TerminalOwnerCash) TV=$(N $result.TerminalValue) PVTV=$(N $result.PvTerminal) PVflows=$(N $result.PvFlows) excess=$(N $FinalExcessAssets) equity=$(N $result.EquityValue) perShare=$(N $result.PerShare)"
}

"FINAL TABLE AUDIT"
"probabilitySum=$(N $ProbabilitySum) tolerancePass=$([math]::Abs([double]($ProbabilitySum-(D '1'))) -le 1e-9) weightedExact=$(N $WeightedExact) weightedRoundedInputs=$(N $WeightedRoundedInputs) roundedWeighted=$([math]::Round([double]$WeightedExact,2,[MidpointRounding]::AwayFromZero).ToString('F2')) jsonPass=$JsonPass"
"JSON"
$Json
