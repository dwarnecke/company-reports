Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Review-stage independent recomputation of the final MELI outcome table.
# Monetary amounts are USD millions except per-share amounts. Rates are decimals.

function D([object]$x) { return [decimal]$x }
function AbsD([decimal]$x) { if ($x -lt 0) { return -$x }; return $x }
function DF([decimal]$rate, [int]$period) {
    [decimal]$factor = 1
    if ($period -gt 0) { 1..$period | ForEach-Object { $factor = $factor * (1 + $rate) } }
    return $factor
}

# Required known-value test.
[decimal]$known = (D 100) + (D 25) - (D 10)
if ($known -ne (D 115)) { throw 'Decimal arithmetic test failed.' }

# Baseline inputs from the already-recorded FY2025 and nine-month 2026/2025 filings.
$baseline = [ordered]@{
    Revenue      = @((D 28893),(D 29764),(D 20134))
    NetIncome    = @((D 1997),(D 1331),(D 1438))
    DA           = @((D 818),(D 844),(D 580))
    Capex        = @((D 1327),(D 1215),(D 900))
    CoreWC       = @((D 602),(D 1472),(D 550))
    LoanCashLine = @((D 6659),(D 6212),(D 4586))
    NetBorrowing = @((D 2962),(D 3860),(D 1563))
}
$ttm = [ordered]@{}
foreach ($line in $baseline.Keys) {
    $x = $baseline[$line]
    $ttm[$line] = $x[0] + $x[1] - $x[2]
}
[decimal]$netLoansSeptember2026 = D 13040
[decimal]$netLoansSeptember2025 = (D 7810) + (D 382)
[decimal]$netLoanAssetInvestment = $netLoansSeptember2026 - $netLoansSeptember2025
[decimal]$loanConversion = $netLoanAssetInvestment / $ttm.LoanCashLine
[decimal]$correctedTtmOwnerCash = $ttm.NetIncome + $ttm.DA - $ttm.Capex - $ttm.CoreWC - $netLoanAssetInvestment + $ttm.NetBorrowing

# Load only the disclosed model constants and outcome driver arrays; suppress its calculations.
. "$PSScriptRoot\03-model-dcf.ps1" | Out-Null

# Applied refute inputs.
[decimal]$operatingLeaseLiability = D 2964
[decimal]$belowOperatingInterestBase = $corporateDebt - $operatingLeaseLiability
[decimal]$interestShare = $belowOperatingInterestBase / $corporateDebt
if ($belowOperatingInterestBase -ne (D 5907)) { throw 'Interest-base check failed.' }

function Get-P1Revenue([System.Collections.IDictionary]$a) {
    [decimal]$q4_26 = $latestQuarterRevenue * (1 + $a.QuarterSequential[0])
    [decimal]$q1_27 = $q4_26 * (1 + $a.QuarterSequential[1])
    [decimal]$q2_27 = $q1_27 * (1 + $a.QuarterSequential[2])
    [decimal]$q3_27 = $q2_27 * (1 + $a.QuarterSequential[3])
    [decimal]$q4_27 = $q3_27 * (1 + $a.QuarterSequential[4])
    return ($q4_26 * $q4Days2026 / $q4Days) + $q1_27 + $q2_27 + $q3_27 + ($q4_27 * $q4Days2027 / $q4Days)
}

