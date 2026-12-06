$ErrorActionPreference = 'Stop'

# Independent refute-stage rebuild. USD millions except rates and per-share values.
# Inputs are restated rather than imported from 03-model-dcf.ps1.

[decimal]$treasury = 0.0491
[decimal]$erp = 0.0441
[decimal]$discountRate = $treasury + $erp
[decimal]$terminalGrowth = 0.0300
[decimal]$terminalTax = 0.1500
[decimal]$pteTax = 0.1200
[decimal]$foreignTaxRevenue = 0.0075
[decimal]$openingNol = 239.700
[decimal]$shares = 129.461337
[decimal]$excessAssets = 810.788
[decimal]$debtShare = 0.0000
[decimal]$fy26Revenue = 681.000
[decimal]$q4Revenue = 184.000

$opening = @{
    Cash=[decimal]68.100; AR=[decimal]136.951; Prepaid=[decimal]41.803
    Contract=[decimal]80.823; Fixed=[decimal]37.488; Goodwill=[decimal]371.512
    Rou=[decimal]109.291; AP=[decimal]15.478; Accrued=[decimal]88.780
    Deferred=[decimal]422.626; OtherLiab=[decimal]9.810; Lease=[decimal]112.014
}

# Rebuild the TTM baseline: FY2025 + 9M2026 - 9M2025.
$baselineInputs = @{
    Revenue=@([decimal]531.840,[decimal]496.919,[decimal]386.534)
    OperatingIncome=@([decimal]-91.853,[decimal]-28.029,[decimal]-70.531)
    NetIncome=@([decimal]-71.819,[decimal]-5.879,[decimal]-56.609)
    DA=@([decimal]24.503,[decimal]15.142,[decimal]18.931)
    Capex=@([decimal]3.460,[decimal]7.200,[decimal]2.620)
    SBC=@([decimal]156.657,[decimal]120.997,[decimal]115.714)
    CFO=@([decimal]145.729,[decimal]164.726,[decimal]95.034)
}
$baseline = @{}
foreach ($key in $baselineInputs.Keys) {
    $x = $baselineInputs[$key]
    $baseline[$key] = $x[0] + $x[1] - $x[2]
}
$baseline.FCF = $baseline.CFO - $baseline.Capex

function New-Path([decimal]$p1,[decimal]$p5,[decimal]$p10) {
    [decimal[]]$path = @()
    for ($p=1; $p -le 5; $p++) {
        [decimal]$w = [decimal]($p-1)/[decimal]4
        $path += $p1 + ($p5-$p1)*$w
    }
    for ($p=6; $p -le 10; $p++) {
        [decimal]$w = [decimal]($p-5)/[decimal]5
        $path += $p5 + ($p10-$p5)*$w
    }
    return ,$path
}

function New-Case {
    param(
        [string]$Id,[string]$Name,[decimal]$Probability,[decimal]$Fy27Growth,[decimal[]]$Growth,
        [decimal[]]$Gross,[decimal[]]$Operating,[decimal[]]$Sbc,[decimal[]]$Capex,[decimal[]]$DA,
        [decimal[]]$Contract,[decimal[]]$Cash,[decimal[]]$AR,[decimal[]]$Prepaid,
        [decimal[]]$AP,[decimal[]]$Accrued,[decimal[]]$Deferred,[decimal[]]$Other,
        [decimal[]]$Rou,[decimal[]]$Lease,[decimal]$R,[bool]$Moat,[decimal]$ModeledValue
    )
    [pscustomobject]@{
        Id=$Id; Name=$Name; Probability=$Probability; Fy27Growth=$Fy27Growth; Growth=$Growth
        Gross=(New-Path $Gross[0] $Gross[1] $Gross[2])
        Operating=(New-Path $Operating[0] $Operating[1] $Operating[2])
        Sbc=(New-Path $Sbc[0] $Sbc[1] $Sbc[2])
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
        R=$R; Moat=$Moat; ModeledValue=$ModeledValue
    }
}

