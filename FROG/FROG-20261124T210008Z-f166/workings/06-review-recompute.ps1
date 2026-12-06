$ErrorActionPreference = 'Stop'

# Independent review-stage rebuild. USD millions except rates and per-share values.
# Inputs are restated; no prior-stage calculation script is imported.

# -----------------------------
# Common inputs
# -----------------------------
[decimal]$treasury = 0.0491
[decimal]$erp = 0.0441
[decimal]$r = $treasury + $erp
[decimal]$g = 0.0300
[decimal]$terminalTax = 0.1500
[decimal]$pteTax = 0.1200
[decimal]$foreignTaxRevenue = 0.0075
[decimal]$openingNol = 239.700
[decimal]$shares = 129.461337
[decimal]$excessAssets = 810.788
[decimal]$fy2026Revenue = 681.000
[decimal]$q4Revenue = 184.000

$opening = @{
    Cash=[decimal]68.100; AR=[decimal]136.951; Prepaid=[decimal]41.803
    Contract=[decimal]80.823; Rou=[decimal]109.291
    AP=[decimal]15.478; Accrued=[decimal]88.780; Deferred=[decimal]422.626
    OtherLiability=[decimal]9.810; Lease=[decimal]112.014
}

# Source cross-check for the applied lease finding.
[decimal]$fy2025Rou = 12.063
[decimal]$fy2025Lease = 12.456
[decimal]$nineMonthNoncashLeaseExpense = 7.409
[decimal]$nineMonthLeaseLiabilityReduction = 5.063

[decimal[]]$probabilities = @(.40,.30,.15,.10,.05)
[decimal[]]$reportedValues = @(41.134208,23.999226,8.568237,6.069048,0)
[decimal[]]$printedValues = @(41.13,24.00,8.57,6.07,0.00)
$names = @('Platform Control Plane','Durable Specialist','Suite Displacement','Trust Fracture','Capital Reset')

if (([decimal]0.25+[decimal]0.75) -ne [decimal]1.00) { throw 'Known decimal test failed.' }
if ($r -ne [decimal]0.0932) { throw 'Discount-rate addition failed.' }

function New-Path([decimal]$p1,[decimal]$p5,[decimal]$p10) {
    [decimal[]]$path = @()
    for ($period=1; $period -le 5; $period++) {
        [decimal]$weight = [decimal]($period-1)/[decimal]4
        $path += $p1+($p5-$p1)*$weight
    }
    for ($period=6; $period -le 10; $period++) {
        [decimal]$weight = [decimal]($period-5)/[decimal]5
        $path += $p5+($p10-$p5)*$weight
    }
    return ,$path
}

function New-ReviewCase {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,[decimal]$Fy2027Growth,[decimal[]]$Growth,
        [decimal[]]$Operating,[decimal[]]$Capex,[decimal[]]$DA,[decimal[]]$Contract,
        [decimal[]]$Cash,[decimal[]]$AR,[decimal[]]$Prepaid,[decimal[]]$AP,[decimal[]]$Accrued,
        [decimal[]]$Deferred,[decimal[]]$Other,[decimal[]]$Rou,[decimal[]]$Lease,
        [decimal]$ReturnOnNewCapital,[bool]$Moat
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Fy2027Growth=$Fy2027Growth; Growth=$Growth
        Operating=(New-Path $Operating[0] $Operating[1] $Operating[2])
        Capex=(New-Path $Capex[0] $Capex[1] $Capex[2])
        DA=(New-Path $DA[0] $DA[1] $DA[2])
        Contract=(New-Path $Contract[0] $Contract[1] $Contract[2])
        Cash=(New-Path $Cash[0] $Cash[1] $Cash[2])
        AR=(New-Path $AR[0] $AR[1] $AR[2])
        Prepaid=(New-Path $Prepaid[0] $Prepaid[1] $Prepaid[2])
        AP=(New-Path $AP[0] $AP[1] $AP[2])
        Accrued=(New-Path $Accrued[0] $Accrued[1] $Accrued[2])
        Deferred=(New-Path $Deferred[0] $Deferred[1] $Deferred[2])
        Other=(New-Path $Other[0] $Other[1] $Other[2])
        Rou=(New-Path $Rou[0] $Rou[1] $Rou[2])
        Lease=(New-Path $Lease[0] $Lease[1] $Lease[2])
        R=$ReturnOnNewCapital; Moat=$Moat
    }
}