function Recompute-Outcome(
    [string]$id,
    [System.Collections.IDictionary]$a,
    [decimal]$forecastInterestShare,
    [decimal]$forecastLoanConversion
) {
    $rows = @()
    [decimal]$debtOpen = $corporateDebt
    [decimal]$icOpen = $investedCapital
    [decimal]$fixedAssets = $openingFixedAssets
    [decimal]$loanBook = $openingNetLoans
    [decimal]$operatingFunding = $assetLinkedFunding
    [decimal]$otherCapital = $openingOtherOperatingCapital
    [decimal]$priorRevenue = $ttmRevenue
    [decimal]$maxResidual = 0
    $priorSegments = [ordered]@{}
    foreach ($segment in $baseSegmentRevenue.Keys) { $priorSegments[$segment] = $baseSegmentRevenue[$segment] }
    [decimal]$p1Revenue = Get-P1Revenue $a

    for ($i = 0; $i -lt 10; $i++) {
        $segments = [ordered]@{}
        if ($i -eq 0) {
            [decimal]$weightTotal = 0
            $weights = [ordered]@{}
            foreach ($segment in $baseSegmentRevenue.Keys) {
                [decimal]$weight = $baseSegmentRevenue[$segment] * (1 + $a.Volume[0] + $a.CountryDelta[$segment]) * (1 + $a.Monetization[0])
                $weights[$segment] = $weight
                $weightTotal += $weight
            }
            foreach ($segment in $baseSegmentRevenue.Keys) { $segments[$segment] = $p1Revenue * $weights[$segment] / $weightTotal }
        } else {
            foreach ($segment in $baseSegmentRevenue.Keys) {
                $segments[$segment] = $priorSegments[$segment] * (1 + $a.Volume[$i] + $a.CountryDelta[$segment]) * (1 + $a.Monetization[$i])
            }
        }

        [decimal]$revenue = 0
        foreach ($segment in $segments.Keys) { $revenue += $segments[$segment] }
        [decimal]$opIncome = $revenue * $a.OpMargin[$i]
        [decimal]$interest = $debtOpen * $forecastInterestShare * $corporateInterestRate
        [decimal]$preTax = $opIncome - $interest
        [decimal]$tax = if ($preTax -gt 0) { $preTax * $a.TaxRate[$i] } else { D 0 }
        [decimal]$netIncome = $preTax - $tax
        [decimal]$da = $revenue * $a.DARatio[$i]
        [decimal]$capex = $revenue * $a.CapexRatio[$i]
        [decimal]$workingCapital = $revenue * $a.WCRatio[$i]
        [decimal]$loanCashDriver = $revenue * $a.GrossLoanInvestmentRatio[$i]
        [decimal]$netLoanInvestment = $loanCashDriver * $forecastLoanConversion
        [decimal]$loanClose = $loanBook + $netLoanInvestment
        [decimal]$fundingClose = $loanClose * $a.FundingShare[$i]
        [decimal]$fundingChange = $fundingClose - $operatingFunding
        [decimal]$otherReinvestment = $netLoanInvestment - $fundingChange
        [decimal]$netInvestment = $capex - $da + $workingCapital + $otherReinvestment
        [decimal]$netBorrowing = $L * $netInvestment
        if (($debtOpen + $netBorrowing) -lt 0) { $netBorrowing = -$debtOpen }
        [decimal]$ownerCash = $netIncome + $da - $capex - $workingCapital - $otherReinvestment + $netBorrowing
        [decimal]$debtClose = $debtOpen + $netBorrowing
        [decimal]$icClose = $icOpen + $netInvestment

        $fixedAssets += $capex - $da
        $loanBook = $loanClose
        $operatingFunding = $fundingClose
        $otherCapital += $workingCapital
        [decimal]$reconciledIC = $fixedAssets + ($loanBook - $operatingFunding) + $otherCapital
        [decimal]$residual = AbsD ($reconciledIC - $icClose)
        if ($residual -gt $maxResidual) { $maxResidual = $residual }

        $rows += [pscustomobject]@{
            Period = $i + 1
            EndDate = $valuationDate.AddYears($i + 1).ToString('yyyy-MM-dd')
            Revenue = $revenue
            NetIncome = $netIncome
            DA = $da
            Capex = $capex
            WorkingCapital = $workingCapital
            NetLoanInvestment = $netLoanInvestment
            FundingChange = $fundingChange
            OtherReinvestment = $otherReinvestment
            NetBorrowing = $netBorrowing
            OwnerCash = $ownerCash
            DebtClose = $debtClose
            ICClose = $icClose
        }
        $priorSegments = $segments
        $priorRevenue = $revenue
        $debtOpen = $debtClose
        $icOpen = $icClose
    }

    $last = $rows[-1]
    [int]$k = 9
    [decimal]$terminalRevenue = $last.Revenue * (1 + $terminalGrowth)
    [decimal]$terminalOpIncome = $terminalRevenue * $a.OpMargin[$k]
    [decimal]$terminalInterest = $last.DebtClose * $forecastInterestShare * $corporateInterestRate
    [decimal]$terminalPreTax = $terminalOpIncome - $terminalInterest
    [decimal]$terminalTax = if ($terminalPreTax -gt 0) { $terminalPreTax * $a.TaxRate[$k] } else { D 0 }
    [decimal]$terminalNI = $terminalPreTax - $terminalTax
    [decimal]$terminalDA = $terminalRevenue * $a.DARatio[$k]
    [decimal]$terminalCapex = $terminalRevenue * $a.CapexRatio[$k]
    [decimal]$terminalWC = $terminalRevenue * $a.WCRatio[$k]
    [decimal]$terminalLoanCashDriver = $terminalRevenue * $a.GrossLoanInvestmentRatio[$k]
    [decimal]$terminalNetLoanInvestment = $terminalLoanCashDriver * $forecastLoanConversion
    [decimal]$terminalLoanBook = $loanBook + $terminalNetLoanInvestment
    [decimal]$terminalFunding = $terminalLoanBook * $a.FundingShare[$k]
    [decimal]$terminalFundingChange = $terminalFunding - $operatingFunding
    [decimal]$terminalOtherReinvestment = $terminalNetLoanInvestment - $terminalFundingChange
    [decimal]$terminalNetInvestment = $terminalCapex - $terminalDA + $terminalWC + $terminalOtherReinvestment
    [decimal]$terminalNetBorrowing = $L * $terminalNetInvestment
    [decimal]$terminalOwnerCash = $terminalNI + $terminalDA - $terminalCapex - $terminalWC - $terminalOtherReinvestment + $terminalNetBorrowing

    [decimal]$pvExplicit = 0
    foreach ($row in $rows) { $pvExplicit += $row.OwnerCash / (DF $r $row.Period) }
    [decimal]$terminalValue = $terminalOwnerCash / ($r - $terminalGrowth)
    [decimal]$pvTerminal = $terminalValue / (DF $r 10)
    [decimal]$unflooredEquity = $pvExplicit + $pvTerminal + $excessAssets
    [decimal]$equityValue = if ($unflooredEquity -lt 0) { D 0 } else { $unflooredEquity }

    return [pscustomobject]@{
        ID = $id
        Rows = $rows
        MaxResidual = $maxResidual
        Terminal = [pscustomobject]@{
            Revenue = $terminalRevenue
            NetIncome = $terminalNI
            DA = $terminalDA
            Capex = $terminalCapex
            WorkingCapital = $terminalWC
            NetLoanInvestment = $terminalNetLoanInvestment
            OtherReinvestment = $terminalOtherReinvestment
            NetBorrowing = $terminalNetBorrowing
            OwnerCash = $terminalOwnerCash
        }
        PVExplicit = $pvExplicit
        PVTerminal = $pvTerminal
        EquityValue = $equityValue
        PerShare = $equityValue / $sharesMillions
    }
}

