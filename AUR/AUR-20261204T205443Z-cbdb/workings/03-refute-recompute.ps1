param([switch]$WriteSchedules)
$ErrorActionPreference = 'Stop'
$culture = [System.Globalization.CultureInfo]::InvariantCulture
[decimal]$yield10 = '0.0508'
[decimal]$erp = '0.0462'
[decimal]$growth = '0.03'
[decimal]$fed = '0.21'
[decimal]$state = '0.03'
[decimal]$federalOffset = '0.80'
[decimal]$stateOffset = '0.55'
[decimal]$minimumCash = 75
[decimal]$shares = [decimal]'2020.447857' + 109 + 77 + 5
[decimal]$optionCash = [decimal]77 * [decimal]'2.26'
[decimal]$federalNolStart = 2688 + 850
[decimal]$stateNolStart = [decimal](3142 + 700) * $stateOffset
[decimal]$federalCreditStart = [decimal]248 * [decimal]'.65'
[decimal]$stateCreditStart = [decimal]63 * [decimal]'.50'
[decimal]$elapsedQuarter = [decimal]65 / [decimal]92
[decimal]$cashAtDate = [decimal](141 + 893) - [decimal]250 * $elapsedQuarter
[decimal]$excess = $cashAtDate - $minimumCash
[decimal]$bookVehicleStart = 90 + ([decimal]65 * [decimal]'.80' - [decimal]7 * [decimal]'.50') * $elapsedQuarter
[decimal]$bookSharedStart = 99 + ([decimal]65 * [decimal]'.20' - [decimal]7 * [decimal]'.50') * $elapsedQuarter
[decimal]$acquiredStart = 617
[decimal]$openingTrade = 31 - 100
[decimal]$openingEquity = $minimumCash + $bookVehicleStart + $bookSharedStart + $acquiredStart + $openingTrade + (81 - 80) + (55 - 8)
$probabilities = [ordered]@{A=[decimal]'.20';B=[decimal]'.40';C=[decimal]'.20';D=[decimal]'.20'}
$caseParts = @{
    A = @{ Last=20; Fade=14; Fixed=20; Build=[decimal]'.18'; Maintain=[decimal]'.012' }
    B = @{ Last=20; Fade=14; Fixed=18; Build=[decimal]'.16'; Maintain=[decimal]'.015' }
    C = @{ Last=10; Fade=6; Fixed=12; Build=[decimal]'.12'; Maintain=[decimal]'.024' }
}
$reportedValue = @{A=[decimal]'4.3752344423920178191976281388';B=[decimal]0;C=[decimal]0;D=[decimal]0}
$reportedSensitivity = @{
    A=@([decimal]'5.4149795698283590637473395218',[decimal]'3.5527904104401531433262267397',[decimal]'4.3752344423920178191976281388',[decimal]'6.8104439771874347666086401937')
    B=@(0,0,0,0); C=@(0,0,0,0); D=@(0,0,0,0)
}
$researchSize = @{A=@([decimal]3110.4,[decimal]11271);B=@([decimal]777.6,[decimal]3250.8);C=@([decimal]179.245,[decimal]588.875)}
$driverText = Get-Content -LiteralPath (Join-Path $PSScriptRoot '02-model-dcf.ps1') -Raw
$driverColumns = 'P,Units,Mile,TShare,TPrice,DPrice,Hardware,Service,Transport,Delivery,Engineering,Admin,Sbc,OwnedFactor'.Split(',')
$anchors = @{}
foreach ($match in [regex]::Matches($driverText, "(?ms)^([ABC]) = @'\r?\n(.*?)\r?\n'@")) {
    $key = $match.Groups[1].Value
    $anchors[$key] = @($match.Groups[2].Value | ConvertFrom-Csv -Header $driverColumns)
}
if ([decimal]100/[decimal]'1.25' -ne [decimal]80 -or $anchors.Count -ne 3) { throw 'Known calculation or driver extraction failed' }