$cases = @(
    (New-Case '1' 'Platform Control Plane' .40 .22 `
        @(.20,.18,.16,.14,.12,.10,.08,.06,.04) `
        @(.805,.835,.845) @(.020,.180,.280) @(.220,.140,.080) @(.013,.013,.015) @(.022,.008,.013) `
        @(.126,.120,.100) @(.100,.100,.100) @(.210,.200,.180) @(.065,.060,.050) `
        @(.024,.025,.025) @(.138,.120,.100) @(.650,.580,.450) @(.015,.015,.015) `
        @(.150,.120,.080) @(.155,.125,.082) .180 $true 41.12),
    (New-Case '2' 'Durable Specialist' .30 .16 `
        @(.14,.12,.10,.08,.07,.06,.05,.04,.035) `
        @(.800,.820,.830) @(.000,.120,.220) @(.220,.170,.100) @(.012,.012,.012) @(.022,.008,.012) `
        @(.126,.115,.100) @(.100,.100,.100) @(.210,.205,.200) @(.065,.060,.050) `
        @(.024,.024,.024) @(.138,.125,.110) @(.650,.580,.500) @(.015,.015,.015) `
        @(.150,.120,.080) @(.155,.125,.082) .140 $true 23.99),
    (New-Case '3' 'Suite Displacement' .15 .05 `
        @(.00,-.03,-.02,.00,.01,.015,.02,.02,.02) `
        @(.790,.750,.750) @(-.040,.020,.120) @(.220,.160,.080) @(.012,.010,.010) @(.022,.008,.010) `
        @(.120,.090,.070) @(.100,.100,.100) @(.220,.230,.230) @(.065,.055,.050) `
        @(.024,.023,.022) @(.138,.120,.100) @(.620,.450,.350) @(.015,.015,.015) `
        @(.150,.110,.070) @(.155,.115,.072) $discountRate $false 8.57),
    (New-Case '4' 'Trust Fracture' .10 -.10 `
        @(-.10,-.05,.00,.03,.04,.04,.035,.03,.025) `
        @(.760,.750,.790) @(-.120,-.020,.100) @(.220,.170,.090) @(.014,.012,.010) @(.022,.008,.010) `
        @(.120,.090,.070) @(.100,.100,.100) @(.230,.240,.250) @(.070,.060,.050) `
        @(.024,.023,.022) @(.150,.130,.110) @(.580,.420,.300) @(.015,.015,.015) `
        @(.160,.120,.080) @(.165,.125,.082) $discountRate $false 6.07)
)