$original = [ordered]@{}
$leaseCorrected = [ordered]@{}
$final = [ordered]@{}
foreach ($id in $outcomes.Keys) {
    $original[$id] = Recompute-Outcome $id $outcomes[$id] (D 1) (D 1)
    $leaseCorrected[$id] = Recompute-Outcome $id $outcomes[$id] $interestShare (D 1)
    $final[$id] = Recompute-Outcome $id $outcomes[$id] $interestShare $loanConversion
}

# Independently recompute O6's year-two recovery and common-equity floor.
[decimal]$o6AvailableCashRecovery = (D 8126) * (D '0.75')
[decimal]$o6NetCreditRecovery = (($openingNetLoans - $assetLinkedFunding) * (D '0.40'))
[decimal]$o6OtherOperatingRecovery = (($openingFixedAssets + $openingOtherOperatingCapital) * (D '0.20'))
[decimal]$o6ResidualAtEvent = $o6AvailableCashRecovery + $o6NetCreditRecovery + $o6OtherOperatingRecovery - $corporateDebt - (D 1200)
[decimal]$o6UnflooredPerShare = ($o6ResidualAtEvent / (DF $r 2)) / $sharesMillions
[decimal]$o6PerShare = if ($o6UnflooredPerShare -lt 0) { D 0 } else { $o6UnflooredPerShare }