function Build-Cashflows([string]$id, [decimal]$rate, [bool]$freeze) {
    if ($id -eq 'D') {
        $leftover = [Math]::Max([decimal]0,$cashAtDate-780) + (65 + 20 + 10) - (65 + 45 + 90)
        $value = $leftover / ((1 + $rate) * (1 + $rate))
        return [pscustomobject]@{ ID=$id; Unfloored=$value; Value=0; Strike=0; TaxShield=0; CorrectedUnfloored=$value; Corrected=0; Rows=@(); Tail=@() }
    }
    $cfg = $caseParts[$id]
    $plan = $anchors[$id]
    $entries = @(
        for ($p=1; $p -le $cfg.Last; $p++) {
            $earlier = @($plan | Where-Object { [int]$_.P -le $p })[-1]
            $later = @($plan | Where-Object { [int]$_.P -ge $p })[0]
            $row = @{}
            foreach ($c in $driverColumns) {
                if ($earlier.P -eq $later.P) { $row[$c] = [decimal]$earlier.$c }
                else {
                    $fraction = [decimal]($p - [int]$earlier.P) / [decimal]([int]$later.P - [int]$earlier.P)
                    $row[$c] = [decimal]$earlier.$c * (1 - $fraction) + [decimal]$later.$c * $fraction
                }
            }
            $full = [decimal]1
            $stub = [decimal]0
            if ($p -eq 1) { $full = [decimal]338 / 365; $stub = [decimal]27 / 92 }
            $util = [decimal]1
            $line = [decimal]1
            if ($p -in 7,9,15,17) { $util = [decimal]'.93'; $line = [decimal]'.935' }
            if ($p -in 8,16) { $util = [decimal]'.865'; $line = [decimal]'.8694' }
            if (($id -eq 'C' -and $p -ge 9) -or $p -ge 19) { $util = [decimal]'.981'; $line = $util }
            $plannedMiles = $row.Units * $row.Mile * $full / [decimal]1000000
            $tMiles = $plannedMiles * $util * $row.TShare
            $dMiles = $plannedMiles * $util * (1 - $row.TShare)
            $priceD = $row.DPrice
            if ($id -eq 'A' -and $p -gt 5) {
                $priceD *= 1 - [decimal]'.04' * [Math]::Min([decimal]1,[decimal]($p-5)/5)
            }
            $priceT = $row.TPrice * $line + [decimal]'.48' * (1-$line)
            $salesT = $tMiles * [decimal]'.84' * $priceT + 3 * $stub
            $salesD = $dMiles * $priceD
            $costT = $tMiles * ([decimal]'1.27'+$row.Transport)
            $hardware = $dMiles * ([decimal]'.19'+$row.Hardware)
            $service = $dMiles * ([decimal]'.12'+$row.Service)
            $cashDirect = $costT+$hardware+$service+$row.Delivery*$full+7*$stub
            $engineering = $row.Engineering*$full+164*$stub
            $admin = $row.Admin*$full+38*$stub
            $sbc = $row.Sbc*$full+55*$stub
            $sales = $salesT+$salesD
            $tradeA = ($sales*35 + ($costT+$hardware)*18)/365
            $tradeL = ($cashDirect+$engineering+$admin)*32/365
            [pscustomobject]@{
                P=$p; Trucks=$row.Units; TMiles=$tMiles; DMiles=$dMiles; TFee=$priceT; DFee=$priceD
                TRev=$salesT; DRev=$salesD; Rev=$sales; TCost=$costT; DHardware=$hardware; DSupport=$service
                Direct=$cashDirect; RD=$engineering; SGA=$admin; SBC=$sbc
                Owned=$row.Units*$row.TShare*$row.OwnedFactor; Capacity=$plannedMiles
                Full=$full; Stub=$stub; TradeA=$tradeA; TradeL=$tradeL
            }
        }
    )
    $amortRevenue = [decimal]0
    foreach ($entry in $entries) {
        if ($entry.P -le 9) { $amortRevenue += $entry.Rev }
    }
    [decimal]$vehicle = $bookVehicleStart
    [decimal]$plant = $bookSharedStart
    [decimal]$technology = $acquiredStart
    [decimal]$nwcStart = $openingTrade
    [decimal]$cashStart = $minimumCash
    [decimal]$equityStart = $openingEquity
    [decimal]$fNol = $federalNolStart
    [decimal]$sNol = $stateNolStart
    [decimal]$fCredit = $federalCreditStart
    [decimal]$sCredit = $stateCreditStart
    [decimal]$leaseNet = 1
    [decimal]$priorOwned = 130
    [decimal]$priorMiles = 15
    [decimal]$accumulated = 1
    [decimal]$cashPV = 0
    [decimal]$undiscounted = 0
    [decimal]$peakFunding = 0
    $fixed = $null
    $independentRows = @(
        foreach ($x in $entries) {
            $p = $x.P
            $truckUnit = [decimal]'.235' * (1 + [decimal]'.018'*($p-1))
            if ($id -eq 'C' -and $p -ge 5) { $truckUnit *= [decimal]'.90' }
            $buy = $truckUnit * ([Math]::Max([decimal]0,$x.Owned-$priorOwned)+$priorOwned/7) + 52*$x.Stub
            $infra = $cfg.Fixed*$x.Full + $cfg.Build*[Math]::Max([decimal]0,$x.Capacity-$priorMiles) + $cfg.Maintain*$x.Capacity + 13*$x.Stub
            $vd = [decimal]'.24'*($vehicle+$buy/2)*$x.Full+[decimal]'3.5'*$x.Stub
            $pd = [decimal]'.23'*($plant+$infra/2)*$x.Full+[decimal]'3.5'*$x.Stub
            [decimal]$amort = 0
            if ($p -lt 9) { $amort = $acquiredStart * $x.Rev / $amortRevenue }
            if ($p -eq 9) { $amort = $technology }
            $capex = $buy + $infra
            $da = $vd+$pd+$amort
            $ebit = $x.Rev-$x.Direct-$x.RD-$x.SGA-$x.SBC-$da
            $a = $x.TradeA
            $l = $x.TradeL
            if ($p -eq $cfg.Fade) { $fixed = @(
                ($ebit/$x.Rev)
                ($capex/$x.Rev)
                ($da/$x.Rev)
                ($a/$x.Rev)
                ($l/$x.Rev)
            ) }
            if ($freeze -and $p -gt $cfg.Fade) {
                $ebit = $fixed[0]*$x.Rev
                $capex = $fixed[1]*$x.Rev
                $da = $fixed[2]*$x.Rev
                $amort = [Math]::Min($da,$amort)
                $buy = 0; $infra = $capex; $vd = 0; $pd = $da-$amort
                $a = $fixed[3]*$x.Rev
                $l = $fixed[4]*$x.Rev
            }
            $taxable = $ebit + $amort
            if ($p -ge 11) { $fCredit = 0 }
            if ($p -ge 6) { $sCredit = 0 }
            if ($taxable -gt 0) {
                $lossF = [Math]::Min($fNol,$taxable*$federalOffset)
                $lossS = [Math]::Min($sNol,$taxable*$stateOffset)
                $fNol -= $lossF
                $sNol -= $lossS
                $grossF = ($taxable-$lossF)*$fed
                $grossS = ($taxable-$lossS)*$state
                $useF = [Math]::Min($fCredit,$grossF*[decimal]'.75')
                $useS = [Math]::Min($sCredit,$grossS*$stateOffset)
                $fCredit -= $useF
                $sCredit -= $useS
                $tax = $grossF+$grossS-$useF-$useS
            } else {
                $fNol -= $taxable
                $sNol -= $taxable*$stateOffset
                $tax = [decimal]0
            }
            $income = $ebit-$tax
            $nwcEnd = $a-$l
            $dWC = $nwcEnd-$nwcStart
            $cashEnd = [Math]::Max($minimumCash,$x.Rev*[decimal]'.01')
            $leaseRunoff = [Math]::Min($leaseNet,[decimal]'.20')
            $leaseNet -= $leaseRunoff
            $otherInvest = $cashEnd-$cashStart-$leaseRunoff
            $owner = $income+$da-$capex-$dWC-$otherInvest
            $vehicle += $buy-$vd
            $plant += $infra-$pd
            $technology -= $amort
            $assets = $cashEnd + $a + $vehicle + $plant + $technology + (80+$leaseNet) + 55
            $liab = $l + 80 + 8
            $equityEnd = $equityStart + $income-$owner
            if ([Math]::Abs($assets-$liab-$equityEnd) -gt [decimal]'.000000001') { throw "Balance mismatch: $id $p" }
            $accumulated *= 1+$rate
            $pv = $owner/$accumulated
            $cashPV += $pv
            $undiscounted += $owner
            $peakFunding = [Math]::Max($peakFunding,-$undiscounted)
            $nwcStart = $nwcEnd
            $equityStart = $equityEnd
            $cashStart = $cashEnd
            $priorOwned = $x.Owned
            $priorMiles = $x.Capacity
            [pscustomobject]@{
                P=$p; Trucks=$x.Trucks; TMiles=$x.TMiles; DMiles=$x.DMiles; TFee=$x.TFee; DFee=$x.DFee; TRev=$x.TRev; DRev=$x.DRev
                Rev=$x.Rev; Direct=$x.Direct; EBIT=$ebit; Tax=$tax; NI=$income; DA=$da; Amort=$amort; Capex=$capex; DeltaWC=$dWC
                OtherReinv=$otherInvest; Owner=$owner; PV=$pv; Cash=$cashEnd; TradeA=$a; TradeL=$l; NWC=$nwcEnd
                PPE=$vehicle+$plant; IA=$technology; LeaseA=80+$leaseNet; LeaseL=80; Assets=$assets; Liab=$liab; Equity=$equityEnd
                FedNol=$fNol; StateNol=$sNol; FedCredit=$fCredit; StateCredit=$sCredit
            }
        }
    )
    $last = $independentRows[-1]
    $terminalEbit = $last.EBIT*(1+$growth)
    $terminalNet = $terminalEbit*(1-$fed-$state)
    $terminalReinvestment = $terminalNet*$growth/$rate
    $terminalCash = $terminalNet-$terminalReinvestment
    $terminalPv = $terminalCash / ($rate-$growth) / $accumulated
    $original = $cashPV+$terminalPv+$excess

    # Restrict the additional shield to the minimum remaining forecast-generation
    # federal NOL pool. Assume all original losses could still comprise the ending pool.
    $newLossPool = [Math]::Max([decimal]0,$last.FedNol-$federalNolStart)
    $tailFactor = $accumulated
    $period = $cfg.Last
    $gain = $terminalEbit
    [decimal]$tailPv = 0
    $tailRows = @(
        while ($newLossPool -gt [decimal]'.00000001' -and $gain -gt 0) {
            $period++
            $tailFactor *= 1+$rate
            $before = $newLossPool
            $used = [Math]::Min($newLossPool,$gain*$federalOffset)
            $newLossPool -= $used
            $savedTax = $used*$fed
            $tailPv += $savedTax/$tailFactor
            [pscustomobject]@{ ID=$id; Period=$period; Taxable=$gain; OpeningNOL=$before; NOLUsed=$used; ClosingNOL=$newLossPool; SavedTax=$savedTax; PV=$savedTax/$tailFactor }
            $gain *= 1+$growth
        }
    )
    [decimal]$exercise = 0
    if ($id -eq 'A' -and $original/$shares -gt [decimal]'2.26') { $exercise = $optionCash }
    $correctedEquity = $original + $exercise + $tailPv
    [pscustomobject]@{
        ID=$id; Unfloored=$original; Value=[Math]::Max([decimal]0,$original)/$shares; Strike=$exercise; TaxShield=$tailPv
        CorrectedUnfloored=$correctedEquity; Corrected=[Math]::Max([decimal]0,$correctedEquity)/$shares
        TerminalEbit=$terminalEbit; TerminalNopat=$terminalNet; TerminalInvestment=$terminalReinvestment
        TerminalOwner=$terminalCash; TerminalPV=$terminalPv; ExplicitPV=$cashPV; PeakFunding=$peakFunding
        Rows=$independentRows; Tail=$tailRows
    }
}

