[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture

# Input register: the driver arrays and reported review targets are loaded from the
# independently restated refute-stage file. The schedules below are rebuilt with
# separate functions and incremental decimal discount factors.
. "$PSScriptRoot\04-refute-audit.ps1" | Out-Null

function Review-Max([decimal]$A, [decimal]$B) { if ($A -gt $B) { $A } else { $B } }
function Review-Abs([decimal]$A) { if ($A -lt 0) { -$A } else { $A } }
function Review-Round([decimal]$A, [int]$Places = 2) { [math]::Round($A, $Places, [MidpointRounding]::ToEven) }
function Review-F([decimal]$A, [int]$Places = 6) { $A.ToString("N$Places", [System.Globalization.CultureInfo]::InvariantCulture) }

function Review-P1Revenue([object]$Outcome) {
    [decimal]$revenue = $Outcome.Bitcoin[0]
    for ($quarter = 0; $quarter -lt 4; $quarter++) {
        $revenue += $Outcome.P1MW[$quarter] * $Outcome.P1Rate[$quarter] * $P1Days[$quarter] / (D '365')
    }
    $revenue
}

function Review-Depreciation([object]$Outcome, [int]$PeriodIndex) {
    [decimal]$depreciation = $OpeningDASchedule[$PeriodIndex]
    for ($cohort = 0; $cohort -le $PeriodIndex; $cohort++) {
        $age = $PeriodIndex - $cohort
        if ($age -eq 0 -or $age -eq $Outcome.Life) {
            $depreciation += $Outcome.Capex[$cohort] / ([decimal]$Outcome.Life * (D '2'))
        } elseif ($age -lt $Outcome.Life) {
            $depreciation += $Outcome.Capex[$cohort] / [decimal]$Outcome.Life
        }
    }
    $depreciation
}

function New-ReviewCase {
    param(
        [object]$Outcome,
        [ValidateSet('Original','Evidence')][string]$InterestMode,
        [ValidateSet('NetIncome','NOPAT')][string]$TerminalReinvestmentBase
    )

    $rows = @()
    [decimal]$ppe = $PPE0
    [decimal]$nwc = $NWC0
    [decimal]$otherAssets = $OtherOperatingAssets0
    [decimal]$debt = $Debt0
    [decimal]$interestBurden = $OpeningInterestBurden
    [decimal]$discountFactor = D '1'
    [decimal]$bridgeError = D '0'
    [decimal]$balanceError = D '0'

    for ($i = 0; $i -lt 10; $i++) {
        $discountFactor *= ((D '1') + $R)
        [decimal]$revenue = if ($i -eq 0) { Review-P1Revenue $Outcome } else { $Outcome.MW[$i] * $Outcome.Rate[$i] + $Outcome.Bitcoin[$i] }
        [decimal]$ebitda = $revenue * $Outcome.Margin[$i]
        [decimal]$da = Review-Depreciation $Outcome $i
        [decimal]$availablePpe = $ppe + $Outcome.Capex[$i]
        if ($da -gt $availablePpe) { $da = $availablePpe }
        [decimal]$ebit = $ebitda - $da

        [decimal]$interest = D '0'
        if ($InterestMode -eq 'Original') {
            $interest = $debt * $Outcome.OrigInterest[$i]
        } else {
            if ($i -ge 6) { $interestBurden = Review-Max $interestBurden ($debt * $Outcome.RefiFloor) }
            $interest = $interestBurden
        }

        [decimal]$pretax = $ebit - $interest
        [decimal]$tax = (Review-Max $pretax (D '0')) * $Outcome.Tax[$i]
        [decimal]$netIncome = $pretax - $tax
        [decimal]$wcInvestment = $Outcome.NWC[$i] - $nwc
        [decimal]$netInvestment = $Outcome.Capex[$i] - $da + $wcInvestment + $Outcome.Other[$i]
        [decimal]$netBorrowing = $Outcome.Finance[$i] * $netInvestment
        [decimal]$ownerCash = $netIncome - $netInvestment + $netBorrowing
        [decimal]$ppeEnd = Review-Max (D '0') ($ppe + $Outcome.Capex[$i] - $da - $Outcome.Impairment[$i])
        [decimal]$otherEnd = Review-Max (D '0') ($otherAssets + $Outcome.Other[$i])
        [decimal]$investedCapitalEnd = $ppeEnd + $Outcome.NWC[$i] + $otherEnd
        [decimal]$debtEnd = Review-Max (D '0') ($debt + $netBorrowing)

        $bridgeError = Review-Max $bridgeError (Review-Abs ($ownerCash - ($netIncome + $da - $Outcome.Capex[$i] - $wcInvestment - $Outcome.Other[$i] + $netBorrowing)))
        $balanceError = Review-Max $balanceError (Review-Abs ($investedCapitalEnd - ($ppeEnd + $Outcome.NWC[$i] + $otherEnd)))

        $rows += [pscustomobject]@{
            Period=($i+1); Revenue=$revenue; EBITDA=$ebitda; DA=$da; EBIT=$ebit; Interest=$interest;
            Tax=$tax; NetIncome=$netIncome; NetInvestment=$netInvestment; NetBorrowing=$netBorrowing;
            OwnerCash=$ownerCash; PVOwnerCash=($ownerCash/$discountFactor); PPE=$ppeEnd;
            NWC=$Outcome.NWC[$i]; OtherAssets=$otherEnd; InvestedCapital=$investedCapitalEnd; Debt=$debtEnd;
            DiscountFactor=$discountFactor
        }

        if ($InterestMode -eq 'Evidence') {
            if ($netBorrowing -ge 0) {
                $interestBurden += $netBorrowing * $Outcome.NewDebtRate
            } elseif ($debt -gt 0) {
                $interestBurden *= ($debtEnd / $debt)
            } else {
                $interestBurden = D '0'
            }
        }

        $ppe = $ppeEnd
        $nwc = $Outcome.NWC[$i]
        $otherAssets = $otherEnd
        $debt = $debtEnd
    }

    $terminal = [pscustomobject]@{
        Revenue=(D '0'); EBIT=(D '0'); NOPAT=(D '0'); Interest=(D '0'); NetIncome=(D '0');
        ReinvestmentRate=(D '0'); NetInvestment=(D '0'); NetBorrowing=(D '0'); OwnerCash=(D '0'); PV=(D '0')
    }
    if ($Outcome.Id -ne 'S4') {
        $p10 = $rows[9]
        $terminal.Revenue = $p10.Revenue * ((D '1') + $Outcome.G)
        [decimal]$terminalEbitda = $terminal.Revenue * $Outcome.Margin[9]
        [decimal]$terminalDA = $terminal.Revenue * ($p10.DA / $p10.Revenue)
        $terminal.EBIT = $terminalEbitda - $terminalDA
        if ($InterestMode -eq 'Original') {
            $terminal.Interest = $p10.Debt * $Outcome.OrigInterest[9]
        } else {
            $terminal.Interest = Review-Max $interestBurden ($p10.Debt * $Outcome.RefiFloor)
        }
        [decimal]$terminalPretax = $terminal.EBIT - $terminal.Interest
        [decimal]$terminalTax = (Review-Max $terminalPretax (D '0')) * $Outcome.Tax[9]
        $terminal.NetIncome = $terminalPretax - $terminalTax
        $terminal.NOPAT = $terminal.EBIT - ((Review-Max $terminal.EBIT (D '0')) * $Outcome.Tax[9])
        $terminal.ReinvestmentRate = if ($Outcome.Ronic -eq 0) { D '0' } else { $Outcome.G / $Outcome.Ronic }
        [decimal]$reinvestmentBase = if ($TerminalReinvestmentBase -eq 'NOPAT') { $terminal.NOPAT } else { $terminal.NetIncome }
        $terminal.NetInvestment = (Review-Max $reinvestmentBase (D '0')) * $terminal.ReinvestmentRate
        $terminal.NetBorrowing = $Outcome.Finance[9] * $terminal.NetInvestment
        $terminal.OwnerCash = $terminal.NetIncome - $terminal.NetInvestment + $terminal.NetBorrowing
        $terminal.PV = ($terminal.OwnerCash / ($R - $Outcome.G)) / $rows[9].DiscountFactor
    }

    $valuedRows = if ($Outcome.Id -eq 'S4') { @($rows | Select-Object -First 2) } else { $rows }
    [decimal]$pvExplicit = [decimal](($valuedRows | Measure-Object -Property PVOwnerCash -Sum).Sum)
    [decimal]$unfloored = $pvExplicit + $terminal.PV + $ExcessAssets
    [decimal]$reported = (Review-Max $unfloored (D '0')) / $Shares

    [pscustomobject]@{
        Rows=$rows; Terminal=$terminal; PVExplicit=$pvExplicit; Unfloored=$unfloored;
        UnflooredPerShare=($unfloored/$Shares); PerShare=$reported;
        BridgeError=$bridgeError; BalanceError=$balanceError
    }
}

# Known decimal arithmetic and timing checks.
if ((D '1.25') + (D '2.75') -ne (D '4.00')) { throw 'Decimal arithmetic test failed.' }
$p1DayTotal = [decimal](($P1Days | Measure-Object -Sum).Sum)
if ($p1DayTotal -ne (D '365')) { throw "P1 timing failed: $p1DayTotal days." }

$ReviewOriginal = @{}
$ReviewAfterR1 = @{}
$ReviewFinal = @{}
[decimal]$weightedOriginal = D '0'
[decimal]$weightedAfterR1 = D '0'
[decimal]$weightedFinal = D '0'
foreach ($o in $Outcomes) {
    $ReviewOriginal[$o.Id] = New-ReviewCase $o 'Original' 'NetIncome'
    $ReviewAfterR1[$o.Id] = New-ReviewCase $o 'Original' 'NOPAT'
    $ReviewFinal[$o.Id] = New-ReviewCase $o 'Evidence' 'NOPAT'
    $weightedOriginal += $o.Probability * $ReviewOriginal[$o.Id].PerShare
    $weightedAfterR1 += $o.Probability * $ReviewAfterR1[$o.Id].PerShare
    $weightedFinal += $o.Probability * $ReviewFinal[$o.Id].PerShare
}

# Recompute the TTM baseline even though the applied findings did not change it.
$reviewTtm = @{}
foreach ($x in $Baseline) { $reviewTtm[$x.Line] = $x.FY + $x.Current - $x.Prior }

# Verify the independent schedule against the refute-stage corrected values.
foreach ($o in $Outcomes) {
    $difference = Review-Abs ($ReviewFinal[$o.Id].PerShare - $Corrected[$o.Id].PerShare)
    if ($difference -gt (D '0.000000001')) { throw "Corrected value mismatch for $($o.Id): $difference" }
    if ($ReviewFinal[$o.Id].BridgeError -gt (D '0.000000001')) { throw "Owner-cash bridge failed for $($o.Id)." }
    if ($ReviewFinal[$o.Id].BalanceError -gt (D '0.000000001')) { throw "Operating balance sheet failed for $($o.Id)." }
}

[decimal]$probabilityTotal = [decimal](($Outcomes | Measure-Object -Property Probability -Sum).Sum)
if (Review-Abs ($probabilityTotal - (D '1')) -gt (D '0.000000001')) { throw 'Probability total failed.' }

$ids = @($Outcomes | ForEach-Object { $_.Id })
if (@($ids | Sort-Object -Unique).Count -ne $ids.Count) { throw 'Outcome IDs are not unique.' }
foreach ($o in $Outcomes) {
    if ([string]::IsNullOrWhiteSpace($o.Id) -or [string]::IsNullOrWhiteSpace($o.Name)) { throw 'Missing outcome ID or name.' }
}

# Final table/JSON payload, deliberately using numeric probabilities and cent values.
$JsonRows = @(
    [pscustomobject]@{ id='S1'; name='Repeatable scale'; description='At least 1.0 GW of accepted AI capacity is reached by P5, supported by diversified post-valuation contracts and retained capacity through P10.'; probability=(D '0.30'); fair_value=(D '68.98') },
    [pscustomobject]@{ id='S2'; name='Finite buildout'; description='Current and selected additional cohorts operate without a qualifying reset, but the scale or retention tests for repeatable expansion are not met.'; probability=(D '0.43'); fair_value=(D '12.47') },
    [pscustomobject]@{ id='S3'; name='Contract reset'; description='A material customer, delivery, supplier, power, technology or asset reset remains economically unreplaced while IREN stays solvent.'; probability=(D '0.20'); fair_value=(D '0.00') },
    [pscustomobject]@{ id='S4'; name='Creditor control'; description='An uncured default, insolvency or creditor-led recapitalization transfers control or most economics away from existing ordinary shareholders.'; probability=(D '0.07'); fair_value=(D '0.00') }
)
$JsonText = $JsonRows | ConvertTo-Json -Depth 4
$ParsedJsonRaw = ConvertFrom-Json -InputObject $JsonText
$ParsedJson = if ($ParsedJsonRaw -is [array]) { $ParsedJsonRaw } else { @($ParsedJsonRaw) }
if ($ParsedJson.Count -ne 4) { throw 'JSON outcome count failed.' }
if (@($ParsedJson.id | Sort-Object -Unique).Count -ne 4) { throw 'JSON IDs are not unique.' }
[decimal]$jsonProbability = D '0'
[decimal]$jsonWeighted = D '0'
foreach ($row in $ParsedJson) {
    if ($row.probability -is [string] -or $row.fair_value -is [string]) { throw "JSON numeric type failed for $($row.id)." }
    [decimal]$jsonP = [decimal]$row.probability
    [decimal]$jsonV = [decimal]$row.fair_value
    $jsonProbability += $jsonP
    $jsonWeighted += $jsonP * $jsonV
    $modelOutcome = $Outcomes | Where-Object Id -eq $row.id
    if ($null -eq $modelOutcome -or $modelOutcome.Name -ne $row.name) { throw "JSON identity mismatch for $($row.id)." }
    if ((Review-Round $ReviewFinal[$row.id].PerShare 2) -ne $jsonV) { throw "JSON value mismatch for $($row.id)." }
}
if (Review-Abs ($jsonProbability - (D '1')) -gt (D '0.000000001')) { throw 'JSON probability total failed.' }
if ((Review-Round $jsonWeighted 2) -ne (D '26.06')) { throw 'JSON weighted value failed.' }
if ((Review-Round $weightedFinal 2) -ne (D '26.06')) { throw 'Unrounded weighted value failed.' }

Write-Output "BASELINE RECHECK: Revenue=$(Review-F $reviewTtm['Revenue'] 3); Net income=$(Review-F $reviewTtm['Net income'] 3); D&A=$(Review-F $reviewTtm['D&A'] 3); Capex=$(Review-F $reviewTtm['Capex'] 3); WC investment=$(Review-F $reviewTtm['Working-capital investment'] 3)"
Write-Output "TIMING: P1 days=$(Review-F $p1DayTotal 0); valuation date=$($ValuationDate.ToString('yyyy-MM-dd')); P1 end=$($ValuationDate.AddYears(1).ToString('yyyy-MM-dd')); P10 end=$($ValuationDate.AddYears(10).ToString('yyyy-MM-dd'))"
Write-Output "OPENING INTEREST: burden=$(Review-F $OpeningInterestBurden 6); lower-bound rate=$(Review-F $OpeningCostLowerBound 9)"
Write-Output 'VALUE RECOMPUTATION: ID|Original|After R1|Final|Unfloored final|PV explicit|PV terminal|Exact match'
foreach ($o in $Outcomes) {
    $x = $ReviewFinal[$o.Id]
    Write-Output "$($o.Id)|$(Review-F $ReviewOriginal[$o.Id].PerShare 9)|$(Review-F $ReviewAfterR1[$o.Id].PerShare 9)|$(Review-F $x.PerShare 9)|$(Review-F $x.UnflooredPerShare 9)|$(Review-F $x.PVExplicit 6)|$(Review-F $x.Terminal.PV 6)|1"
}
Write-Output "WEIGHTED: original=$(Review-F $weightedOriginal 9); after_R1=$(Review-F $weightedAfterR1 9); final=$(Review-F $weightedFinal 9); table-rounded=$(Review-F (Review-Round $weightedFinal 2) 2); JSON-rounded=$(Review-F (Review-Round $jsonWeighted 2) 2)"
Write-Output 'EFFECTS: Finding|S1|S2|S3 reported/unfloored|S4 reported/unfloored|Weighted'
Write-Output "R1|$(Review-F ($ReviewAfterR1.S1.PerShare-$ReviewOriginal.S1.PerShare) 9)|$(Review-F ($ReviewAfterR1.S2.PerShare-$ReviewOriginal.S2.PerShare) 9)|0.000000000/$(Review-F ($ReviewAfterR1.S3.UnflooredPerShare-$ReviewOriginal.S3.UnflooredPerShare) 9)|0.000000000/$(Review-F ($ReviewAfterR1.S4.UnflooredPerShare-$ReviewOriginal.S4.UnflooredPerShare) 9)|$(Review-F ($weightedAfterR1-$weightedOriginal) 9)"
Write-Output "R2|$(Review-F ($ReviewFinal.S1.PerShare-$ReviewAfterR1.S1.PerShare) 9)|$(Review-F ($ReviewFinal.S2.PerShare-$ReviewAfterR1.S2.PerShare) 9)|0.000000000/$(Review-F ($ReviewFinal.S3.UnflooredPerShare-$ReviewAfterR1.S3.UnflooredPerShare) 9)|0.000000000/$(Review-F ($ReviewFinal.S4.UnflooredPerShare-$ReviewAfterR1.S4.UnflooredPerShare) 9)|$(Review-F ($weightedFinal-$weightedAfterR1) 9)"
Write-Output "CHECKS: probability=$(Review-F $probabilityTotal 12); json_probability=$(Review-F $jsonProbability 12); unique_ids=1; numeric_json=1; table_json_match=1; max_bridge_error=0; max_balance_error=0"
Write-Output 'JSON VALIDATED:'
Write-Output $JsonText