$expectedOriginal = [ordered]@{O1=D '2221.86'; O2=D '1975.12'; O3=D '379.61'; O4=D '737.48'; O5=D '165.22'}
$expectedLease = [ordered]@{O1=D '2370.70'; O2=D '2165.02'; O3=D '591.91'; O4=D '781.75'; O5=D '209.69'}
$expectedFinal = [ordered]@{O1=D '2627.56'; O2=D '2614.46'; O3=D '1005.91'; O4=D '827.77'; O5=D '230.67'; O6=D '0.00'}

foreach ($id in $outcomes.Keys) {
    if ([math]::Round($original[$id].PerShare,2) -ne $expectedOriginal[$id]) { throw "$id original value mismatch" }
    if ([math]::Round($leaseCorrected[$id].PerShare,2) -ne $expectedLease[$id]) { throw "$id lease-corrected value mismatch" }
    if ([math]::Round($final[$id].PerShare,2) -ne $expectedFinal[$id]) { throw "$id final value mismatch" }
    if ($final[$id].MaxResidual -gt (D '0.000001')) { throw "$id balance sheet does not reconcile" }
}
if ([math]::Round($o6PerShare,2) -ne $expectedFinal.O6) { throw 'O6 value mismatch' }

$probabilities = [ordered]@{O1=D '0.27'; O2=D '0.14'; O3=D '0.34'; O4=D '0.12'; O5=D '0.10'; O6=D '0.03'}
[decimal]$probabilitySum = 0
[decimal]$weightedOriginal = 0
[decimal]$weightedLeaseCorrected = 0
[decimal]$weightedFullPrecision = 0
[decimal]$weightedDisplayed = 0
foreach ($id in $outcomes.Keys) {
    $probabilitySum += $probabilities[$id]
    $weightedOriginal += $probabilities[$id] * $original[$id].PerShare
    $weightedLeaseCorrected += $probabilities[$id] * $leaseCorrected[$id].PerShare
    $weightedFullPrecision += $probabilities[$id] * $final[$id].PerShare
    $weightedDisplayed += $probabilities[$id] * $expectedFinal[$id]
}
$probabilitySum += $probabilities.O6
$weightedFullPrecision += $probabilities.O6 * $o6PerShare
$weightedDisplayed += $probabilities.O6 * $expectedFinal.O6
if (AbsD ($probabilitySum - (D 1)) -gt (D '0.000000001')) { throw 'Probability total failed.' }

# Parse and validate the exact final JSON schema and values.
$json = @'
[
  {"name": "Ecosystem compounding", "probability": 0.27, "fair_value": 2627.56},
  {"name": "Financial franchise", "probability": 0.14, "fair_value": 2614.46},
  {"name": "Reinvestment equilibrium", "probability": 0.34, "fair_value": 1005.91},
  {"name": "Credit retrenchment", "probability": 0.12, "fair_value": 827.77},
  {"name": "Ecosystem erosion", "probability": 0.10, "fair_value": 230.67},
  {"name": "Funding rupture", "probability": 0.03, "fair_value": 0.00}
]
'@
$parsedRaw = ConvertFrom-Json -InputObject $json
$parsed = @($parsedRaw)
if ($parsed.Count -ne 6) { throw 'JSON outcome count failed.' }
$expectedProperties = @('name','probability','fair_value')
$expectedNames = @('Ecosystem compounding','Financial franchise','Reinvestment equilibrium','Credit retrenchment','Ecosystem erosion','Funding rupture')
$expectedIDs = @('O1','O2','O3','O4','O5','O6')
for ($i=0; $i -lt $parsed.Count; $i++) {
    $properties = @($parsed[$i].PSObject.Properties.Name)
    if (($properties -join ',') -ne ($expectedProperties -join ',')) { throw "JSON schema failed at index $i" }
    [string]$jsonID = $expectedIDs[$i]
    if ($parsed[$i].name -ne $expectedNames[$i]) { throw "JSON name failed at index $i" }
    if ((D $parsed[$i].probability) -ne $probabilities[$jsonID]) { throw "JSON probability failed at index $i" }
    if ((D $parsed[$i].fair_value) -ne $expectedFinal[$jsonID]) { throw "JSON fair value failed at index $i" }
}