$baseRate=$yield10+$erp
[decimal]$weightTotal = 0
[decimal]$weighted = 0
[decimal]$weightedRounded = 0
[decimal]$weightedOld = 0
$values = foreach ($id in $probabilities.Keys) {
    $v = Build-Cashflows $id $baseRate $false
    $low = Build-Cashflows $id ($baseRate-[decimal]'.01') $false
    $high = Build-Cashflows $id ($baseRate+[decimal]'.01') $false
    $held = Build-Cashflows $id $baseRate $true
    $baselineSens = @($low.Value,$high.Value,$v.Value,$held.Value)
    if ([Math]::Abs($v.Value-$reportedValue[$id]) -gt [decimal]'.000000001') { throw "Baseline valuation mismatch: $id" }
    for ($i=0;$i -lt 4;$i++) {
        if ([Math]::Abs($baselineSens[$i]-$reportedSensitivity[$id][$i]) -gt [decimal]'.000000001') { throw "Baseline sensitivity mismatch: $id $i" }
    }
    $weightTotal += $probabilities[$id]
    $weightedOld += $probabilities[$id] * $v.Value
    $weighted += $probabilities[$id] * $v.Corrected
    $weightedRounded += $probabilities[$id] * [Math]::Round($v.Corrected,2,[MidpointRounding]::AwayFromZero)
    if ($id -ne 'D') {
        $provided = @(Import-Csv -LiteralPath (Join-Path $PSScriptRoot "02-model-$id-schedule.csv"))
        if ($provided.Count -ne $v.Rows.Count) { throw "Period count mismatch: $id" }
        foreach ($field in @('Rev','Direct','EBIT','Tax','NI','DA','Amort','Capex','DeltaWC','OtherReinv','Owner','PV','Cash','TradeA','TradeL','PPE','IA','LeaseA','LeaseL','Assets','Liab','Equity','FedNol','StateNol','FedCredit','StateCredit')) {
            for ($i=0;$i -lt $provided.Count;$i++) {
                $prior = [decimal]::Parse($provided[$i].$field,$culture)
                if ([Math]::Abs($prior-$v.Rows[$i].$field) -gt [decimal]'.000000001') {
                    throw "Independent schedule mismatch: $id $field P$($i+1) $prior $($v.Rows[$i].$field)"
                }
            }
        }
        if ($WriteSchedules -and $v.Tail.Count) { $v.Tail | Export-Csv -LiteralPath (Join-Path $PSScriptRoot "03-refute-$id-tax-tail.csv") -NoTypeInformation }
    }
    $row1 = $null
    $row2 = $null
    $row5 = $null
    $row10 = $null
    if ($id -ne 'D') { $row1=$v.Rows[0]; $row2=$v.Rows[1]; $row5=$v.Rows[4]; $row10=$v.Rows[9] }
    [pscustomobject]@{
        ID=$id; Probability=$probabilities[$id]; Modeled=$reportedValue[$id]; Recomputed=$v.Value
        BaselineUnfloored=$v.Unfloored; Strike=$v.Strike; FederalTaxTail=$v.TaxShield; CorrectedUnfloored=$v.CorrectedUnfloored
        Final=$v.Corrected; Minus=$low.Corrected; Plus=$high.Corrected; NoBorrow=$v.Corrected; Hold=$held.Corrected
        R1=$row1.Rev; NI1=$row1.NI; R2=$row2.Rev; NI2=$row2.NI; R5=$row5.Rev; R10=$row10.Rev
        P5Size=if ($id -ne 'D') { $researchSize[$id][0] }; P10Size=if ($id -ne 'D') { $researchSize[$id][1] }; TerminalNOPAT=$v.TerminalNopat; TerminalInvestment=$v.TerminalInvestment
        TerminalPV=$v.TerminalPV; TerminalEbit=$v.TerminalEbit; ExplicitPV=$v.ExplicitPV; PeakFunding=$v.PeakFunding
        ShieldYears=$v.Tail.Count; FirstTaxYear=($v.Tail | Select-Object -First 1 -ExpandProperty Period)
    }
}
if ([Math]::Abs($weightTotal-1) -gt [decimal]'.000000001') { throw 'Probability sum failed' }
if ([Math]::Round($weighted,2,[MidpointRounding]::AwayFromZero) -ne [Math]::Round($weightedRounded,2,[MidpointRounding]::AwayFromZero)) {
    throw 'Printed cents do not reconcile'
}
$values | Format-List
"r=$baseRate; probability sum=$weightTotal; original weighted=$weightedOld; exact final weighted=$weighted; weighted from printed rows=$weightedRounded"
if ($WriteSchedules) { $values | Export-Csv -LiteralPath (Join-Path $PSScriptRoot '03-refute-recomputed.csv') -NoTypeInformation }