$cases = @(
    (New-ReviewCase '1' 'Platform Control Plane' .40 .22 `
        @(.20,.18,.16,.14,.12,.10,.08,.06,.04) `
        @(.020,.180,.280) @(.013,.013,.015) @(.022,.008,.013) @(.126,.120,.100) `
        @(.100,.100,.100) @(.210,.200,.180) @(.065,.060,.050) @(.024,.025,.025) `
        @(.138,.120,.100) @(.650,.580,.450) @(.015,.015,.015) @(.150,.120,.080) `
        @(.155,.125,.082) .180 $true),
    (New-ReviewCase '2' 'Durable Specialist' .30 .16 `
        @(.14,.12,.10,.08,.07,.06,.05,.04,.035) `
        @(.000,.120,.220) @(.012,.012,.012) @(.022,.008,.012) @(.126,.115,.100) `
        @(.100,.100,.100) @(.210,.205,.200) @(.065,.060,.050) @(.024,.024,.024) `
        @(.138,.125,.110) @(.650,.580,.500) @(.015,.015,.015) @(.150,.120,.080) `
        @(.155,.125,.082) .140 $true),
    (New-ReviewCase '3' 'Suite Displacement' .15 .05 `
        @(.00,-.03,-.02,.00,.01,.015,.02,.02,.02) `
        @(-.040,.020,.120) @(.012,.010,.010) @(.022,.008,.010) @(.120,.090,.070) `
        @(.100,.100,.100) @(.220,.230,.230) @(.065,.055,.050) @(.024,.023,.022) `
        @(.138,.120,.100) @(.620,.450,.350) @(.015,.015,.015) @(.150,.110,.070) `
        @(.155,.115,.072) $r $false),
    (New-ReviewCase '4' 'Trust Fracture' .10 -.10 `
        @(-.10,-.05,.00,.03,.04,.04,.035,.03,.025) `
        @(-.120,-.020,.100) @(.014,.012,.010) @(.022,.008,.010) @(.120,.090,.070) `
        @(.100,.100,.100) @(.230,.240,.250) @(.070,.060,.050) @(.024,.023,.022) `
        @(.150,.130,.110) @(.580,.420,.300) @(.015,.015,.015) @(.160,.120,.080) `
        @(.165,.125,.082) $r $false)
)