Write-Output "Decimal arithmetic check: $known (PASS)"
Write-Output 'Baseline recomputation (FY2025 + 9M2026 - 9M2025):'
foreach ($line in $ttm.Keys) { Write-Output ("  {0}={1:N0}" -f $line,$ttm[$line]) }
Write-Output ("  Net-loan asset investment={0:N0}; conversion={1:P6}; corrected owner cash={2:N0}" -f $netLoanAssetInvestment,$loanConversion,$correctedTtmOwnerCash)
Write-Output ("Interest base: corporate debt={0:N0}; operating leases={1:N0}; below-op base={2:N0}; share={3:P6}" -f $corporateDebt,$operatingLeaseLiability,$belowOperatingInterestBase,$interestShare)
Write-Output ''
Write-Output 'Three-state value audit:'
Write-Output 'ID Original Recomputed Lease-corrected Final recomputed Final stated R1 effect R2 effect'
foreach ($id in $outcomes.Keys) {
    Write-Output ("{0} {1:N2} {2:N2} {3:N2} {4:N2} {5:N2} {6:N2} {7:N2}" -f $id,$expectedOriginal[$id],$original[$id].PerShare,$leaseCorrected[$id].PerShare,$final[$id].PerShare,$expectedFinal[$id],($leaseCorrected[$id].PerShare-$original[$id].PerShare),($final[$id].PerShare-$leaseCorrected[$id].PerShare))
}
Write-Output ("O6 unfloored={0:N2}; floored={1:N2}" -f $o6UnflooredPerShare,$o6PerShare)
Write-Output ("Weighted original={0:N6}; after R1={1:N6}; final={2:N6}; R1 effect={3:N6}; R2 effect={4:N6}" -f $weightedOriginal,$weightedLeaseCorrected,$weightedFullPrecision,($weightedLeaseCorrected-$weightedOriginal),($weightedFullPrecision-$weightedLeaseCorrected))
Write-Output ''
Write-Output 'Final changed schedules:'
foreach ($id in $outcomes.Keys) {
    Write-Output "$id P End Revenue NI DA Capex WC NetLoanInvest OtherReinvest NetBorrow OwnerCash"
    foreach ($row in $final[$id].Rows) {
        Write-Output ("{0,2} {1} {2,10:N1} {3,9:N1} {4,8:N1} {5,8:N1} {6,8:N1} {7,13:N1} {8,13:N1} {9,9:N1} {10,10:N1}" -f $row.Period,$row.EndDate,$row.Revenue,$row.NetIncome,$row.DA,$row.Capex,$row.WorkingCapital,$row.NetLoanInvestment,$row.OtherReinvestment,$row.NetBorrowing,$row.OwnerCash)
    }
}
Write-Output ''
Write-Output 'Terminal and valuation audit:'
Write-Output 'ID TerminalRevenue TerminalNI TerminalDA TerminalCapex TerminalWC TerminalLoanInvest TerminalOtherReinvest TerminalBorrow TerminalOCF PVExplicit PVTerminal Equity PerShare MaxBSResidual'
foreach ($id in $outcomes.Keys) {
    $m=$final[$id]
    Write-Output ("{0} {1:N1} {2:N1} {3:N1} {4:N1} {5:N1} {6:N1} {7:N1} {8:N1} {9:N1} {10:N1} {11:N1} {12:N1} {13:N2} {14:N8}" -f $id,$m.Terminal.Revenue,$m.Terminal.NetIncome,$m.Terminal.DA,$m.Terminal.Capex,$m.Terminal.WorkingCapital,$m.Terminal.NetLoanInvestment,$m.Terminal.OtherReinvestment,$m.Terminal.NetBorrowing,$m.Terminal.OwnerCash,$m.PVExplicit,$m.PVTerminal,$m.EquityValue,$m.PerShare,$m.MaxResidual)
}
Write-Output ("Probability sum={0}; weighted full precision={1:N6}; weighted from displayed values={2:N4}; rounded={3:N2}" -f $probabilitySum,$weightedFullPrecision,$weightedDisplayed,$weightedDisplayed)
Write-Output ("JSON parse/schema/value check: {0} outcomes, PASS" -f $parsed.Count)