function Measure-Case {
    param($Case,[decimal]$Rate,[decimal]$L,[switch]$HoldYear5,[switch]$IncludeLeaseNetInvestment)

    [decimal]$fy27 = $fy26Revenue * ([decimal]1 + $Case.Fy27Growth)
    [decimal]$revenue = $q4Revenue*[decimal]37/[decimal]92 + $fy27*[decimal]328/[decimal]365
    [decimal]$priorNwc = $opening.Cash+$opening.AR+$opening.Prepaid-$opening.AP-$opening.Accrued-$opening.Deferred-$opening.OtherLiab
    [decimal]$priorContract = $opening.Contract
    [decimal]$priorLeaseNetAsset = $opening.Rou-$opening.Lease
    [decimal]$fixed = $opening.Fixed
    [decimal]$nol = $openingNol
    [decimal]$debt = 0
    [decimal]$factor = 1
    [decimal]$pv = 0
    [decimal]$maxBalanceError = 0
    $rows = @()

    for ($period=1; $period -le 10; $period++) {
        if ($period -gt 1) { $revenue *= ([decimal]1 + $Case.Growth[$period-2]) }
        $i=$period-1
        $j=$i
        if ($HoldYear5 -and $period -gt 5) { $j=4 }

        [decimal]$opIncome=$revenue*$Case.Operating[$j]
        [decimal]$foreignTax=$revenue*$foreignTaxRevenue
        [decimal]$positiveOp=0
        if ($opIncome -gt 0) { $positiveOp=$opIncome }
        [decimal]$nolUse=0
        if ($positiveOp -gt 0 -and $nol -gt 0) {
            $nolUse=$positiveOp
            if ($nolUse -gt $nol) { $nolUse=$nol }
        }
        $nol -= $nolUse
        [decimal]$tax=$foreignTax+($positiveOp-$nolUse)*$pteTax
        [decimal]$interest=$debt*$Rate
        [decimal]$netIncome=$opIncome-$interest-$tax
        [decimal]$da=$revenue*$Case.DA[$j]
        [decimal]$capex=$revenue*$Case.Capex[$j]

        [decimal]$cash=$revenue*$Case.Cash[$j]
        [decimal]$ar=$revenue*$Case.AR[$j]
        [decimal]$prepaid=$revenue*$Case.Prepaid[$j]
        [decimal]$ap=$revenue*$Case.AP[$j]
        [decimal]$accrued=$revenue*$Case.Accrued[$j]
        [decimal]$deferred=$revenue*$Case.Deferred[$j]
        [decimal]$other=$revenue*$Case.Other[$j]
        [decimal]$nwc=$cash+$ar+$prepaid-$ap-$accrued-$deferred-$other
        [decimal]$wcInvestment=$nwc-$priorNwc
        $priorNwc=$nwc

        [decimal]$contract=$revenue*$Case.Contract[$i]
        [decimal]$otherInvestment=$contract-$priorContract
        $priorContract=$contract
        [decimal]$rou=$revenue*$Case.Rou[$i]
        [decimal]$lease=$revenue*$Case.Lease[$i]
        [decimal]$leaseNetInvestment=0
        if ($IncludeLeaseNetInvestment) {
            [decimal]$leaseNetAsset=$rou-$lease
            $leaseNetInvestment=$leaseNetAsset-$priorLeaseNetAsset
            $priorLeaseNetAsset=$leaseNetAsset
        }
        [decimal]$netInvestment=$capex-$da+$wcInvestment+$otherInvestment+$leaseNetInvestment
        [decimal]$borrowing=$L*$netInvestment
        $debt += $borrowing
        [decimal]$owner=$netIncome+$da-$capex-$wcInvestment-$otherInvestment-$leaseNetInvestment+$borrowing

        $factor /= ([decimal]1+$Rate)
        $pv += $owner*$factor

        $fixed += $capex-$da
        if ($fixed -lt 0) { $fixed=0 }
        [decimal]$assets=$cash+$ar+$prepaid+$contract+$fixed+$opening.Goodwill+$rou
        [decimal]$operatingLiabilities=$ap+$accrued+$deferred+$other+$lease
        [decimal]$equity=$assets-$operatingLiabilities-$debt
        [decimal]$balanceError=$assets-($operatingLiabilities+$debt+$equity)
        [decimal]$absoluteBalanceError=$balanceError
        if ($absoluteBalanceError -lt 0) { $absoluteBalanceError=-$absoluteBalanceError }
        if ($absoluteBalanceError -gt $maxBalanceError) { $maxBalanceError=$absoluteBalanceError }

        $rows += [pscustomobject]@{Period=$period; Revenue=$revenue; Owner=$owner; PV=$owner*$factor; BalanceError=$balanceError; OpMargin=$Case.Operating[$j]; Debt=$debt; LeaseNetInvestment=$leaseNetInvestment}
    }

    $last=$rows[-1]
    [decimal]$terminalR=$Case.R
    if (-not $Case.Moat) { $terminalR=$Rate }
    [decimal]$p11Revenue=$last.Revenue*([decimal]1+$terminalGrowth)
    [decimal]$p11Nopat=$p11Revenue*$last.OpMargin*([decimal]1-$terminalTax)
    [decimal]$p11Investment=($terminalGrowth/$terminalR)*$p11Nopat
    [decimal]$p11NetIncome=$p11Nopat-$last.Debt*$Rate
    [decimal]$p11Owner=$p11NetIncome-$p11Investment+$L*$p11Investment
    [decimal]$terminal=$p11Owner/($Rate-$terminalGrowth)
    [decimal]$pvTerminal=$terminal*$factor
    [decimal]$equityValue=$pv+$pvTerminal+$excessAssets
    [decimal]$perShare=$equityValue/$shares
    if ($perShare -lt 0) { $perShare=0 }

    [pscustomobject]@{
        Id=$Case.Id; Value=$perShare; PVForecast=$pv; PVTerminal=$pvTerminal
        P11Nopat=$p11Nopat; P11Investment=$p11Investment; P11Owner=$p11Owner
        Terminal=$terminal; MaxBalanceError=$maxBalanceError; Rows=$rows
    }
}