function Invoke-ReviewCase($Case,[bool]$IncludeLeaseCorrection=$true) {
    [decimal]$fy2027 = $fy2026Revenue*([decimal]1+$Case.Fy2027Growth)
    [decimal]$revenue = $q4Revenue*[decimal]37/[decimal]92+$fy2027*[decimal]328/[decimal]365
    [decimal]$priorNwc = $opening.Cash+$opening.AR+$opening.Prepaid-$opening.AP-$opening.Accrued-$opening.Deferred-$opening.OtherLiability
    [decimal]$priorContract = $opening.Contract
    [decimal]$priorNetLeaseAsset = $opening.Rou-$opening.Lease
    [decimal]$nol = $openingNol
    [decimal]$factor = 1
    [decimal]$pvForecast = 0
    $rows = @()

    for ($period=1; $period -le 10; $period++) {
        if ($period -gt 1) { $revenue *= ([decimal]1+$Case.Growth[$period-2]) }
        $i=$period-1
        [decimal]$operatingIncome = $revenue*$Case.Operating[$i]
        [decimal]$positiveOperatingIncome = 0
        if ($operatingIncome -gt 0) { $positiveOperatingIncome=$operatingIncome }
        [decimal]$nolUsed = 0
        if ($positiveOperatingIncome -gt 0 -and $nol -gt 0) {
            $nolUsed=$positiveOperatingIncome
            if ($nolUsed -gt $nol) { $nolUsed=$nol }
        }
        $nol -= $nolUsed
        [decimal]$tax = $revenue*$foreignTaxRevenue+($positiveOperatingIncome-$nolUsed)*$pteTax
        [decimal]$netIncome = $operatingIncome-$tax
        [decimal]$da = $revenue*$Case.DA[$i]
        [decimal]$capex = $revenue*$Case.Capex[$i]

        [decimal]$nwc = $revenue*($Case.Cash[$i]+$Case.AR[$i]+$Case.Prepaid[$i]-$Case.AP[$i]-$Case.Accrued[$i]-$Case.Deferred[$i]-$Case.Other[$i])
        [decimal]$wcInvestment = $nwc-$priorNwc
        $priorNwc=$nwc
        [decimal]$contract = $revenue*$Case.Contract[$i]
        [decimal]$contractInvestment = $contract-$priorContract
        $priorContract=$contract
        [decimal]$netLeaseAsset = $revenue*($Case.Rou[$i]-$Case.Lease[$i])
        [decimal]$leaseInvestment = 0
        if ($IncludeLeaseCorrection) { $leaseInvestment=$netLeaseAsset-$priorNetLeaseAsset }
        $priorNetLeaseAsset=$netLeaseAsset

        [decimal]$ownerCashFlow = $netIncome+$da-$capex-$wcInvestment-$contractInvestment-$leaseInvestment
        $factor /= ([decimal]1+$r)
        [decimal]$pv = $ownerCashFlow*$factor
        $pvForecast += $pv
        $rows += [pscustomobject]@{
            Period=$period; Revenue=$revenue; OperatingIncome=$operatingIncome; NetIncome=$netIncome
            DA=$da; Capex=$capex; WorkingCapitalInvestment=$wcInvestment
            ContractInvestment=$contractInvestment; LeaseInvestment=$leaseInvestment
            OwnerCashFlow=$ownerCashFlow; DiscountFactor=$factor; PresentValue=$pv
            OperatingMargin=$Case.Operating[$i]
        }
    }

    $last=$rows[-1]
    [decimal]$terminalR=$Case.R
    if (-not $Case.Moat) { $terminalR=$r }
    [decimal]$p11Revenue=$last.Revenue*([decimal]1+$g)
    [decimal]$p11Nopat=$p11Revenue*$last.OperatingMargin*([decimal]1-$terminalTax)
    [decimal]$p11Investment=($g/$terminalR)*$p11Nopat
    [decimal]$p11OwnerCashFlow=$p11Nopat-$p11Investment
    [decimal]$terminalValue=$p11OwnerCashFlow/($r-$g)
    [decimal]$pvTerminal=$terminalValue*$factor
    [decimal]$perShare=($pvForecast+$pvTerminal+$excessAssets)/$shares
    if ($perShare -lt 0) { $perShare=0 }

    [pscustomobject]@{
        Id=$Case.Id; Name=$Case.Name; Probability=$Case.Probability; Rows=$rows
        PVForecast=$pvForecast; P11Nopat=$p11Nopat; P11Investment=$p11Investment
        P11OwnerCashFlow=$p11OwnerCashFlow; TerminalValue=$terminalValue
        PVTerminal=$pvTerminal; PerShare=$perShare
    }
}

# Recompute all outcomes affected by the applied refute finding.
$results=@()
foreach ($case in $cases) { $results += Invoke-ReviewCase $case }
$uncorrectedResults=@()
foreach ($case in $cases) { $uncorrectedResults += Invoke-ReviewCase $case $false }

# Final-table checks.
[decimal]$probabilityTotal=($probabilities | Measure-Object -Sum).Sum
[decimal]$probabilityDifference=$probabilityTotal-[decimal]1
if ($probabilityDifference -lt 0) { $probabilityDifference=-$probabilityDifference }
if ($probabilityDifference -gt [decimal]0.000000001) { throw 'Probability tolerance check failed.' }
foreach ($probability in $probabilities) {
    [decimal]$steps=$probability/[decimal]0.05
    if ($steps -ne [decimal]::Truncate($steps)) { throw "Probability $probability is not on a 0.05 step." }
}
if ($names.Count -ne 5 -or $probabilities.Count -ne 5 -or $printedValues.Count -ne 5) { throw 'Outcome completeness check failed.' }