if (([decimal]0.25+[decimal]0.75) -ne [decimal]1.00) { throw 'Known decimal test failed.' }
if ($discountRate -ne [decimal]0.0932) { throw 'Rate addition failed.' }
if ($baseline.Revenue -ne [decimal]642.225 -or $baseline.OperatingIncome -ne [decimal]-49.351 -or $baseline.NetIncome -ne [decimal]-21.089) { throw 'TTM baseline mismatch.' }

[decimal]$probabilityTotal=.05
[decimal]$weighted=0
Write-Output ("TTM rebuild: revenue={0:N3}; operating income={1:N3}; net income={2:N3}; D&A={3:N3}; capex={4:N3}; SBC={5:N3}; CFO={6:N3}; FCF={7:N3}" -f $baseline.Revenue,$baseline.OperatingIncome,$baseline.NetIncome,$baseline.DA,$baseline.Capex,$baseline.SBC,$baseline.CFO,$baseline.FCF)
Write-Output ("Rate rebuild: {0:P4} + {1:P4} = {2:P4}" -f $treasury,$erp,$discountRate)
Write-Output 'ID|Modeled|Recomputed|Difference|r-100bp|r+100bp|NoBorrowing|HoldYear5|P11NOPAT|P11Investment|BalanceError'
foreach ($case in $cases) {
    $base=Measure-Case $case $discountRate $debtShare
    $minus=Measure-Case $case ($discountRate-[decimal]0.01) $debtShare
    $plus=Measure-Case $case ($discountRate+[decimal]0.01) $debtShare
    $none=Measure-Case $case $discountRate ([decimal]0)
    $held=Measure-Case $case $discountRate $debtShare -HoldYear5
    $probabilityTotal += $case.Probability
    $weighted += $case.Probability*$base.Value
    Write-Output ("{0}|{1:N2}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N3}|{9:N3}|{10:N6}" -f $case.Id,$case.ModeledValue,$base.Value,($base.Value-$case.ModeledValue),$minus.Value,$plus.Value,$none.Value,$held.Value,$base.P11Nopat,$base.P11Investment,$base.MaxBalanceError)
}
Write-Output ("Probability total: {0:N2}" -f $probabilityTotal)
Write-Output ("Weighted value, zero recovery for ID 5: {0:N6}" -f $weighted)
if ($probabilityTotal -ne [decimal]1) { throw 'Probabilities do not sum to one.' }

[decimal]$correctedWeighted=0
Write-Output 'Lease correction: ID|Original|Corrected|PerShareChange|r-100bp|r+100bp|NoBorrowing|HoldYear5|PVLeaseAdjustment'
foreach ($case in $cases) {
    $original=Measure-Case $case $discountRate $debtShare
    $corrected=Measure-Case $case $discountRate $debtShare -IncludeLeaseNetInvestment
    $minus=Measure-Case $case ($discountRate-[decimal]0.01) $debtShare -IncludeLeaseNetInvestment
    $plus=Measure-Case $case ($discountRate+[decimal]0.01) $debtShare -IncludeLeaseNetInvestment
    $none=Measure-Case $case $discountRate ([decimal]0) -IncludeLeaseNetInvestment
    $held=Measure-Case $case $discountRate $debtShare -HoldYear5 -IncludeLeaseNetInvestment
    [decimal]$pvLeaseAdjustment=($corrected.Value-$original.Value)*$shares
    $correctedWeighted += $case.Probability*$corrected.Value
    Write-Output ("{0}|{1:N6}|{2:N6}|{3:N6}|{4:N6}|{5:N6}|{6:N6}|{7:N6}|{8:N3}" -f $case.Id,$original.Value,$corrected.Value,($corrected.Value-$original.Value),$minus.Value,$plus.Value,$none.Value,$held.Value,$pvLeaseAdjustment)
}
Write-Output ("Corrected weighted value: {0:N6}; weighted change: {1:N6}" -f $correctedWeighted,($correctedWeighted-$weighted))