[decimal]$weightedExact=0
[decimal]$weightedPrinted=0
[decimal]$weightedRecomputed=0
[decimal]$weightedWithoutLeaseCorrection=0
for ($i=0; $i -lt 5; $i++) {
    $weightedExact += $probabilities[$i]*$reportedValues[$i]
    $weightedPrinted += $probabilities[$i]*$printedValues[$i]
    if ($i -lt 4) {
        $weightedRecomputed += $probabilities[$i]*$results[$i].PerShare
        $weightedWithoutLeaseCorrection += $probabilities[$i]*$uncorrectedResults[$i].PerShare
    }
}
[decimal]$weightedExactRounded=[decimal]::Round($weightedExact,2,[System.MidpointRounding]::AwayFromZero)
[decimal]$weightedPrintedRounded=[decimal]::Round($weightedPrinted,2,[System.MidpointRounding]::AwayFromZero)

# The final JSON must contain exactly name, probability, and fair_value.
$jsonText = @'
[
  {"name": "Platform Control Plane", "probability": 0.40, "fair_value": 41.13},
  {"name": "Durable Specialist", "probability": 0.30, "fair_value": 24.00},
  {"name": "Suite Displacement", "probability": 0.15, "fair_value": 8.57},
  {"name": "Trust Fracture", "probability": 0.10, "fair_value": 6.07},
  {"name": "Capital Reset", "probability": 0.05, "fair_value": 0.00}
]
'@
$parsed=$jsonText | ConvertFrom-Json
if ($parsed.Count -ne 5) { throw 'JSON outcome count mismatch.' }
for ($i=0; $i -lt $parsed.Count; $i++) {
    $properties=@($parsed[$i].PSObject.Properties.Name | Sort-Object)
    if (($properties -join ',') -ne 'fair_value,name,probability') { throw "JSON fields mismatch for row $i." }
    if ($parsed[$i].name -ne $names[$i] -or [decimal]$parsed[$i].probability -ne $probabilities[$i] -or [decimal]$parsed[$i].fair_value -ne $printedValues[$i]) {
        throw "JSON value mismatch for row $i."
    }
}

[decimal]$openingNetLeaseAsset=$fy2025Rou-$fy2025Lease
[decimal]$latestNetLeaseAsset=$opening.Rou-$opening.Lease
[decimal]$balanceSheetLeaseChange=$latestNetLeaseAsset-$openingNetLeaseAsset
[decimal]$cashFlowLeaseAdjustment=$nineMonthNoncashLeaseExpense-$nineMonthLeaseLiabilityReduction

Write-Output 'Known decimal check: PASS'
Write-Output ("Lease source check: opening net asset={0:N3}; latest net asset={1:N3}; change={2:N3}; cash-flow reconciliation={3:N3}; difference={4:N3}" -f $openingNetLeaseAsset,$latestNetLeaseAsset,$balanceSheetLeaseChange,$cashFlowLeaseAdjustment,($cashFlowLeaseAdjustment+$balanceSheetLeaseChange))
Write-Output 'ID|EarlierValue|ReviewValue|Difference|PVExplicit|P11NOPAT|P11Investment|P11OwnerCF|TerminalValue|PVTerminal|P1DF|P10DF'
for ($i=0; $i -lt $results.Count; $i++) {
    $result=$results[$i]
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N3}|{5:N3}|{6:N3}|{7:N3}|{8:N3}|{9:N3}|{10:N6}|{11:N6}" -f `
        $result.Id,$reportedValues[$i],$result.PerShare,($result.PerShare-$reportedValues[$i]),$result.PVForecast,` 
        $result.P11Nopat,$result.P11Investment,$result.P11OwnerCashFlow,$result.TerminalValue,$result.PVTerminal,` 
        $result.Rows[0].DiscountFactor,$result.Rows[9].DiscountFactor)
}
Write-Output ("Probability total={0:N10}; step check=PASS; completeness=PASS; JSON parse/schema/match=PASS" -f $probabilityTotal)
Write-Output ("Applied lease finding: weighted before={0:N9}; after={1:N9}; effect={2:N9}" -f $weightedWithoutLeaseCorrection,$weightedRecomputed,($weightedRecomputed-$weightedWithoutLeaseCorrection))
Write-Output ("Weighted from exact values={0:N6}; rounded={1:N2}" -f $weightedExact,$weightedExactRounded)
Write-Output ("Weighted from printed values={0:N6}; rounded={1:N2}" -f $weightedPrinted,$weightedPrintedRounded)
